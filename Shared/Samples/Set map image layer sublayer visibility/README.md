# Set map image layer sublayer visibility

Change the visibility of sublayers.

![Image of set map image layer sublayer visibility sample](set-map-image-layer-sublayer-visibility.png)

## Use case

A map image layer may contain many sublayers such as different types of roads in a road network or city, county, and state borders in a US map. The user may only be interested in a subset of these sublayers. Or, perhaps showing all of the sublayers would show too much detail. In these cases, you can hide certain sublayers by changing their visibility.

## How to use the sample

Each sublayer has a check box which can be used to toggle the visibility of the sublayer.

## How it works

1. Create an `ArcGISMapImageLayer` object with the URL to a map image service.
2. Get an array of `ArcGISMapImageSublayer` after loading the map image layer.
3. For each layer in the sublayer array, set its visible property to true or false.

## Relevant API

* [ArcGISMapImageLayer](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/arcgismapimagelayer)
* [ArcGISMapImageSublayer](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/arcgismapimagesublayer)

## Tags

layer, sublayer, visibility
