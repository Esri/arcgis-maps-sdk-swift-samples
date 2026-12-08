# Show result of spatial relationships

Determine spatial relationships between two geometries.

![Screenshot of show result of spatial relationships sample](show-result-of-spatial-relationships.png)

## Use case

In case of a natural disaster, emergency services can represent the affected areas using polygons. By determining the spatial relationships between these and any other existing features such as populated areas, infrastructure, or natural resources, it is possible to quickly determine which of the existing features might be affected or is in further danger, helping to assess risk and define further action.

## How to use the sample

Tap on the map to select one of the three graphics. Its geometry will be used to check the spatial relationships with the other graphics' geometries. The result will be displayed in a callout.

## How it works

1. Get the geometry from two different graphics. In this example, the geometry of the selected graphic is compared to the geometry of each unselected graphic.
2. Use the methods in `GeometryEngine` - `isGeometry(_:crossing:)`, `doesGeometry(_:contain:)`, `isGeometry(_:disjointWith:)`, `isGeometry(_:intersecting:)`, `isGeometry(_:overlapping:)`, `isGeometry(_:touching:)`, and `isGeometry(_:within:)`, to check the relationship between the geometries, e.g. *contains*, *disjoint*, *intersects*, etc. The relationship exists if the method returns `true`.

## Relevant API

* [Geometry](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geometry)
* [GeometryEngine](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geometryengine)
* [Graphic](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/graphic)
* [Point](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/point)
* [Polygon](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/polygon)
* [Polyline](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/polyline)
* [static GeometryEngine.doesGeometry(_:contain:)](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geometryengine/doesgeometry(_:contain:))
* [static GeometryEngine.isGeometry(_:crossing:)](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geometryengine/isgeometry(_:crossing:))
* [static GeometryEngine.isGeometry(_:disjointWith:)](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geometryengine/isgeometry(_:disjointwith:))
* [static GeometryEngine.isGeometry(_:intersecting:)](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geometryengine/isgeometry(_:intersecting:))
* [static GeometryEngine.isGeometry(_:overlapping:)](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geometryengine/isgeometry(_:overlapping:))
* [static GeometryEngine.isGeometry(_:touching:)](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geometryengine/isgeometry(_:touching:))
* [static GeometryEngine.isGeometry(_:within:)](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geometryengine/isgeometry(_:within:))

## Tags

geometries, relationship, spatial analysis
