# Device Microservice (ms-device) Single Table Schema

Data model for Devices and Device Configuration

## Contents

[[_TOC_]]

::include{file=./common.md}

## High velocity Battery data update storage

As we will be dealing with a high volume of battery update events we will not store each battery update into Dynamo DB as this would result in millions of writes each day.
Worst case we will receive 720 battery updates per watch per day, and potentially 2,880 updates per app per day.
To provide the best user experience and minimize write related cost we will leverage ElastiCache to record battery updates. The battery update pattern will work as follows:

1. Battery Update received for a user and device
2. Check ElastiCache for the last cached battery and last db write time for this user and device
3. If:
   - the last DB update time is greater than 15mins OR the trigger was a manual request
     - Record the battery update as a battery Entity in Dynamo DB
     - Update the last db write time and new battery in Elasticache
   - Else:
     - Record the new battery state in Elasticache

## Specific Table Config for this service

### Regional Tables

| Setting                | Value                                       |
| ---------------------- | ------------------------------------------- |
| Name                   | ms-device-{{envId}}-**device**Table{{hash}} |
| Indexes                | gsi1                                        |
| TTL                    | expiresAt                                   |
| Deletion Protection    | Production Only                             |
| Point in time recovery | Yes                                         |
| Streams                | None                                        |
| Encrypted              | Yes - spacetalk-app                         |

### Global Table

| Setting                | Value                                             |
| ---------------------- | ------------------------------------------------- |
| Name                   | ms-device-{{envId}}-**deviceGlobal**Table{{hash}} |
| Indexes                | gsi1                                              |
| TTL                    | expiresAt                                         |
| Deletion Protection    | Production Only                                   |
| Point in time recovery | Yes                                               |
| Streams                | None                                              |
| Encrypted              | Yes - spacetalk-app                               |
| Entities stored        | firmware, control, control-profile                |

::include{file=./ms-device/ms-device-firmware.md}

::include{file=./ms-device/ms-device-control.md}

::include{file=./ms-device/ms-device-control-profile.md}

::include{file=./ms-device/ms-device-config-profile.md}

::include{file=./ms-device/ms-device-state.md}

::include{file=./ms-device/ms-device-battery.md}

::include{file=./ms-device/ms-device-message-log.md}

::include{file=./ms-device/ms-device-device-model.md}

::include{file=./ms-device/ms-device-config-settings.md}