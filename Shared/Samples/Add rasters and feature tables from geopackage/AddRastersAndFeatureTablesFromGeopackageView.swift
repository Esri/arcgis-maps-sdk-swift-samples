// Copyright 2025 Esri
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

import ArcGIS
import SwiftUI

struct AddRastersAndFeatureTablesFromGeopackageView: View {
    /// A map with a light gray basemap and a raster layer.
    @State private var map = Map(basemapStyle: .arcGISLightGray)
    /// The error shown in the error alert.
    @State private var error: (any Error)?
    /// The current viewpoint of the map view.
    @State private var viewpoint: Viewpoint?
    /// The layers created from the geopackage's rasters.
    @State private var rasterLayers: [RasterLayer] = []
    /// The layers created from the geopackage's feature tables.
    @State private var featureLayers: [FeatureLayer] = []
    /// A Boolean value indicating whether the geopackage has been loaded.
    @State private var isLoaded = false
    /// A Boolean value indicating whether the layers sheet is being shown.
    @State private var isShowingLayersSheet = false
    
    var body: some View {
        MapView(map: map, viewpoint: viewpoint)
            .onViewpointChanged(kind: .centerAndScale) { viewpoint = $0 }
            .errorAlert(presentingError: $error)
            .toolbar {
                ToolbarItem(placement: .bottomBar) {
                    Button("Layers") {
                        isShowingLayersSheet = true
                    }
                    .disabled(!isLoaded || (rasterLayers.isEmpty && featureLayers.isEmpty))
                    .popover(isPresented: $isShowingLayersSheet) {
                        NavigationStack {
                            List {
                                Section("Raster Layers") {
                                    ForEach(rasterLayers.indices, id: \.self) { index in
                                        LayerVisibilityToggle("Raster \(index + 1)", layer: rasterLayers[index])
                                    }
                                }
                                
                                Section("Feature Layers") {
                                    ForEach(featureLayers.indices, id: \.self) { index in
                                        let layer = featureLayers[index]
                                        LayerVisibilityToggle(layer.featureTable?.displayName ?? layer.name, layer: layer)
                                    }
                                }
                            }
                            .navigationTitle("Layers")
                            .navigationBarTitleDisplayMode(.inline)
                            .toolbar {
                                ToolbarItem(placement: .confirmationAction) {
                                    Button("Done") {
                                        isShowingLayersSheet = false
                                    }
                                }
                            }
                        }
                        .presentationCompactAdaptation(.popover)
                        .frame(idealWidth: 320, idealHeight: 440)
                    }
                }
            }
            .task {
                guard !isLoaded else { return }
                do {
                    guard let geoPackage = GeoPackage(name: "AuroraCO", bundle: .main) else {
                        return
                    }
                    try await geoPackage.load()
                    isLoaded = true
                    
                    // Creates raster layers for each raster in the geopackage.
                    let rasterLayers = geoPackage.rasters.enumerated().map { index, raster in
                        let layer = RasterLayer(raster: raster)
                        layer.isVisible = index == 0
                        return layer
                    }
                    
                    // Creates feature layers for each feature table in the geopackage.
                    let featureLayers = geoPackage.featureTables.enumerated().map { index, table in
                        let layer = FeatureLayer(featureTable: table)
                        layer.isVisible = index == 0
                        return layer
                    }
                    
                    // Add the arrays of feature and raster layers to the map.
                    map.addOperationalLayers(rasterLayers)
                    map.addOperationalLayers(featureLayers)
                    self.rasterLayers = rasterLayers
                    self.featureLayers = featureLayers
                    
                    viewpoint = Viewpoint(latitude: 39.7294, longitude: -104.8319, scale: 3e5)
                } catch {
                    // Updates the error and shows an alert if any failure occurs.
                    self.error = error
                }
            }
    }
    
    /// A toggle for changing a given layer's visibility.
    private struct LayerVisibilityToggle: View {
        /// The title of the toggle.
        private let title: String
        
        /// The layer with the visibility to change.
        private let layer: Layer
        
        /// A Boolean value indicating whether the layer's content is visible.
        @State private var isVisible: Bool
        
        /// Creates the toggle for changing a given layer's visibility.
        /// - Parameters:
        ///   - title: A string for the title of the toggle.
        ///   - layer: The layer with the visibility to change.
        init(_ title: String, layer: Layer) {
            self.title = title
            self.layer = layer
            self.isVisible = layer.isVisible
        }
        
        var body: some View {
            Toggle(title, isOn: $isVisible)
                .onChange(of: isVisible) {
                    layer.isVisible = isVisible
                    if let rasterLayer = layer as? RasterLayer {
                        print((rasterLayer.raster as! GeoPackageRaster).description)
                    }
                }
        }
    }
}
