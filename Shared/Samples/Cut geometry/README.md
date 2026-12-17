# Cut geometry

Cut a geometry along a polyline.

![Screenshot of cut geometry sample](cut-geometry.png)

## Use case

You might cut a polygon representing a large parcel to subdivide it into smaller parcels.

## How to use the sample

Tap the button to cut the polygon with the polyline and see the resulting parts (shaded in different colors).

## How it works

1. Pass a `Geometry` and a `Polyline` to the `static GeometryEngine.cut(_:usingCutter:)` method to cut the geometry along the given polyline.
2. Loop through the returned list of part geometries. Some geometries may be multi-part.
3. Create a `Graphic` instance from the part and add it to a `GraphicsOverlay`.

## Relevant API

* [Geometry](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geometry)
* [GeometryEngine](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geometryengine)
* [Graphic](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/graphic)
* [GraphicsOverlay](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/graphicsoverlay)
* [Polygon](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/polygon)
* [Polyline](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/polyline)
* [static GeometryEngine.cut(_:usingCutter:)](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geometryengine/cut(_:usingcutter:))

## Tags

cut, geometry, split
