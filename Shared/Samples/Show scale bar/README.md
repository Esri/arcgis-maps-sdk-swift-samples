# Show scale bar

Add a scale bar to visually gauge distances on a map.

![Image of show scale bar](show-scale-bar.png)

## Use case

Allows a user to have a visual reference for distances when navigating the map.

## How to use the sample

Zoom in or out of the map. The scale bar will automatically display the appropriate scale based on zoom level. Units can be in metric and/or imperial.

## How it works

1. Instantiate a `Map` object and display it in a `MapView` object.
2. Instantiate a `ScaleBar` object passing in the map view.
3. Add the scale bar to the UI overlaying the map view.

## Relevant API

* [ArcGISToolkit.Scalebar](https://developers.arcgis.com/swift/toolkit-api-reference/documentation/arcgistoolkit/scalebar)
* [Map](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/map)
* [MapView](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/mapview)
* [UnitSystem](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/unitsystem)

## Additional information

The scale will be accurate for the center of the map, and in general more accurate at larger scales (zoomed in). This means at smaller scales (zoomed out), the reading may be inaccurate at the extremes of the visible extent.

## Tags

map, measure, scale, toolkit
