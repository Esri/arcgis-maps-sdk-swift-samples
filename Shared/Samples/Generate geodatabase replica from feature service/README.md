# Generate geodatabase replica from feature service

Generate a local geodatabase replica from an online feature service.

![Image of Generate geodatabase replica from feature service sample](generate-geodatabase-replica-from-feature-service.png)

## Use case

Generating a geodatabase replica is the first step toward taking a feature service offline. It allows you to save features locally for offline display.

## How to use the sample

Zoom to any extent. Then tap the generate button to generate a geodatabase of features from a feature service filtered to the current extent. A red outline will show the extent used. The job's progress is shown while the geodatabase is generated. When complete, the map will reload with only the layers in the geodatabase, clipped to the extent.

## How it works

1. Create a `GeodatabaseSyncTask` with the URL of the feature service and load it.
2. Create `GenerateGeodatabaseParameters` specifying the extent and whether to include attachments.
3. Create a `GenerateGeodatabaseJob` with `geodatabaseSyncTask.makeGenerateGeodatabaseJob(parameters:downloadFileURL:)`.
4. Start the job and get the result `Geodatabase`. Inside the geodatabase are feature tables, which can be used to add feature layers to the map.
5. Call `syncTask.unregisterGeodatabase(_:)` after generation when you're not planning on syncing changes to the service.

## Relevant API

* [GenerateGeodatabaseJob](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/generategeodatabasejob)
* [GenerateGeodatabaseParameters](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/generategeodatabaseparameters)
* [Geodatabase](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geodatabase)
* [GeodatabaseSyncTask](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geodatabasesynctask)

## Tags

disconnected, local geodatabase, offline, replica, sync
