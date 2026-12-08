# Densify and generalize geometry

A multipart geometry can be densified by adding interpolated points at regular intervals. Generalizing multipart geometry simplifies it while preserving its general shape. Densifying a multipart geometry adds more vertices at regular intervals.

![Image of densify and generalize geometry](densify-and-generalize-geometry.png)

## Use case

The sample shows a polyline representing a ship's location at irregular intervals. The density of vertices along the ship's route is appropriate to represent the path of the ship at the sample map view's initial scale. However, that level of detail may be too great if you wanted to show a polyline of the ship's movement down the whole of the Willamette river. Then, you might consider generalizing the polyline to still faithfully represent the ship's passage on the river without having an overly complicated geometry.

Densifying a multipart geometry can be used to more accurately represent curved lines or to add more regularity to the vertices making up a multipart geometry.

## How to use the sample

Tap the "Option" button to open the settings. Use the sliders to control the parameters of the densify and generalize methods. You can deselect the toggles for either method to remove its effect from the result polyline.

## How it works

1. Use the static method `static GeometryEngine.densify(_:maxSegmentLength:)` to densify the polyline object. The resulting polyline object will have more points along the line, so that there are no points greater than `maxSegmentLength` from the next point.
2. Use the static method `static GeometryEngine.generalize(_:maxDeviation:removeDegenerateParts:)` to generalize the polyline object. The resulting polyline object will have points shifted from the original line to simplify the shape. None of these points can deviate farther from the original line than `maxDeviation`. The last parameter, `removeDegenerateParts`, will clean up extraneous parts of a multipart geometry. This will have no effect in this sample as the polyline does not contain extraneous parts.
3. Note that `maxSegmentLength` and `maxDeviation` are in the units of the geometry's coordinate system. In this example, a cartesian coordinate system is used and at a small enough scale that geodesic distances are not required.

## Relevant API

* [GeometryEngine](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geometryengine)
* [Multipoint](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/multipoint)
* [Point](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/point)
* [PointCollection](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/pointcollection)
* [Polyline](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/polyline)
* [SimpleLineSymbol](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/simplelinesymbol)
* [SpatialReference](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/spatialreference)

## Tags

densify, generalize, simplify
