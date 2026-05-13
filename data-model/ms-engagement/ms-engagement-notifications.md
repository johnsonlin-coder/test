## Entity: Notification

Likely to be used to store notification event config.

Perhaps can be used to trigger battery charge notifications.

ElectroDB Entity ID: notif

### Patterns

Should support the following access patterns:

| Access Patterns                                   | Table/GSI | Operation | Key Condition                                                                                | Filter | Notes |
| ------------------------------------------------- | --------- | --------- | -------------------------------------------------------------------------------------------- | ------ | ----- |
| Get all notifications delivered to the user       | GSI1      | Query     | PK: $ms-engagement#uid_ULID<br>SK: begins with $promo_1#delivered_true                       | -      | -     |
| Get due scheduled notifications not yet delivered | GSI1      | Query     | PK: $ms-engagement#type_scheduled#delivered_false<br>SK: less than $notif_1#deliverytime_NOW | -      | -     |
| Create notification for user                      | Table     | PutItem   | PK: $ms-engagement#uid_ULID<br>SK: $notif_1#type_TYPE#nid_ULID                               | -      | -     |

### Schema

| field               | type            | format                                                  | Description                                                                                                                                   |
| ------------------- | --------------- | ------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------- |
| pk                  | string (PK)     | $ms-engagement#uid_ULID                                 | Partition key will be the User ID                                                                                                             |
| sk                  | string (SK)     | $notif_1#type_TYPE#nid_ULID                             | Sort key is the type and unique notification ID                                                                                               |
| gsi1pk              | string (GSI1PK) | $ms-engagement#type_TYPE#delivered_BOOL                 | Partition key will be the User ID and type                                                                                                    |
| gsi1sk              | string (GSI1SK) | $promo_1#deliverytime_TIMESTAMP#nid_ULID                | Sort key is the end date and promo id                                                                                                         |
| gsi2pk              | string (GSI2PK) | $ms-engagement#uid_ULID                                 | Partition key will be the User ID and type                                                                                                    |
| gsi2sk              | string (GSI2SK) | $promo_1#delivered_BOOL#deliverytime_TIMESTAMP#nid_ULID | Sort key is the end date and promo id                                                                                                         |
| uid                 | string          | ULID                                                    | Unique ID for the notif                                                                                                                       |
| nid                 | string          | ULID                                                    | Sortable ULID for the notification                                                                                                            |
| type                | string          | code                                                    | Notification Type code                                                                                                                        |
| recurring           | ?boolean        | false                                                   | For scheduled notification. True if it's a recurring notification. False if it's a one time notification.                                     |
| days                | ?number[]       | [0,1,2]                                                 | Days the scheduled notification is enabled on repeat. 0 = Sun.                                                                                |
| message             | Map             | {message}                                               | Message details object. Variants listed below                                                                                                 |
| deliveryTime        | number          | 1747398896789                                           | UTC Unix Epoch timestamp in ms of when this notification was actually delivered at or scheduled to be delivered                               |
| delivered           | boolean         | true                                                    | Whether the message has been delivered                                                                                                        |
| deliveryAttemptedAt | ?number         | 1747398896789                                           | UTC Unix Epoch timestamp in ms of when delivery was attempted. This is set when we need to send and track. It can also be 0 to indicate reset |
| deliveredAt         | ?number         | 1747398896789                                           | UTC Unix Epoch timestamp in ms of when delivery was confirmed especially for send and track.                                                  |
| failedReason        | ?string         | 'timeout'                                               | Reason if delivery failed                                                                                                                     |
| createdAt           | number          | 1747398896789                                           | UTC Unix Epoch timestamp in ms of when this entry was updated and or created                                                                  |
| updatedAt           | ?number         | 1747398896789                                           | UTC Unix Epoch timestamp in ms of when this entry was updated.                                                                                |
| expiresAt           | ?number (TTL)   | 1745801921                                              | UTC Unix Epoch timestamp in s of when this notification should expire.                                                                        |
| \_\_edb_e\_\_       | string          | NOTIF                                                   | Entity Type used by ElectroDb                                                                                                                 |
| \_\_edb_v\_\_       | string          | 1                                                       | Entity Version used by ElectroDb                                                                                                              |

TTL:

-   5 days TTL for posted type or delivered scheduled type
-   No TTL for scheduled type (delivered:false)
-   1 day TTL for delivered battery message type  
    <br>

Valid Notification Types:

-   scheduled
-   posted

### Sample Object

```json
{
 "pk": "$ms-engagement#uid_01j4t98466nt5rtnbd40zdav5z",
 "sk": "$notif_1#type_posted#nid_01kab9zxh8p8t31g70x2sm6m9t",
 "createdAt": 1763463657000,
 "days": [
  0,
  1,
  2,
  3,
  4,
  5,
  6
 ],
 "delivered": false,
 "deliveryTime": 1763463657000,
 "expiresAt": 1771372800000,
 "gsi1pk": "$ms-engagement#type_posted#delivered_false",
 "gsi1sk": "$promo_1#deliverytime_1763463657000#nid_01kab9zxh8p8t31g70x2sm6m9t",
 "gsi2pk": "$ms-engagement#uid_01j4t98466nt5rtnbd40zdav5z",
 "gsi2sk": "$promo_1#delivered_false#deliverytime_1763463657000#nid_01kab9zxh8p8t31g70x2sm6m9t",
 "message": {
  "did": "imei:352103260432659",
  "schema": 1,
  "type": "batt-charge-remind",
  "uid": "01J4T98466NT5RTNBD40ZDAV5Z"
 },
 "nid": "01KAB9ZXH8P8T31G70X2SM6M9T",
 "recurring": true,
 "type": "posted",
 "uid": "01J4T98466NT5RTNBD40ZDAV5Z",
 "updatedAt": 1763463657000,
 "__edb_e__": "NOTIF",
 "__edb_v__": "1"
}
```

Approximate Item Size: 0.52 KB

### Message Type: device-state v1

```json
{
    "type": "device-state",
    "schema": 1,
    "state": "battery-low", // State indicator
    "uid": "", // User ID of the device wearer
    "did": "" // Device ID of the device
}
```

Possible States:

-   battery-low
-   battery-charging
-   battery-recovered
-   battery-flat
-   on-wrist
-   removed-from-wrist
-   powered-on
-   powered-off
-   location-update-success
-   location-update-fail
-   location-request-success
-   location-request-fail
-   new-firmware-available

### Message Type: location-safe-zone-alert v1

```json
{
    "type": "location-safe-zone-alert",
    "schema": 1,
    "state": "arrival-success", // State indicator
    "uid": "", // User ID of the device wearer
    "did": "", // Device ID of the device
    "zid": "" // Zone ID of the device
}
```

Possible States:

-   arrival-success
-   arrival-fail
-   leave-success
-   leave-fail
-   leave-between
-   arrive-between

### Message Type: device-blocked-message v1

```json
{
    "type": "device-blocked-contact",
    "schema": 1,
    "type": "sms", // one of sms or call or mms
    "uid": "", // User ID of the device wearer
    "did": "", // Device ID of the device
    "message": "", // Contents of blocked message
    "sender": "" // sender of blocked item
}
```

### Message Type: batt-charge-remind v1

```json
{
    "type": "batt-charge-remind",
    "schema": 1,
    "uid": "", // User ID of the device wearer
    "did": "" // Device ID of the device that needs charged
}
```

### Message Type: goal-reward-request v1

```json
{
    "type": "goal-reward-request",
    "schema": 1,
    "uid": "", // User ID of the user requesting the approval,
    "rewardId": "", // Reward ID
    "time": "", // Time of the reason
    "reason": "" // User ID of the user requesting the approval
}
```

### Message Type: goal-reminder v1

```json
{
    "type": "goal-reminder",
    "schema": 1,
    "reminderId": "" // ID for the reminder,
}
```

### Message Type: care-alert-state v1

```json
{
    "type": "care-alert-state",
    "schema": 1,
    "state": "sos-triggered",
    "affecteduid": "", // User ID of the user triggering action
    "dismissinguid": "", // User ID of the person who cancelled the alert
    "did": "" // Device ID of the device
}
```

Possible States:

-   sos-triggered
-   sos-cancelled
-   fall-triggered
-   fall-cancelled

### Message Type: info v1

```json
{
    "type": "info",
    "schema": 1,
    "label": "", // i18N label to show
    "fallbackText": "" // Text to show if no translation label available.
}
```

### Message Type: offer v1

```json
{
    "type": "offer",
    "schema": 1,
    "label": "", // i18N label to show
    "fallbackText": "", // Text to show if no translation label available.
    "link": "" // url to link to
}
```
