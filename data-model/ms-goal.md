# Goal Microservice (ms-goal) Single Table Schema

Data model for goal related features such as reminders and rewards

## Contents

[[_TOC_]]

::include{file=./common.md}

## Specific Table Config for this service

### Regional Tables

| Setting                | Value                                     |
| ---------------------- | ----------------------------------------- |
| Name                   | ms-goal-{{envId}}-**goal**Table{{hash}} |
| Indexes                | gsi1                                      |
| TTL                    | expiresAt                                 |
| Deletion Protection    | Production Only                           |
| Point in time recovery | Yes                                       |
| Streams                | None                                      |
| Encrypted              | Yes - spacetalk-app                       |

### Global Table

No Global replications for this table

::include{file=./ms-goal/ms-goal-reminder.md}

::include{file=./ms-goal/ms-goal-reward.md}
