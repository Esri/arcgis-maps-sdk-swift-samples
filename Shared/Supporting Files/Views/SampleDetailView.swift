// Copyright 2022 Esri
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//   https://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import SwiftUI

/// Hosts a sample view inside the shared detail-shell UI used across the app.
///
/// This wrapper is responsible for deciding whether a sample can be shown
/// immediately or must wait for on-demand resources, and for attaching the
/// shared toolbar actions, info sheet, review tracking, and optional full-screen
/// behavior around the sample's own body.
struct SampleDetailView: View {
    /// The sample to display in the view.
    let sample: any Sample
    
    /// An environmental value we use to determine whether this device displays the UI in columns.
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    /// The view model for requesting App Store reviews.
    @Environment(\.requestReviewModel) private var requestReviewModel
    
    /// A Boolean value that indicates whether to present the sample's information view.
    @State private var isSampleInfoViewPresented = false
    
    /// A Boolean value indicating whether the detail view is full screen.
    @Binding var isFullScreen: Bool
    
    /// An object to manage on-demand resources for a sample with dependencies.
    @State private var onDemandResource: OnDemandResource?
    
    /// A Boolean value indicating whether a sample should use on-demand resources.
    private var usesOnDemandResources: Bool {
#if targetEnvironment(macCatalyst)
        // Mac Catalyst isn't supported by `NSBundleResourceRequest`. Instead, Xcode
        // puts the offline data into the app bundle on Mac Catalyst.
        return false
#else
        return sample.hasDependencies
#endif
    }
    
    /// The sample content wrapped with request-review lifecycle updates.
    ///
    /// The sample body itself is created lazily so the surrounding view can add
    /// shared app-shell behavior without changing each sample implementation.
    private var sampleBody: some View {
        sample.makeBody()
            .onAppear {
                requestReviewModel?.sampleIsShowing = true
            }
            .onDisappear {
                requestReviewModel?.sampleIsShowing = false
            }
    }
    
    var body: some View {
        Group {
            if usesOnDemandResources {
                // 'onDemandResource' is created in this branch.
                Group {
                    switch onDemandResource?.requestState {
                    case .none, .notStarted, .inProgress:
                        VStack {
                            if let progress = onDemandResource?.progress {
                                ProgressView(progress)
                            } else {
                                ProgressView()
                                    .progressViewStyle(.circular)
                            }
                            Button("Cancel") {
                                onDemandResource?.cancel()
                            }
                        }
                        .padding()
                    case .cancelled:
                        VStack {
                            Image(systemName: "nosign")
                            Text("On-demand resources download canceled.")
                        }
                        .padding()
                    case .error:
                        VStack {
                            Image(systemName: "x.circle")
                            Text(onDemandResource!.error!.localizedDescription)
                        }
                        .padding()
                    case .downloaded:
                        sampleBody
                    }
                }
                .task {
                    guard onDemandResource == nil else { return }
                    onDemandResource = await OnDemandResource(tags: sample.odrTags)
                    await onDemandResource!.download()
                }
            } else {
                // 'onDemandResource' is not created in this branch.
                sampleBody
            }
        }
        .navigationTitle(sample.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if #available(iOS 26, *), horizontalSizeClass == .regular {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Full Screen", systemImage: isFullScreen ? "arrow.down.forward.and.arrow.up.backward" : "arrow.up.backward.and.arrow.down.forward") {
                        isFullScreen.toggle()
                    }
                }
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                Menu("Sample Actions", systemImage: "ellipsis.circle") {
                    Button("View Info", systemImage: "info.circle") {
                        isSampleInfoViewPresented = true
                    }
                    SampleMenuButtons(sample: sample)
                }
                .sheet(isPresented: $isSampleInfoViewPresented) {
                    NavigationStack {
                        SampleInfoView(sample: sample)
                    }
                    .presentationSizing(.page)
                }
            }
        }
    }
}

extension SampleDetailView: Identifiable {
    nonisolated var id: String { sample.name }
}
