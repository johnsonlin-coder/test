# Service layer API Endpoint overview

> Section Still in progress

The following high level API structure exists:

| Top level endpoint                     | Overview                                                                                                                                        |
| -------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------- |
| https://{{API\_URI}}/{{service}}/\*    | Services targeted for use by the UI Must be authorised with a Secure Cookie (with certain exceptions) Internal documentation will be available. |
| https://{{API\_URI}}/{{service}}/v1/\* | Services targeted for third-party use. Must be authorised with an API Access Token. End User documentation will be available.                   |

Under the **https://{{API\_URI}}/** path the following service endpoints will be available

| API Path   | Overview                                           |
| ---------- | -------------------------------------------------- |
| /auth/...  | Provides access to services defined under ms-auth  |
| /audit/... | Provides access to services defined under ms-audit |

**TBC**
