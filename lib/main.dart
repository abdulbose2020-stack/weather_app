import 'package:flutter/material.dart';
import 'package:weather_app/models/weather_model.dart';
import 'services/weather_service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const WeatherHomePage(),
    );
  }
}

class WeatherHomePage extends StatefulWidget {
  const WeatherHomePage({super.key});

  @override
  State<WeatherHomePage> createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  final WeatherService weatherService = WeatherService();
  final TextEditingController cityController = TextEditingController();
  WeatherModel? weather;
  bool isLoading = false;
  String? errorMessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
         padding: const EdgeInsets.all(20),
         child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.wb_sunny,
              size: 100,
              color: Colors.orange,
            ),

            const SizedBox(height: 20),

            const Text(
              "Check the Weather",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            TextField(
              controller: cityController,
              decoration: InputDecoration(
                hintText: "Enter city name",
                prefixIcon: const Icon(Icons.location_city),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    print(cityController.text);
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                setState(() {
                  isLoading = true;
                  errorMessage = null;
                });

                try {
                final result = await weatherService.getWeather(
                  cityController.text,
                  );

                  setState(() {
                    weather = result;
                    isLoading = false;
                  });
              } catch (e) {
                setState(() {
                  isLoading = false;
                  errorMessage = 'Could not find weather for this city.';
                });
               }
              },

              child: const Text("Search Weather"),
            ),

            if (isLoading) ...[
              const SizedBox(height: 30),
              const CircularProgressIndicator(),
            ],

            if (errorMessage != null) ...[
              const SizedBox(height: 20),

              Text(
                errorMessage!,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                ),
              ),
            ],


            if (weather != null) ...[
              Text(
                weather!.cityName,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Icon(
                weather!.description.toLowerCase().contains('thunderstorm')
                ? Icons.thunderstorm
                : weather!.description.toLowerCase().contains('rain')
                ? Icons.umbrella
                 : weather!.description.toLowerCase().contains('cloud')
                  ? Icons.cloud
                : Icons.wb_sunny,
                size: 80,
                color: Colors.orange,
              ),

              Text(
                '${weather!.temperature.toStringAsFixed(1)}°C',
                style: const TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                weather!.description,
                style: const TextStyle(
                  fontSize: 20,
                ),
              ),

              const SizedBox(height: 20),
              Card(
           elevation: 4,
             child: Padding(
              padding: const EdgeInsets.all(20),
               child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                 children: [
                  Column(
                    children: [
                     const Icon(
                     Icons.water_drop,
                       size: 30,
                       color: Color.fromARGB(255, 33, 124, 243),
                      ),

                   const SizedBox(height: 8),
                   Text(
                    '${weather!.humidity}%',
                     style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                       ),
                      ),

                  const Text('Humidity'),
                   ],
                 ),

             Column(
              children: [
               const Icon(
                Icons.thermostat,
                size: 30,
                color: Colors.orange,
               ),
                const SizedBox(height: 8),
                  Text(
                   '${weather!.feelsLike.toStringAsFixed(1)}°C',
                   style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    ),
                   ),

                const Text('Feels Like'),
                ],
               ),

            Column(
             children: [
                 const Icon(
                  Icons.air,
                  size: 30,
                  color: Colors.green,
                 ),
                 const SizedBox(height: 8),
                  Text(
                    '${weather!.windSpeed} m/s',
                     style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      ),
                     ),

                  const Text('Wind'),
                   ],
                  ),
                 ],
                ),
               ),
              ),
            ],
           ],
          ),
         ),
       )
      );
     }
    }