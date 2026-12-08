# Query dynamic entities

Find dynamic entities from a data source that match a query.

![Image of Query dynamic entities sample](query-dynamic-entities.png)

## Use case

Developers can query a `DynamicEntityDataSource` to find dynamic entities that meet spatial and/or attribute criteria. The query returns a collection of dynamic entities matching the `DynamicEntityQueryParameters` or track IDs at the moment the query is executed. An example of this is a flight tracking app that monitors airspace near a particular airport, allowing the user to monitor flights based on different criteria such as arrival airport or flight number.

## How to use the sample

Tap the "Query Flights" button and select a query to perform from the menu. Once the query is complete, a list of the resulting flights will be displayed. Tap on a flight to see its latest attributes in real-time.

## How it works

1. Create a `DynamicEntityDataSource` to stream dynamic entity events.
2. Create `DynamicEntityQueryParameters` and set its properties to specify the parameters for the query:
    1. To spatially filter results, set the `geometry` and `spatialRelationship`. The spatial relationship is `intersects` by default.
    2. To query entities with certain attribute values, set the `whereClause`.
    3. To get entities with specific track IDs, modify the `trackIDs` collection.
3. To perform a dynamic entities query, use `DynamicEntityDataSource.queryDynamicEntities(using:)` to query with multiple criteria (such as track IDs, spatial, and/or attribute filters), or use `DynamicEntityDataSource.queryDynamicEntities(withTrackIDs:)` if you want to query *only* by track IDs.
4. When complete, get the dynamic entities from the result using `DynamicEntityQueryResult.entities()`.
5. Use `DynamicEntity.changes` to get the entities' change notifications.
6. Get the new observation from the resulting `DynamicEntityChangedInfo` objects using `receivedObservation` and use `dynamicEntityWasPurged` to determine whether a dynamic entity has been purged.

## Relevant API

* [DynamicEntity](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/dynamicentity)
* [DynamicEntityChangedInfo](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/dynamicentitychangedinfo)
* [DynamicEntityDataSource](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/dynamicentitydatasource)
* [DynamicEntityLayer](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/dynamicentitylayer)
* [DynamicEntityObservation](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/dynamicentityobservation)
* [DynamicEntityObservationInfo](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/dynamicentityobservationinfo)
* [DynamicEntityQueryParameters](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/dynamicentityqueryparameters)
* [DynamicEntityQueryResult](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/dynamicentityqueryresult)

## About the data

This sample uses the [PHX Air Traffic JSON](https://www.arcgis.com/home/item.html?id=c78e297e99ad4572a48cdcd0b54bed30) portal item, which is hosted on ArcGIS Online and downloaded automatically. The file contains JSON data for mock air traffic around the Phoenix Sky Harbor International Airport in Phoenix, AZ, USA. The decoded data is used to simulate dynamic entity events through a `CustomDynamicEntityDataSource`, which is displayed on the map with a `DynamicEntityLayer`.

## Additional information

A dynamic entities query is performed on the most recent observation of each dynamic entity in the data source at the time the query is executed. As the dynamic entities change, they may no longer match the query parameters.

## Tags

data, dynamic, entity, live, query, real-time, search, stream, track
