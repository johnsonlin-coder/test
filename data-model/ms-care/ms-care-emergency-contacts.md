## Entity: Emergency Contacts

Persists emergency contacts to be contacted on an alert

ElectroDB Entity ID: emcntcts

### Patterns

Should support the following access patterns:

| Access Patterns                      | Table/GSI | Operation    | Key Condition                                                     | Filter | Notes |
| ------------------------------------ | --------- | ------------ | ----------------------------------------------------------------- | ------ | ----- |
| Get Emergency Contacts for device    | Table     | GetItem      | PK: $ms-care#attachment_did_ULID<br/>SK: $emcntcts_1              | -      |       |
| Get Emergency Contacts for user      | Table     | GetItem      | PK: $ms-care#attachment_uid_ULID<br/>SK: $emcntcts_1              | -      |       |
| Get Emergency Contacts for group     | Table     | GetItem      | PK: $ms-care#attachment_rgid_ULID<br/>SK: $emcntcts_1             | -      |       |
| Get Emergency Contacts for multiple  | Table     | BatchGetItem | PK: $ms-care#attachment\_[did/uid/rgid]\_ULID<br/>SK: $emcntcts_1 | -      | -     |
| Update Emergency Contacts for device | Table     | UpdateItem   | PK: $ms-care#attachment_did_ULID<br/>SK: $emcntcts_1              | -      | -     |
| Update Emergency Contacts for user   | Table     | UpdateItem   | PK: $ms-care#attachment_uid_ULID<br/>SK: $emcntcts_1              | -      | -     |
| Update Emergency Contacts for group  | Table     | UpdateItem   | PK: $ms-care#attachment_rgid_ULID<br/>SK: $emcntcts_1             | -      | -     |

### Schema

| field         | type        | format                                             | Description                                                          |
| ------------- | ----------- | -------------------------------------------------- | -------------------------------------------------------------------- |
| pk            | string (PK) | $ms-care#attachment\_[did/uid/rgid]\_ULID/DEVICEID | Partition key will be the attachment id                              |
| sk            | string (SK) | $emcntcts_1                                        | Sort key is if the type                                              |
| attachment    | string      | did_ULID or uid_ULID or rgid_ULID                  | Device, User or Group to whom these contacts apply                   |
| contacts      | Contacts[]  | See Contacts type below                            | Array of emergency contacts with their details                       |
| pattern       | string      | parallel                                           | One of parallel or round-robin.                                      |
| createdAt     | number      | 1747398896789                                      | UTC Unix Epoch timestamp in ms of when this entry was first created. |
| updatedAt     | ?number     | 1747398896789                                      | UTC Unix Epoch timestamp in ms of when this entry was last updated.  |
| \_\_edb_e\_\_ | string      | EMCNTCTS                                           | Entity Type used by ElectroDb                                        |
| \_\_edb_v\_\_ | string      | 1                                                  | Entity Version used by ElectroDb                                     |

### Contacts Type

The `contacts` field is an array of objects that can be one of two types. Note: The system no longer supports the composite contact ID format (e.g., gid_ULID#cid_ULID).

#### SpacetalkUser Contact

| field    | type   | Description                    |
| -------- | ------ | ------------------------------ |
| type     | string | "spacetalk-user"               |
| schema   | number | Schema version (currently 1)   |
| sequence | number | Sequence number (1, 2, 3, ...) |
| userId   | string | User ID in format uid_ULID     |

#### CustomContact

| field       | type   | Description                                                           |
| ----------- | ------ | --------------------------------------------------------------------- |
| type        | string | "custom-contact"                                                      |
| schema      | number | Schema version (currently 1)                                          |
| sequence    | number | Sequence number (1, 2, 3, ...)                                        |
| phoneNumber | string | Phone number in E.164 format (e.g., +1234567890) - validated on write |
| name        | string | Name of the custom contact                                            |

### Sample Objects

#### User Emergency Contacts

```json
{
  "pk": "$ms-care#attachment_uid_01jwg6zz1pm9skhfasy0j3vyht",
  "sk": "$emcntcts_1",
  "attachment": "uid_01jwg6zz1pm9skhfasy0j3vyht",
  "contacts": [
    {
      "type": "spacetalk-user",
      "schema": 1,
      "sequence": 1,
      "userId": "uid_01jwg6yy1cdcb5ths4wwgkbtfv"
    },
    {
      "type": "custom-contact",
      "schema": 1,
      "sequence": 2,
      "phoneNumber": "+61412345678",
      "name": "Emergency Contact 1"
    }
  ],
  "pattern": "parallel",
  "createdAt": 1746580479503,
  "updatedAt": 1746580479503,
  "__edb_e__": "EMCNTCTS",
  "__edb_v__": "1"
}
```

#### Device Emergency Contacts

```json
{
  "pk": "$ms-care#attachment_did_imei:352103262165380",
  "sk": "$emcntcts_1",
  "attachment": "did_imei:352103262165380",
  "contacts": [
    {
      "type": "custom-contact",
      "schema": 1,
      "sequence": 1,
      "phoneNumber": "+61987654321",
      "name": "Device Owner"
    }
  ],
  "pattern": "round-robin",
  "createdAt": 1746580479503,
  "updatedAt": 1746580479503,
  "__edb_e__": "EMCNTCTS",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.6 KB
