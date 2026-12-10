# Add WFS layer

Display a layer from a WFS service, requesting only features for the current extent.

![Image of Add WFS Layer sample](add-wfs-layer.png)

## Use case

WFS is an open standard with functionality similar to ArcGIS feature services. ArcGIS Maps SDK support for WFS allows you to interoperate with open systems, which are often used in inter-agency efforts, like those for disaster relief.

## How to use the sample

Pan and zoom to see features within the current map extent.

## How it works

1. Create a `WFSFeatureTable` with a URL.
2. Create a `FeatureLayer` from the feature table and add it to the map.
3. Listen for the `MapView.onNavigatingChanged(action:)` event to detect when the user has stopped navigating the map.
4. When the user is finished navigating, use `WFSFeatureTable.populateFromService(using:clearCache:outFields:)` to load the table with data for the current visible extent.

## Relevant API

* [FeatureLayer](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/featurelayer)
* [MapView.onNavigatingChanged(perform:)](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/mapview/onnavigatingchanged(perform:))
* [WFSFeatureTable](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/wfsfeaturetable)
* [WFSFeatureTable.populateFromService(using:clearCache:outFields:)](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/wfsfeaturetable/populatefromservice(using:clearcache:outfields:))

## About the data

This service shows building footprints for downtown Seattle. For additional information, see the underlying service on [ArcGIS Online](https://www.arcgis.com/home/item.html?id=1b81d35c5b0942678140efc29bc25391).

## Tags

browse, catalog, feature, interaction cache, layers, OGC, service, web, WFS
