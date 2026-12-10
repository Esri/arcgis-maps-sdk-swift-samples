# Add rasters and feature tables from geopackage

Add rasters and feature tables from a geopackage to a map.

![Image of Add rasters and feature tables from geopackage sample](add-rasters-and-feature-tables-from-geopackage.png)

## Use case

The OGC GeoPackage specification defines an open standard for sharing raster and vector data. GeoPackages are designed to simplify file management and transfer. An end-user wishing to transfer rasters from ArcGIS Pro or between ArcGIS Maps SDK apps, might need to import raster files from GeoPackages into their map to view and analyze the data.

## How to use the sample

When the sample loads, the feature tables and rasters from the GeoPackage will be shown on the map. Use the toggles to show and hide each layer.

## How it works

1. Open the GeoPackage using the path to the local .gpkg file.
2. Iterate through available rasters, exposed by the `GeoPackageRaster`s from the GeoPackage.
    * For each raster, create a raster layer then add it to the map.
3. Iterate through available feature tables, exposed by `GeoPackageFeatureTables`.
    * For each feature table, create a feature layer then add it to the map.
4. Set `isVisible` on each layer to toggle its visibility.

## Relevant API

* [FeatureLayer](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/featurelayer)
* [GeoPackage](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geopackage)
* [GeoPackageFeatureTable](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geopackagefeaturetable)
* [GeoPackageRaster](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/geopackageraster)
* [RasterLayer](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/rasterlayer)

## About the data

This sample features a [Hawaii Island Lava Flow Risk GeoPackage](https://www.arcgis.com/home/item.html?id=e3a87081b0fd450092f5026a70e4a198) that holds datasets that cover Hawaii Island. It has various data including Volcanoes (points), Emergency Shelters (points), Highways (lines), Lava Flow Hazard Zones (polygons), Elevation (raster), and Colored Elevation (raster). Knowing where lava flow hazard is greatest and how many people live in these areas can help emergency responders and governments understand where to set up evacuation shelters, send resources, and more.

## Additional information

GeoPackage uses a single SQLite file (.gpkg) that conforms to the OGC GeoPackage Standard. You can create a GeoPackage file (.gpkg) from your own data using the create a SQLite Database tool in ArcGIS Pro.

GeoPackage doesn't come with symbology or style. The end user may apply custom style.

## Tags

container, geopackage, layer, map, OGC, package, raster, table
