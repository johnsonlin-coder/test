## Entity: Rewards

Records reward app config information. Service will need to update rewards end date if all items completed. 

ElectroDB Entity ID: reward

### Patterns

Should support the following access patterns:

| Access Patterns               | Table/GSI | Operation  | Key Condition                                                   | Filter | Notes                                             |
| ----------------------------- | --------- | ---------- | --------------------------------------------------------------- | ------ | ------------------------------------------------- |
| List all Rewards for group    | Table     | Query      | PK: $ms-goal#gid_ULID<br>SK: begins with $reward_1              | -      | -                                                 |
| List active Rewards for group | GSI1      | Query      | PK: $ms-goal#gid_ULID<br>SK: greater than $reward_1#endtime_NOW | -      | -                                                 |
| Update Rewards Goal for Group | Table     | UpdateItem | PK: $ms-goal#gid_ULID<br>SK: $reward_1#rewardid_ULID            | -      | -                                                 |
| Update Rewards Goal for User  | Table     | UpdateItem | PK: $ms-goal#gid_ULID<br>SK: $reward_1#rewardid_ULID            | -      | Service will need to do a look up of active first |

### Schema

| field         | type            | format                                    | Description                                                                                      |
| ------------- | --------------- | ----------------------------------------- | ------------------------------------------------------------------------------------------------ |
| pk            | string (PK)     | $ms-goal#gid_ULID                         | Partition key will be the root parent group.                                                     |
| sk            | string (SK)     | $reward_1#rewardid_ULID                   | Sort key is the unique reward ULID                                                               |
| gsi1pk        | string (GSI1PK) | $ms-goal#gid_ULID                         | Partition key will be the URI of the owner group                                                 |
| gsi1sk        | string (GSI1SK) | $reward_1#endtime_TIMESTAMP#rewardid_ULID | Sort key is the end date and reward ULID.                                                        |
| rewardId      | string          | ULID                                      | Unique ID for reward                                                                             |
| gid           | string          | ULID                                      | Unique ID for group that owns this reward                                                        |
| participants  | ?string[]       | ['ULID']                                  | List of recipients in the group who should be part of the reward                                 |
| name          | string          | Name                                      | User friendly name for the reward                                                                |
| stars         | number          | 5                                         | Number of stars available to collect                                                             |
| needsApproval | boolean         | true                                      | Whether claims need approval                                                                     |
| reasons       | string[]        | ['reason']                                | Reasons for getting stars                                                                        |
| results       | List[Map]       | [{claim}]                                 | Map of users by id with sets of Result schemas                                                   |
| endTime       | number          | 1747398896                                | UTC Unix Epoch timestamp in s of when this reward will end. Default is 2099-12-31T23:59:59       |
| endedAt       | ?number         | 1747398896789                             | UTC Unix Epoch timestamp in ms of when this entry was ended.                                     |
| endedBy       | ?string         | principalResourceString                   | ID of the user or system who created the subscription                                            |
| createdAt     | number          | 1747398896789                             | UTC Unix Epoch timestamp in ms of when this entry was first created.                             |
| createdBy     | string          | principalResourceString                   | ID of the user or system who created the subscription                                            |
| updatedAt     | ?number         | 1747398896789                             | UTC Unix Epoch timestamp in ms of when this entry was updated.                                   |
| updatedBy     | ?string         | principalResourceString                   | ID of the user or system who cancelled the subscription                                          |
| rewardImage   | ?string         | /fffff/ffff.png                           | An image for the reward                                                                          |
| expiresAt     | ?number (TTL)   | 1745801921                                | UTC Unix Epoch timestamp in s of when this item should expire. Default is endTime + 60 days.     |
| \_\_edb_e\_\_ | string          | REWARD                                    | Entity Type used by ElectroDb                                                                    |
| \_\_edb_v\_\_ | string          | 1                                         | Entity Version used by ElectroDb                                                                 |

User Result Schema (Claim)

| field           | type    | format        | Description                                                          |
| --------------- | ------- | ------------- | -------------------------------------------------------------------- |
| userId          | string  | ULID          | ID of the user who claimed the result                                |
| reason          | string  | Reason        | Reason for result                                                    |
| time            | number  | 1747398896789 | UTC Unix Epoch timestamp in ms of when this entry was first created. |
| approved        | boolean | true          | Whether result approved                                              |
| resultId        | string  | ULID          | Unique ID for result                                                 |
| pendingApproval | boolean | true          | Whether result is pending approval                                   |

### Sample Object

```json
{
  "pk": "$ms-goal#gid_01jw5zq188vd2bskfgtqjqcx5g",
  "sk": "$reward_1#rewardid_01jwj7g2bbgqma9a7za3w2zjza",
  "gsi1pk": "$ms-goal#gid_01jw5zq188vd2bskfgtqjqcx5g",
  "gsi1sk": "$reward_1#endtime_1747398896789#rewardid_01jwj7g2bbgqma9a7za3w2zjza",
  "rewardId": "01JWJ7G2BBGQMA9A7ZA3W2ZJZA",
  "gid": "01JW5ZQ188VD2BSKFGTQJQCX5G",
  "participants": ["01JWJ8538EPZDQCJY6TJ24SFEZ"],
  "name": "My reward chart",
  "stars": 5,
  "needsApproval": true,
  "reasons": ["some reason 1", "some reason 2", "some reason 3"],
  "rewardImage": "ms-goal/rewardimage/group/01JW6B927MT1X0GCN50XBCSGVX/reward/01JWJB65E6PQZQ3K98EWM6MP6D/rewardImage.png",
  "results": [
    {
      "userId": "01JWJ9M3TE264HF1QHRNKV59W1",
      "reason": "some reason 1",
      "time": 1746580479503,
      "approved": true,
      "resultId": "01JWJ9M3TE264HF1QHRNKV59W1",
      "pendingApproval": false
    }
  ],
  "endTime": 1746580479503,
  "endedAt": 1746580479503,
  "endedBy": "user:01JWJ8P8PAG8NJC8EPDTCEPH10",
  "createdAt": 1746580479503,
  "createdBy": "user:01JWJ8P8PAG8NJC8EPDTCEPH10",
  "updatedAt": 1746580479503,
  "updatedBy": "user:01JWJ8P8PAG8NJC8EPDTCEPH10",
  "expiresAt": 1746580479,
  "__edb_e__": "REWARD",
  "__edb_v__": "1"
}
```

Approximate Item Size: 1 KB
