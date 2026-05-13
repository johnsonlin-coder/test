# Location Microservice (ms-location) Single Table Schema

Data model for all locations and safe zone information.

## Contents

[[_TOC_]]

::include{file=./common.md}

## High velocity Location data update storage

As we will be dealing with a high volume of location update events we will not store each location update into Dynamo DB as this would result in millions of writes each day.
Worst case we will receive 720 location updates per watch per day, and potentially 2,880 updates per app per day.
To provide the best user experience and minimize write related cost we will leverage ElastiCache to record location updates. The location update pattern will work as follows:

1. Location Update received for a user and device
2. Check ElastiCache for the last cached location and last db write time for this user and device
3. If:
   - the new location is more than 15metres away (based on lat/lng) from the last cached location OR the last DB update time is greater than 15mins OR the trigger was a manual request
     - Record the location to as a Location Entity in Dynamo DB
     - Update the last db write time and new location in Elasticache
   - Else:
     - Record the new location in Elasticache
4. Compare last location and new location. If changed do a safe zone check.
5. Fire location update event.

## Specific Table Config for this service

### Regional Tables

| Setting                | Value                                           |
| ---------------------- | ----------------------------------------------- |
| Name                   | ms-location-{{envId}}-**location**Table{{hash}} |
| Indexes                | gsi1                                            |
| TTL                    | expiresAt                                       |
| Deletion Protection    | Production Only                                 |
| Point in time recovery | Yes                                             |
| Streams                | None                                            |
| Encrypted              | Yes - spacetalk-app                             |

### Global Table

| Setting                | Value                                                 |
| ---------------------- | ----------------------------------------------------- |
| Name                   | ms-location-{{envId}}-**locationGlobal**Table{{hash}} |
| Indexes                | gsi1, gsi2                                            |
| TTL                    | expiresAt                                             |
| Deletion Protection    | Production Only                                       |
| Point in time recovery | Yes                                                   |
| Streams                | None                                                  |
| Encrypted              | Yes - spacetalk-app                                   |
| Entities stored        | zone, zonesub                                         |

::include{file=./ms-location/ms-location-location.md}

::include{file=./ms-location/ms-location-zone.md}

::include{file=./ms-location/ms-location-zone-subscribers.md}
