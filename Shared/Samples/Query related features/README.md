# Query related features

List features related to the selected feature.

![Image of Query related features sample](query-related-features.png)

## Use case

Related features are useful for managing relational information, like what you would store in a relational database management system (RDBMS). You can define relationship between records as one-to-one, one-to-many, or many-to-one. For example, you could model inspections and facilities as a many-to-one relationship. Then, for any facility feature, you could list related inspection features.

## How to use the sample

Tap on a feature to select it, and the related features will be displayed in a list.

## How it works

1. With a `ArcGISFeature`, call `ArcGISFeatureTable.queryRelatedFeatures(to:using:)` on the feature's feature table.
2. Iterate over the result's collection of `RelatedFeatureQueryResult` objects to get the related features and add them to a list.

## Relevant API

* [ArcGISFeature](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/arcgisfeature)
* [ArcGISFeatureTable](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/arcgisfeaturetable)
* [FeatureQueryResult](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/featurequeryresult)
* [RelatedFeatureQueryResult](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/relatedfeaturequeryresult)

## Tags

features, identify, query, related, relationship, search
