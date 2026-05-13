## Entity: Account

Defines a users login method (password, sso, google etc)

ElectroDB Entity ID: account

### Patterns

Should support the following access patterns:

| Access Patterns      | Table/GSI | Operation  | Key Condition                                         | Filter | Notes |
| -------------------- | --------- | ---------- | ----------------------------------------------------- | ------ | ----- |
| Get account by user  | Table     | GetItem    | PK: $ms-auth#uid_ULID<br>SK: $account_1#providerid_ID | -      | -     |
| Update account by id | Table     | UpdateItem | PK: $ms-auth#uid_ULID<br>SK: $account_1#providerid_ID | -      | -     |

### Schema

| field                 | type          | format                   | Description                                                                                                           |
| --------------------- | ------------- | ------------------------ | --------------------------------------------------------------------------------------------------------------------- |
| pk                    | string (PK)   | $ms-auth#uid_ULID        | Partition key will be the user id                                                                                     |
| sk                    | string (SK)   | $account_1#providerid_ID | Sort key is the provider type                                                                                         |
| uid                   | string        | ULID                     | The user ID                                                                                                           |
| tenant                | string        | AU/EU/US                 | The users tenanted region                                                                                             |
| providerId            | string        | ID                       | The id of the provider, 'credential' will be default for email/pass                                                   |
| accountId             | ?string       | ID                       | The account ID from the provider                                                                                      |
| accessToken           | ?string       | token                    | The access token of the account. Returned by the provider                                                             |
| refreshToken          | ?string       | token                    | The refresh token of the account. Returned by the provider                                                            |
| accessTokenExpiresAt  | ?number       | token                    | The time when the access token expires                                                                                |
| refreshTokenExpiresAt | ?number       | token                    | The time when the refresh token expires                                                                               |
| expiresAt             | ?number (TTL) | 1745801921               | UTC Unix Epoch timestamp in **Seconds** of when this item should expire. same as refresh token. Present for wearables |
| scope                 | ?string       | token                    | The scope of the account. Returned by the provider                                                                    |
| idToken               | ?string       | token                    | The id token returned by the provider                                                                                 |
| createdAt             | number        | 1747398896789            | UTC Unix Epoch timestamp in ms of when this entry was first created.                                                  |
| updatedAt             | number        | 1747398896789            | UTC Unix Epoch timestamp in ms of when this entry was last updated.                                                   |
| lastLoginDate         | ?number       | 1747398896789            | UTC Unix Epoch timestamp in ms of when this account last logged in.                                                   |
| \_\_edb_e\_\_         | string        | ACCOUNT                  | Entity Type used by ElectroDb                                                                                         |
| \_\_edb_v\_\_         | string        | 1                        | Entity Version used by ElectroDb                                                                                      |

### Provider types

- credential - used for standard username password login

### Sample Object

```json
{
  "pk": "$ms-auth#uid_01k0p7jr1tjymnpn2agc7hxe2p",
  "sk": "$account_1#providerid_credential",
  "uid": "01K0P7JR1TJYMNPN2AGC7HXE2P",
  "tenant": "AU",
  "providerId": "credential",
  "accountId": "01K0P7JR6Z2924CGNXDE95GE2J",
  "createdAt": 1746580479503,
  "updatedAt": 1746580479503,
  "__edb_e__": "ACCOUNT",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.5 KB
