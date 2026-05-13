## Common concepts

A ? in front of a type indicates OPTIONAL

**principalResourceString** is one of:

- user:**ULID**/session:**sessionId**
- user:**ULID**/impsession:**sessionId**
- user:**ULID**/accesstoken:**tokenId**
- org:**ULID**/accesstoken:**sessionId**
- system
- system/stripe:**eventId**

**rgid** is short for Root Group ID and is a ULId of a top level group. e.g. a family or org group.

**sgid** is short for Sub Group ID and is a GROUPURI of a group. This indicates the full path from root down to the current sub group. It is delimited by forward slashes and contains the path from Root group ULID down to the current group. e.g. ULID-OF-ROOT/ULID-OF-SUBGROUP

## Common variables

The following variables will be common to all entities...

| field         | type            | format                       | Description                                                                                   |
| ------------- | --------------- | ---------------------------- | --------------------------------------------------------------------------------------------- |
| pk            | string (PK)     | $service-id#varies           | Partition Key                                                                                 |
| sk            | string (SK)     | $entity_entityVersion#varies | Sort Key                                                                                      |
| gsi1pk        | ?string (GSIPK) | $service-id#varies           | OPTIONAL Global Secondary Index #1 Partition Key                                              |
| gsi1sk        | ?string (GSISK) | $entity_entityVersion#varies | OPTIONAL Global Secondary Index #1 Sort Key                                                   |
| gsi2pk        | ?string (GSIPK) | $service-id#varies           | OPTIONAL Global Secondary Index #2 Partition Key                                              |
| gsi2sk        | ?string (GSISK) | $entity_entityVersion#varies | OPTIONAL Global Secondary Index #2 Sort Key                                                   |
| gsi3pk        | ?string (GSIPK) | $service-id#varies           | OPTIONAL Global Secondary Index #3 Partition Key                                              |
| gsi3sk        | ?string (GSISK) | $entity_entityVersion#varies | OPTIONAL Global Secondary Index #3 Sort Key                                                   |
| createdAt     | number          | 1747398896789                | UTC Unix Epoch timestamp in milliseconds of when the record was created                       |
| updatedAt     | ?number         | 1747398896789                | OPTIONAL UTC Unix Epoch timestamp in milliseconds of when the record was updated              |
| expiresAt     | ?number         | 1745801921                   | OPTIONAL UTC Unix Epoch timestamp in **seconds** of when the record will expire automatically |
| \_\_edb_e\_\_ | string          | TYPE                         | Entity Type used by ElectroDb                                                                 |
| \_\_edb_v\_\_ | string          | 1                            | Entity Version used by ElectroDb                                                              |

Note: Global Secondary Indexes (gsi1, gsi2, gsi3) may not be needed on all tables.

## Common table config

expiresAt will be configured as the Dynamo Table TTL.
