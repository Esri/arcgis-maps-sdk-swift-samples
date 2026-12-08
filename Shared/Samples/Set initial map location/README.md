# Set initial map location

Display a basemap centered at an initial location and scale.

![Image of Set initial map location sample](set-initial-map-location.png)

## Use case

You can set a map's initial location when you want to highlight a particular feature or area to establish the context.

## How to use the sample

When the map loads, note the specific location and scale of the initial map view.

## How it works

1. Create a `Map`, specifying a basemap type.
2. Set the starting location of the map with `map.initialViewpoint = Viewpoint(latitude:longitude:scale:)`.
3. Display the map in a map view.

## Relevant API

* [Basemap.Style](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/basemap/style)
* [Map](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/map)
* [MapView](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/mapview)

## About the data

The map opens with satellite imagery of a guitar-shaped field in the Pampas region of north central Argentina.

## Tags

basemap, center, envelope, extent, initial, lat, latitude, level of detail, location, LOD, long, longitude, scale, zoom level
