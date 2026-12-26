# Weather App

A Flutter application that looks up current weather for a city using the OpenWeather current-weather endpoint.

## Author

**Abdullahi Ahmad Bose**

## Screenshots

The screenshots below show the app's weather-search and current-conditions interface.

<p align="center">
  <img src="screenshots/01-weather-results.png" alt="Weather app current weather screen" width="30%" />
  <img src="screenshots/02-weather-results.png" alt="Weather app weather results screen" width="30%" />
  <img src="screenshots/03-weather-results.png" alt="Weather app weather details screen" width="30%" />
</p>

## Features

- Search for a city by name.
- Request current conditions from OpenWeather using metric units.
- Display the city name, temperature, and weather description.
- Show feels-like temperature, humidity, and wind speed.
- Present loading and error states while a request is in progress.

## Tech stack

- Flutter and Dart
- OpenWeather current weather API
- `http` for HTTP requests
- `flutter_dotenv` for loading the API key from a local environment file

## Configure the API key

The app loads a file named `.env` during startup and reads `WEATHER_API_KEY`.

1. Create a `.env` file in the project root.
2. Add your own OpenWeather API key:

   ```dotenv
   WEATHER_API_KEY=your_openweather_api_key
   ```

3. Keep the real key private. The repository's `.gitignore` excludes `.env`; do not commit the file or paste a real key into source code, screenshots, or issue reports.
4. The app declares `.env` as a Flutter asset. A key bundled in a client application can be extracted, so treat it as exposed and restrict it in the provider dashboard. For production use, consider proxying requests through a backend rather than relying on a client-side secret.

Get an API key from [OpenWeather](https://openweathermap.org/api).

## Run locally

1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install).
2. Clone the repository.
3. Create the root `.env` file as described above.
4. Fetch packages and run:

   ```bash
   flutter pub get
   flutter run
   ```

## Main source files

- `lib/main.dart` — app screen, city input, request state, and weather presentation.
- `lib/services/weather_service.dart` — constructs the OpenWeather request and handles the response.
- `lib/models/weather_model.dart` — maps the returned JSON fields into a typed weather model.

## Notes

The app requests current conditions for a city; it does not implement a multi-day forecast. A valid API key and network connection are required.
