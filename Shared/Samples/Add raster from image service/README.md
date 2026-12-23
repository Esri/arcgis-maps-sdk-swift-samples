# Add raster from image service

Create a raster layer from a raster image service.

![Image of Add raster from image service sample](add-raster-from-image-service.png)

## Use case

Accessing a raster image from an online service can be useful for analysing the most up-to-date data available for an area. For example, retrieving recent results of bathymetry surveys within a shipping channel monitored for its sediment build-up would allow planners to assess dredging needs.

## How to use the sample

Simply launch the sample to see a raster from an image service being used on a map.

## How it works

1. Create an `ImageServiceRaster` using the service's URL.
2. Create a `RasterLayer` from the image service raster.
3. Add the raster layer to the map.

## Relevant API

* [ImageServiceRaster](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/imageserviceraster)
* [RasterLayer](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/rasterlayer)

## About the data

This sample uses a [NOAA raster image service](https://gis.ngdc.noaa.gov/arcgis/rest/services/bag_bathymetry/ImageServer). The service computes a bathymetry image from the depth (in meters) of U.S. coastal waters.

## Tags

image service, raster
