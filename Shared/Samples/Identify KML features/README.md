# Identify KML features

Show a callout with formatted content for a KML feature.

![Image of identify KML features](identify-kml-features.png)

## Use case

A user may wish to select a KML feature to view relevant information about it.

## How to use the sample

Tap a feature to identify it. Feature information will be displayed in a callout.

Note: the KML layer used in this sample contains a screen overlay. The screen overlay contains a legend and the logos for NOAA and the NWS. You cannot identify the screen overlay.

## How it works

1. Use the `onSingleTapGesture(perform:)` modifier on `MapView` to get the screen point where a user tapped.
2. On tap:
  * Call `MapViewProxy.identify(on:screenPoint:tolerance:returnPopupsOnly:maximumResults:)` passing in the `KMLLayer`, screen point, and tolerance.
  * Await the result of the identify and then get the `KMLPlacemark` from the result.
  * Create a callout at the calculated map point and populate the callout content with text from the placemark's `balloonContent`. NOTE: KML supports defining HTML for balloon content and may need to be converted from HTML to text.
  * Show the callout.

Note: There are several types of KML features. This sample only identifies features of type `KMLPlacemark`.

## Relevant API

* [GeoViewProxy](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geoviewproxy)
* [IdentifyLayerResult](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/identifylayerresult)
* [KMLLayer](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/kmllayer)
* [KMLPlacemark](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/kmlplacemark)

## About the data

This sample shows a forecast for [significant weather within the U.S. Regions](https://www.arcgis.com/sharing/rest/content/items/f5e0e5cd088846a5b97b7ed66a8bad5c/data) of severe thunderstorms, flooding, snowfall, and freezing rain are shown.

## Additional information

KML features can have rich HTML content, including images.

## Tags

Keyhole, KML, KMZ, NOAA, NWS, OGC, weather
