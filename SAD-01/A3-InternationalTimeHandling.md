## Appendix 3: Guidance for handling date and times across multiple time zones

As our application and services will be used across multiple geographies and time zones, we need a consistent mechanism for handling time of study and documenting what date an assessment occurred on.

Sometimes we will need to group data by date. This document serves to provide context on how to do that in a multi-time zone problem space.

For this example, we will use **Doctor SF** (based in San Francisco) and **Doctor NY** (New York) both part of a cross regional health institution.

For this guidance, we will use a study conducted by Doctor NY at **02:34 (am) on Tuesday 23 August 2022 in New York (Eastern Daylight Time)**

### How we record and store time

Our services record and store times using the [ISO 8601-1:2019](https://en.wikipedia.org/wiki/ISO_8601) format. For assessments the study time is stored in the study\_details.study\_time parameter.

The example study time would be stored as UTC time:

2022-08-23T06:34:41.095Z

Times could also be provided using offsets for Eastern Daylight Time

2022-08-23T02:34:41.095-0400

However, these offsets must be converted to UTC without offset prior to storage.

### Rendering of date and time.

The web service will always return times in the full [ISO 8601-1:2019](https://en.wikipedia.org/wiki/ISO_8601) format, specifically as UTC time.

Mechanisms must exist in the UI to render time stamps as per the user’s current locale or specifically set user preferences.

Dates in the UI should be presented in the ISO format YYYY-MM-DD or in documented scenarios relatively up until 7 days ago (mathematically floored to the nearest day) e.g.:

* Today
* Yesterday
* 1 day ago
* 6 days ago

Times in the UI should be presented in 24 hour format, specifically HH:MM:SS generally milliseconds should not be shown. In certain documented scenarios relative time may also be allowed for display up to 24 hours (mathematically floored to the nearest hour after 1 hour) e.g:

* 30 mins ago
* 1 hour ago
* 23 hours ago

In all cases where relative date or times are used, hovering over them should reveal the full Date and Time.

When presented together Date and Time should be in the 24 hour format **YYYY-MM-DD HH:MM:SS**

Different sections of the UI may choose to present date and time using different formats (e.g. with the day listed) to suit the use case, however the time displayed will always be in context of the chosen time zone. Deviations from the above format must be documented and approved by the CTO.

Given these rendering approaches in the UI:

* Expectation is that Doctor NY would see the example study time as: **2022-08-23 02:34:41**
* Expectation is that Doctor SF would see the example study time as: **2022-08-22 23:34:41**

If Doctor SF had set preferences in the application to specifically use Eastern Daylight Time (perhaps she was travelling for work to NY) then she would see the example study time as: **2022-08-23 02:34:41**

### Sub-totalling data

In the above example the study could be deemed to have occurred on the 23rd August or 22nd August depending on where the doctor or user is looking at the data.

We must ensure that our system provided a consistent approach to handling date and time when querying for date ranges.

In all calls that return data for date-time range (E.g. audit trail data) the following must occur:

* Start and End Data range must be provided (otherwise service defaults in UTC will be used)
* When provided the start and end date should be provided with the required offset for that timezone.
* This offset would then be converted to UTC before performing data queries.

In this example the following occurs for Doctor SF:

* Requests a list of assessments for the 7 day range:
  + 2022-08-22T23:55:00.0-0700
  + Through
  + 2022-08-15T23:55:00.0-0700
* The service tracks the offset as -07:00
* The service converts these times to UTC so
  + 2022-08-23T06:55:00.0
  + Through
  + 2022-08-16T06:55:00.0
* Data lookups are conducted on this basis.

If any form of grouping of data by date is required, then the service must use the offset captured (in this case -07:00) to convert time stamps and perform grouping.

### Export of Data

When exporting data via web service get or list requests, or via CSV, UTC time without offset should be used.

When exporting data as PDF, the same rules for UI display apply, such that times should be in the users chosen locale. Thus, a parameter to set the time offset when generating pdfs will be required, and if not provided it should return UTC time without offset.

### Caching of data

Special consideration should be given when caching data as to whether it needs to be cached with or without an offset.

### Daylight Savings

By standardising our storage and retrieval using UTC this counters any issues with the display of times when daylight savings might apply as:

* The UI will render UTC times in the correct format for that locale

Any active offsets caused by daylight savings will be passed to date range bounded requests from the UI or third-party systems.
 