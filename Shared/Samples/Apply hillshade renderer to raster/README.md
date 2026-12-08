# Apply hillshade renderer to raster

Apply a hillshade renderer to a raster.

![Image of Apply hillshade renderer to raster sample](apply-hillshade-renderer-to-raster.png)
![Image of Apply hillshade renderer to raster sample settings](apply-hillshade-renderer-to-raster-settings.png)

## Use case

An environmental agency may track coastal erosion by comparing images of an area taken over a longer period of time with hillshade renderers applied.

## How to use the sample

Choose and adjust the settings to update the hillshade renderer on the raster layer. The sample allows you to change the Altitude, Azimuth, and Slope Type.

## How it works

1. Create a `Raster` from a grayscale raster file.
2. Create a `RasterLayer` from the raster.
3. Create a `Basemap` from the raster layer and set it to the map.
4. Create a `HillshadeRenderer`, specifying the altitude, azimuth, slope type and other properties.
5. Set the hillshade renderer to be used on the raster layer.

## Relevant API

* [Basemap](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/basemap)
* [HillshadeRenderer](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/hillshaderenderer)
* [Raster](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/raster)
* [RasterLayer](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/rasterlayer)

## Tags

altitude, angle, azimuth, raster, slope, visualization
