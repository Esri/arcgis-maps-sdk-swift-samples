# Style graphics with renderer

A renderer allows you to change the style of all graphics in a graphics overlay by referencing a single symbol style. A renderer will only affect graphics that do not specify their own symbol style.

![Screenshot of style graphics with renderer sample](style-graphics-with-renderer.png)

## Use case

A renderer allows you to change the style of all graphics in an overlay by only changing one copy of the symbol. For example, a user may wish to display a number of graphics on a map of parkland which represent trees, all sharing a common symbol.

## How to use the sample

Pan and zoom on the map to view graphics for points, lines, and polygons (including polygons with curve segments), which are stylized using renderers.

## How it works

1. Create a `Graphic`, specifying only a `Geometry`.
2. Create a `GraphicsOverlay` with the graphic.
3. Create a `Symbol` such as a `SimpleMarkerSymbol`.
4. Create a renderer with `SimpleRenderer(symbol:)`, passing in a `Symbol`.
5. Set the renderer for the graphics overlay.

## Relevant API

* [CubicBezierSegment](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/cubicbeziersegment)
* [EllipticArcSegment](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/ellipticarcsegment)
* [GeodesicEllipseParameters](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geodesicellipseparameters)
* [Geometry](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geometry)
* [Graphic](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/graphic)
* [GraphicsOverlay](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/graphicsoverlay)
* [MutablePart](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/mutablepart)
* [Polygon](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/polygon)
* [Polyline](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/polyline)
* [SimpleFillSymbol](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/simplefillsymbol)
* [SimpleLineSymbol](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/simplelinesymbol)
* [SimpleMarkerSymbol](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/simplemarkersymbol)
* [SimpleRenderer](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/simplerenderer)
* [static GeometryEngine.geodesicEllipse(parameters:)](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geometryengine/geodesicellipse(parameters:))

## Additional information

To set unique symbols across a number of graphics (e.g. showing graphics of individual landmarks), see "Style graphics with symbols" sample.

## Tags

arc, bezier, curve, display, ellipse, graphics, marker, overlay, renderer, segment, symbol, true curve
