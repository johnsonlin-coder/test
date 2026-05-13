## Entity: Safety Profile Config

Stores the safety profile configuration for a user, typically managed by a third-party DNS filtering service like NextDNS.

ElectroDB Entity ID: safprof

### Patterns

Should support the following access patterns:

| Access Patterns                                    | Table/GSI | Operation  | Key Condition                                          | Filter | Notes |
| -------------------------------------------------- | --------- | ---------- | ------------------------------------------------------ | ------ | ----- |
| Update safety filter config for a user             | Table     | UpdateItem | PK: $ms-care#uid_ULID                                  | -      | -     |
| Read safety filter config for a user               | Table     | GetItem    | PK: $ms-care#uid_ULID                                  | -      | -     |
| Delete safety filter config for a user             | Table     | UpdateItem | PK: $ms-care#uid_ULID                                  | -      | -     |

### Schema

| field           | type             | format                        | Description                                                                      |
| -------------   | ---------------- | ----------------------------- | --------------------------------------------------------------------             |
| pk              | string (PK)      | $ms-care#uid_ULID             | Partition key will be the user id                                                |
| sk              | string (SK)      | $safprof_1#status            | Sort key is status of safety profile                                             |
| uid             | string           | ULID                          | User ID is the user to whom the profile applied                                  |
| profileId       | string           | fgdy267                       | Profile ID of the service managing the safety filter, e.g: NextDNS               |
| profileName     | string           | ULID                          | Profile name of the service managing the safety filter, this will be set to uid  |
| active          | boolean          | true                          | Whether safety profile config is active for user                                 |
| parentalControl | MAP              | ?{parentalcontrol}            | Parental control config applies to this user                                     |
| allowList       | List             | [test.com,google.com]         | List of domains to allow                                                         |     
| denyList        | List             | [test1.com,google1.com]       | List of domains to deny.                                                         |     
| privacy         | MAP              | ?{privacy}                    | Privacy settings for the safety profile. See Privacy Schema.                     |
| settings        | MAP              | ?{settings}                   | General settings for the safety profile. See Settings Schema.                    |
| security        | MAP              | ?{security}                   | Security settings for the safety profile. See Security Schema.                   |
| setup           | MAP              | ?{setup}                      | DNS setup configuration from the safety profile service.                         |
| createdAt       | number           | 1747398896789                 | UTC Unix Epoch timestamp in ms of when this entry was first created.             |
| updatedAt       | ?number          | 1747398896789                 | UTC Unix Epoch timestamp in ms of when this entry was last updated.              |
| createdBy       | ?string          | principalResourceString       | The principal that created the record.                                           |
| updatedBy       | ?string          | principalResourceString       | The principal that last updated the record.                                      |
| \_\_edb_e\_\_   | string           | SAFPROF                       | Entity Type used by ElectroDb                                                    |
| \_\_edb_v\_\_   | string           | 1                             | Entity Version used by ElectroDb                                                 |

### Parental Control Schema

| field                | type     | format      | Description                                                                                      |
|----------------------|----------|-------------|--------------------------------------------------------------------------------------------------|
| safeSearch           | boolean  | true        | Enables SafeSearch filtering for search engines.                                                 |
| youtubeRestrictedMode| boolean  | false       | Enables YouTube Restricted Mode to filter mature content.                                        |
| blockBypass          | boolean  | false       | Prevents users from bypassing parental control restrictions.                                     |
| services             | Array    | ?{service}  | List of specific online services managed under parental control. Each follows the Service Schema.|
| categories           | Array    | ?{category} | List of blocked or restricted content categories. Each follows the Category Schema.              |

### Service Schema

| field  | type    | format | Description                                             |
|--------|---------|--------|---------------------------------------------------------|
| id     | string  | tiktok | Unique identifier for the service.                      |
| active | boolean | true   | Whether blocking or control for this service is active. |

### Category Schema

| field  | type    | format | Description                                         |
|--------|---------|--------|-----------------------------------------------------|
| id     | string  | gaming | Unique identifier for the content category.         |
| active | boolean | true   | Whether the category restriction is active.         |

### Setup Schema

| field    | type     | format                                                 | Description                                              |
|----------|----------|--------------------------------------------------------|----------------------------------------------------------|
| ipv4     | string[] | []                                                     | List of IPv4 addresses for the DNS service.              |
| ipv6     | string[] | ["2a07:a8c0::56:f98c"]                                 | List of IPv6 addresses for the DNS service.              |
| linkedIp | Map      | ?{linkedIp}                                            | Linked IP configuration details. See Linked IP Schema.   |
| dnscrypt | ?string  | "sdns://..."                                           | DNSCrypt configuration string for encrypted DNS.         |

### Linked IP Schema

| field       | type     | format                | Description                                      |
|-------------|----------|-----------------------|--------------------------------------------------|
| servers     | string[] | ["45.90.28.54"]       | List of DNS server IP addresses.                 |
| ip          | ?string  | "122.151.211.69"      | The public IP address linked to the profile.     |
| ddns        | ?string  | null                  | Dynamic DNS hostname, if configured.             |
| updateToken | ?string  | "584f22baf9b72ebb"    | Token used for updating the dynamic DNS record.  |

### Security Schema

| field                   | type    | format | Description                                                               |
|-------------------------|---------|--------|---------------------------------------------------------------------------|
| threatIntelligenceFeeds | boolean | true   | Enables blocking of threats from intelligence feeds.                      |
| aiThreatDetection       | boolean | true   | Enables AI-based threat detection.                                        |
| googleSafeBrowsing      | boolean | true   | Enables Google Safe Browsing to block malicious sites.                    |
| cryptojacking           | boolean | true   | Enables protection against cryptojacking.                                 |
| dnsRebinding            | boolean | true   | Enables protection against DNS rebinding attacks.                         |
| idnHomographs           | boolean | true   | Enables protection against IDN homograph attacks.                         |
| typosquatting           | boolean | true   | Enables protection against typosquatting.                                 |
| dga                     | boolean | true   | Enables blocking of domains generated by algorithms (DGAs).               |
| nrd                     | boolean | true   | Enables blocking of newly registered domains (NRDs).                      |
| ddns                    | boolean | true   | Enables blocking of dynamic DNS hostnames.                                |
| parking                 | boolean | true   | Enables blocking of parked domains.                                       |
| csam                    | boolean | true   | Enables blocking of Child Sexual Abuse Material (CSAM).                   |
| tlds                    | Array   | ?{tld} | List of top-level domains to block. See TLD Schema.                       |

### TLD Schema

| field | type   | format | Description                        |
|-------|--------|--------|------------------------------------|
| id    | string | "ru"   | The top-level domain to be blocked. |

### Privacy Schema

| field             | type     | format | Description                                          |
|-------------------|----------|--------|------------------------------------------------------|
| disguisedTrackers | boolean  | false  | Enables blocking of disguised third-party trackers.  |
| allowAffiliate    | boolean  | false  | Allows affiliate and tracking links.                 |
| blocklists        | string[] | []     | List of blocklist identifiers.                       |
| natives           | string[] | []     | List of native tracking domains to block.            |

### Settings Schema

| field       | type    | format        | Description                                                  |
|-------------|---------|---------------|--------------------------------------------------------------|
| logs        | MAP     | ?{logs}       | Logging settings. See Logs Schema.                           |
| blockPage   | MAP     | ?{blockPage}  | Block page settings. See Block Page Schema.                  |
| performance | MAP     | ?{performance}| Performance-related settings. See Performance Schema.        |
| bav         | boolean | false         | Enables Block Abused TLDs & Domains.                         |
| web3        | boolean | false         | Enables blocking of Web3 domains (.eth, .sol, etc.).         |

### Logs Schema

| field     | type    | format  | Description                                                  |
|-----------|---------|---------|--------------------------------------------------------------|
| enabled   | boolean | true    | Enables query logging.                                       |
| drop      | MAP     | ?{drop} | Settings for dropping specific log fields. See Drop Schema.  |
| retention | number  | 7776000 | Log retention period in seconds.                             |
| location  | string  | "us"    | The physical location where logs are stored (e.g., "us", "eu"). |

### Drop Schema

| field  | type    | format | Description                          |
|--------|---------|--------|--------------------------------------|
| ip     | boolean | false  | If true, client IP is not logged.    |
| domain | boolean | false  | If true, queried domain is not logged. |

### Block Page Schema

| field   | type    | format | Description                               |
|---------|---------|--------|-------------------------------------------|
| enabled | boolean | false  | If true, a block page is shown on DNS blocks. |

### Performance Schema

| field           | type    | format | Description                                                              |
|-----------------|---------|--------|--------------------------------------------------------------------------|
| ecs             | boolean | true   | Enables EDNS Client Subnet for more accurate geo-located responses.      |
| cacheBoost      | boolean | false  | Enables serving of stale cache entries to improve performance.           |
| cnameFlattening | boolean | false  | Enables flattening of CNAME records to speed up resolution.              |

```json
{
    "pk": "$ms-care#01F8MECHZX3TBDSZ7XRADM79YG",
    "sk": "$safprof_1#active",
    "uid": "01F8MECHZX3TBDSZ7XRADM79YG",    
    "active": false,
    "profileId": "fgdy267",
    "parentalControl": {
      "safeSearch": true,
      "youtubeRestrictedMode": true,
      "blockBypass": true,
      "services": [
        {"id": "tiktok", "active": false},
        {"id": "youtube", "active": true}
      ],
      "categories": [
        {"id": "porn", "active": true},
        {"id": "gaming", "active": true}
      ]
    },
    "allowList": ["test.com","google.com"],
    "denyList": ["test.com","google.com"],
    "privacy": {
        "disguisedTrackers": false,
        "allowAffiliate": false,
        "blocklists": [],
        "natives": []
    },
    "settings": {
        "logs": {
            "enabled": true,
            "drop": {
                "ip": false,
                "domain": false
            },
            "retention": 7776000,
            "location": "us"
        },
        "blockPage": {
            "enabled": false
        },
        "performance": {
            "ecs": true,
            "cacheBoost": false,
            "cnameFlattening": false
        },
        "bav": false,
        "web3": false
    },
    "security": {
      "threatIntelligenceFeeds": true,
      "aiThreatDetection": true,
      "googleSafeBrowsing": true,
      "cryptojacking": true,
      "dnsRebinding": true,
      "idnHomographs": true,
      "typosquatting": true,
      "dga": true,
      "nrd": true,
      "ddns": true,
      "parking": true,
      "csam": true,
      "tlds": [
        {
          "id": "ru"
        },
        {
          "id": "cn"
        }
      ]
    },
    "setup": {
        "ipv4": [],
        "ipv6": [
            "2a07:a8c0::56:f98c",
            "2a07:a8c1::56:f98c"
        ],
        "linkedIp": {
            "servers": ["45.90.28.54", "45.90.30.54"],
            "ip": "122.151.211.69",
            "ddns": null,
            "updateToken": "584f22baf9b72ebb"
        },
        "dnscrypt": "sdns://AgEAAAAAAAAAAAAOZG5zLm5leHRkbnMuaW8HLzU2Zjk4Yw"
    },
    "updatedAt": 1747398896790,
    "createdAt": 1747398896790,
    "createdBy": "user:01JT2FAJC1Q9JKP913RHJHXX4K/impsession:01JT2N4D8ZHKP0VGBQE8RJPZHM",
    "updatedBy": "user:01JT2FAJC1Q9JKP913RHJHXX4K/impsession:01JT2N4D8ZHKP0VGBQE8RJPZHM",
    "__edb_e__": "SAFPROF",
    "__edb_v__": "1"
  }
```