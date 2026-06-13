![Banner Image](/media/banner.png)

# Description

Kaha Hai is a train / flight / bus tracking application developed using Flutter. It uses the Google Maps SDK and the RailRadar API.

Only the train tracking feature is currently implemented.

# Installation

## API Keys

Get a Google Maps API key from the Google Cloud Platform:
- https://console.cloud.google.com/
- https://console.cloud.google.com/apis/credentials

Get a free RailRadar API key from:
- https://railradar.in/

RailRadar API documentation:
- https://oracle.railradar.in/docs

Put your API key local.properties in the android folder of the app:
```
MAPS_API_KEY=YOUR_API_KEY
```



Have flutter installed, then run the following command:

```
flutter pub get
flutter build apk --release
```