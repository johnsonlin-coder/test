## Device Model Types
There are multiple different device models that we will store information for, some of them are spacetalk manufactured devices and some are third party devices that our users will log into and we will still receive data from.

There are multiple entities that should only reference Spacetalk Watch model types:
- Firmware
- Control
- Control Profile
- Config Profile
  
``` typescript
enum DeviceModel {
    ///Spacetalk Watches (imei)
    LOOP = 'SK2-4G-1',
    ADVENTURER = 'ST2-4G-1',
    ADVENTURER_US = 'ST2-4G-2',
    ADVENTURER_2 = 'ST3-4G-1',
    LIFE = 'IF_W540M',
    KIDS_TELSTRA = 'IF_W515C',
    KIDS_VODAFONE = 'IF_W525C',

    //Smartphone operating systems (android or ios)
    ANDROID = 'android',
    IOS = 'ios',

    //Smartwatches (applewatch or wearos)
    APPLE_WATCH = 'applewatch',
    WEAROS_WATCH = 'wearos',

    UNKNOWN = 'unknown',
}
```

## Device ID Types
The Device ID is used as the unique identifier for a device in multiple different tables. It is built up of two separate parts; the device id type (which distinguishes between different families of devices) and the unique identifier.

All Spacetalk watches are stored under device id type imei
```typescript
enum DeviceIdType {
    IMEI = 'imei',
    IOS_App = 'ios',
    Android_app = 'android',
    Apple_Watch = 'applewatch',
    WearOS_Watch = 'wearos',
}
```