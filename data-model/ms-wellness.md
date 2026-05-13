# Wellness Microservice (ms-wellness) Single Table Schema

Data model for all activity health (non-AI) and wellness information

## Contents

[[_TOC_]]

::include{file=./common.md}

## High velocity wellness data update storage

As we will be dealing with a high volume of activity update events we will not store each activity update into Dynamo DB as this would result in millions of writes each day.
Worst case we will receive 720 location updates per watch per day App will need to be limited to same (once every 2 mins).
To provide the best user experience and minimize write related cost we will leverage ElastiCache to record activity updates. The location update pattern will work as follows:

Note eventually we will use OpenSearch for more granular storage and aggregation. But for now we will aggregate on a daily basis.

For now we will be able to query DynamoDB to get:
- all individual feelings/moods in the last month using the Activity entity
- all hourly step and heart rate counts in the last 24 hour using the Activity entity
- all daily step and heart rate counts in the last 30 days using the Activity Aggregate entity

1. Activity Update received for a user and device
2. If:
   - the event is a feelings/mood update
     - Create an activity entity in DynamoDb
   - Else: Check ElastiCache for last db aggregate write time and values for this user and device
     - If:
        - the last DB update time is greater than 60mins
          - Get all new cached activities
          - Create a consolidated Activity entity with these individual activities. If this splits across midnight in the users time zone, Step counts before this can be ignored.
          - Get the last aggregate entry written to the DB (from cache or from dynamo)
          - Update the averages
          - Store the new entry to Dynamo and update cached aggregate entry. 
          - Batch Write the the updates
          - Flush the recently cached activities from the Cache.
        - Else:
          - Record the new activity data in Elasticache
3. Fire activity update event.

## Specific Table Config for this service

### Regional Tables

| Setting                | Value                                     |
| ---------------------- | ----------------------------------------- |
| Name                   | ms-wellness-{{envId}}-**wellness**Table{{hash}} |
| Indexes                | gsi1                                      |
| TTL                    | expiresAt                                 |
| Deletion Protection    | Production Only                           |
| Point in time recovery | Yes                                       |
| Streams                | None                                      |
| Encrypted              | Yes - spacetalk-app                       |

### Global Table

No Global replications for this table

::include{file=./ms-wellness/ms-wellness-health-profile.md}

::include{file=./ms-wellness/ms-wellness-activity-aggregate.md}

::include{file=./ms-wellness/ms-wellness-activity.md}

::include{file=./ms-wellness/ms-wellness-target.md}

::include{file=./ms-wellness/ms-wellness-target-members.md}

::include{file=./ms-wellness/ms-wellness-target-results.md}