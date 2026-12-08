# Apply mosaic rule to rasters

Apply mosaic rule to a mosaic dataset of rasters.

![Image of Apply mosaic rule to rasters sample](apply-mosaic-rule-to-rasters.png)

## Use case

An image service can use a mosaic rule to mosaic multiple rasters on-the-fly. A mosaic rule can specify which rasters are selected, and how the selected rasters are z-ordered. It can also specify how overlapping pixels from different rasters at the same location are resolved.

For example, when using the "byAttribute" mosaic method, the values in an attribute field are used to sort the images, and when using the "Center" method, the image closest to the center of the display is positioned as the top image in the mosaic. Additionally, the mosaic operator allows you to define how to resolve the overlapping cells, such as choosing a blending operation.

Specifying mosaic rules is useful for viewing overlapping rasters. For example, using the "By Attribute" mosaic method to sort the rasters based on their acquisition date allows the newest image to be on top. Using "mean" mosaic operation makes the overlapping areas contain the mean cell values from all the overlapping rasters.

## How to use the sample

When the rasters are loaded, choose from a list of preset mosaic rules to apply to the rasters.

## How it works

1. Create an `ImageServiceRaster` using the service's URL.
2. Create a `MosaicRule` object and set it to the `mosaicRule` property of the image service raster.
3. Create a `RasterLayer` from the image service raster and add it to the map.
4. Set the `mosaicMethod`, `mosaicOperation`, and other properties of the mosaic rule object accordingly to specify the rule on the raster dataset.

## Relevant API

* [ImageServiceRaster](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/imageserviceraster)
* [MosaicRule.mosaicMethod](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/mosaicrule/mosaicmethod)
* [MosaicRule.mosaicOperation](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/mosaicrule/mosaicoperation)
* [MosaicRule](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/mosaicrule)

## About the data

This sample uses a [raster image service](https://sampleserver7.arcgisonline.com/server/rest/services/amberg_germany/ImageServer) that shows aerial images of Amberg, Germany.

## Additional information

For more information, see [Understanding the mosaicking rules for a mosaic dataset](https://desktop.arcgis.com/en/arcmap/latest/manage-data/raster-and-images/understanding-the-mosaicking-rules-for-a-mosaic-dataset.htm) from *ArcGIS Desktop* documentation. To learn more about how to define certain mosaic rules, see [Mosaic rule objects](https://developers.arcgis.com/rest/services-reference/enterprise/mosaic-rules/) from the *ArcGIS REST API documentation*.

## Tags

image service, mosaic method, mosaic rule, raster
