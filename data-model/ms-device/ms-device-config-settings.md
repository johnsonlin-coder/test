## Schema for Device Settings Config

### Config Settings Schema for Loop

| field              | type     | format                     | Description                                                                 |
| ------------------ | -------- | -------------------------- | --------------------------------------------------------------------------- |
| modelId            | string   | DeviceModel                | The device model of the config, allows for typescript schema detection      |
| wearDetect         | boolean  | true                       | Whether the watch detects if its being worn                                 |
| pollFrequency      | number   | 4                          | Time in minutes between watch sending location and battery updates          |
| unknownCallsAndSMS | boolean  | false                      | Whether the watch can receive calls or texts from untrusted numbers         |
| presetText         | string[] | ['yes', 'no', 'on my way'] | Preset keyboard shortcuts.                                                  |
| emojis             | string[] | ['animals']                | List of enabled keyboard emojis.                                            |
| schoolMode         | Set[Map] | [{schoolsConfig}]          | List of schools mode config for device - refer schools config schema below. |
| alarms             | Set[Map] | [{alarmConfig}]            | List of schools mode config for device - refer schools config schema below. |

Possible emojis: "smilies", "animals", "food", "activity", "travel", "objects", "symbols", "flags"

**Schools Mode schema for Loop**

| field    | type      | format                | Description                                                        |
| -------- | --------- | --------------------- | ------------------------------------------------------------------ |
| name     | string    | Name                  | User friendly name for the profile                                 |
| start    | string    | HH:mm                 | Start Time                                                         |
| end      | string    | HH:mm                 | End Time                                                           |
| days     | ?number[] | [0,1,2]               | Days the mode is enabled on repeat. 0 = Sun. Not reqd if date set. |
| date     | ?string   | YYYY-MM-DD            | Date of mode. Not reqd if days set.                                |
| features | string[]  | ['feature','feature'] | Features enabled during school mode.                               |
| enabled  | boolean   | false                 | Whether mode is currently active                                   |

Possible features: "calls-in", "calls-out", "msg", "chat", "camera", "sendloc", "fitness", "alarms", "calendar", "weather", "stopwatch", "calc", "timer", "settings"

**Alarm schema for Loop**

| field   | type      | format     | Description                                                        |
| ------- | --------- | ---------- | ------------------------------------------------------------------ |
| name    | string    | Name       | User friendly name for the alarm                                   |
| time    | string    | HH:mm      | Alarm Time                                                         |
| silent  | boolean   | false      | Whether the alarm displays a notification only                     |
| days    | ?number[] | [0,1,2]    | Days the mode is enabled on repeat. 0 = Sun. Not reqd if date set. |
| date    | ?string   | YYYY-MM-DD | Date of mode. Not reqd if days set.                                |
| enabled | boolean   | false      | Whether alarm is currently active                                  |

```json
{
  // Loop
  "wearDetect": true,
  "pollFrequency": 5,
  "unknownCallsAndSMS": false,
  "presetText": ["yes", "no", "on my way"],
  "emojis": ["animals"],
  "schoolMode": [
    {
      "name": "test",
      "start": "hh:mm",
      "end": "hh:mm",
      "days": [0, 1, 2, 3, 4, 5],
      "date": "YYYY-MM-DD",
      "features": ["calls-in", "calls-out"],
      "enabled": true,
    }
  ],
  "alarms": [
    {
      "name": "test-sample",
      "time": "hh:mm",
      "silent": false,
      "days": [0, 1, 2, 3, 4, 5],
      "date": "YYYY-MM-DD"
    }
  ]
}
```

### Config Settings Schema for Adv2

Config Details schema for Adventurer 2

| field              | type      | format                     | Description                                                                 |
| ------------------ | --------- | -------------------------- | --------------------------------------------------------------------------- |
| modelId            | string    | DeviceModel                | The device model of the config, allows for typescript schema detection      |
| wearDetect         | boolean   | true                       | Whether the watch detects if its being worn                                 |
| pollFrequency      | number    | 4                          | Time in minutes between watch sending location and battery updates          |
| unknownCallsAndSMS | boolean   | false                      | Whether the watch can receive calls or texts from untrusted numbers         |
| presetText         | string[]  | ['yes', 'no', 'on my way'] | Preset keyboard shortcuts.                                                  |
| emojis             | string[]  | ['animals']                | List of enabled keyboard emojis.                                            |
| schoolMode         | List[Map] | [{schoolsConfig}]          | List of schools mode config for device - refer schools config schema below. |
| alarms             | List[Map] | [{alarmConfig}]            | List of schools mode config for device - refer schools config schema below. |
| watchAlarms        | boolean   | true                       | Whether the watch can set alarms                                            |
| videoCall          | boolean   | true                       | Whether the watch can make/receive video calls                              |
| mms                | boolean   | true                       | Whether the watch can send/receive mms                                      |
| freeText           | boolean   | true                       | Whether the watch keyboard is enabled                                       |
| feelings           | boolean   | true                       | Whether the watch can record feelings                                       |
| funnySounds        | boolean   | true                       | Whether the watch has funny sounds enabled                                  |
| faceTimeFormat     | string    | code                       | Clock display format - one of 'analog', 'digital-24', 'digital-12'          |
| faceWallpaper      | string    | path                       | Path to watch wallpaper                                                     |

Possible emojis: "smilies", "animals", "food", "activity", "travel", "objects", "symbols", "flags"

**Schools Mode schema for Adv2**

| field    | type      | format                | Description                                                        |
| -------- | --------- | --------------------- | ------------------------------------------------------------------ |
| name     | string    | Name                  | User friendly name for the profile                                 |
| start    | string    | HH:mm                 | Start Time                                                         |
| end      | string    | HH:mm                 | End Time                                                           |
| days     | ?number[] | [0,1,2]               | Days the mode is enabled on repeat. 0 = Sun. Not reqd if date set. |
| date     | ?string   | YYYY-MM-DD            | Date of mode. Not reqd if days set.                                |
| features | string[]  | ['feature','feature'] | Features enabled during school mode.                               |
| enabled  | boolean   | false                 | Whether mode is currently active                                   |

Possible features: "calls-in", "calls-out", "msg", "chat", "camera", "sendloc", "fitness", "alarms", "calendar", "weather", "stopwatch", "calc", "timer", "settings", **"buddies", "flashlight", "feelings", "awards", "videocall"**

**Alarm schema for Adv2**

| field   | type      | format     | Description                                                        |
| ------- | --------- | ---------- | ------------------------------------------------------------------ |
| name    | string    | Name       | User friendly name for the alarm                                   |
| time    | string    | HH:mm      | Alarm Time                                                         |
| silent  | boolean   | false      | Whether the alarm displays a notification only                     |
| days    | ?number[] | [0,1,2]    | Days the mode is enabled on repeat. 0 = Sun. Not reqd if date set. |
| date    | ?string   | YYYY-MM-DD | Date of mode. Not reqd if days set.                                |
| enabled | boolean   | false      | Whether alarm is currently active                                  |

```json
{
  // Adv2
  "wearDetect": false,
  "pollFrequency": 5,
  "unknownCallsAndSMS": false,
  "presetText": ["yes", "no", "on my way"],
  "emojis": ["flags"],
  "schoolMode": [
    {
      "name": "test",
      "start": "hh:mm",
      "end": "hh:mm",
      "days": [0, 1, 2, 3, 4, 5],
      "date": "YYYY-MM-DD",
      "features": ["calls-in", "calls-out"],
      "enabled": true,
    }
  ],
  "alarms": [
    {
      "name": "test-sample",
      "time": "hh:mm",
      "silent": false,
      "days": [0, 1, 2, 3, 4, 5],
      "date": "YYYY-MM-DD",
      "enabled": true,
    }
  ],
  // Adv specific

  "watchAlarms": true,
  "videoCall": true,
  "mms": true,
  "freeText": true,
  "feelings": true,
  "funnySounds": true,
  "faceTimeFormat": "analog",
  "faceWallpaper": "ms-device/wallpaper/user/**ULID**/device/**DID**/wallpaper.png"
}
```

### Config Settings Schema for Life

Config Details schema for Loop

| field              | type      | format       | Description                                                            |
| ------------------ | --------- | ------------ | ---------------------------------------------------------------------- |
| modelId            | string    | DeviceModel  | The device model of the config, allows for typescript schema detection |
| unknownCallsAndSMS | boolean   | false        | Whether the watch can receive calls or texts from untrusted numbers    |
| pollFrequency      | number    | 4            | Time in minutes between watch sending location and battery updates     |
| fallSensitivity    | number    | 4            | Fall sensitivity                                                       |
| fallDetection      | boolean   | true         | Whether the fall detection is on                                       |
| freeDial           | boolean   | true         | Whether the wearer can access dial pad                                 |
| sosSiren           | boolean   | true         | Whether the watch plays a siren on SOS/Fall                            |
| reminders          | List[Map] | [{reminder}] | custom reminders to play on the watch                                  |

```json
{
  // Life
  "pollFrequency": 5,
  "unknownCallsAndSMS": false,
  // Life specific
  "fallSensitivity": 4,
  "fallDetection": true,
  "freeDial": true,
  "sosSiren": true,

  "reminders": [
    {
      "name": "test-sample",
      "time": "hh:mm",
      "days": [0, 1, 2, 3, 4, 5],
      "date": "YYYY-MM-DD"
    }
  ]
}
```
