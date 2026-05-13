# File Storage paths

App Data will be stored in the Platform App Storage bucket named spacetalk.platform-storage.bucket.**environment**.**region_short_code** e.g. `spacetalk.platform-storage.bucket.development.apse2`

The following paths structure will be followed:

/{Service ID}/{Entity ID(s)}/{data owner partition e.g. User/X or Org/Y}/{file details}

This ensures that Life cycles for data retention can be configured at a service and entity level.

## Items currently stored:

| Service      | Type                 | Path Sample                                                                                                 | Notes                      | Retention   | Transition |
| ------------ | -------------------- | ----------------------------------------------------------------------------------------------------------- | -------------------------- | ----------- | ---------- |
| ms-comms     | Chat Attachment      | ms-comms/chat/attachment/user/**ULID**/chattype\_**gid_01JWGF4TV9AHCXKWYN639DDNZB**/**mid_ULID_file.png**" | Stored on sender side only | 6 months    | 3 months   |
| ms-comms     | Chat Message         | ms-comms/chat/message/user/**ULID**/chattype\_**gid_01JWGF4TV9AHCXKWYN639DDNZB**/**mid_ULID.json**"        | Stored on sender side only | Forever     | 3 months   |
| ms-graph     | User Avatar          | ms-graph/avatar/user/**ULID**/**avatar.png**"                                                              |                            | Most recent | -          |
| ms-graph     | Org Avatar           | ms-graph/avatar/org/**ULID**/**avatar.png**"                                                               |                            | Most recent | -          |
| ms-graph     | Group Avatar         | ms-graph/avatar/group/**ULID**/**avatar.png**"                                                             |                            | Most recent | -          |
| ms-graph     | Group Contact Avatar | ms-graph/avatar/contacts/group/**ULID**/contact/**ULID**/**avatar.png**"                                   |                            | Most recent | -          |
| ms-device    | Device Wallpaper     | ms-device/wallpaper/group/**ULID**/device/**DID**/**wallpaper.png**"                                       |                            | Most recent | -          |
| ms-health-ai | Detection Data       | ms-health-ai/detections/user/**ULID**/detect\_**ULID**/**in.csv**"                                         |                            | Forever     | 3 months   |
