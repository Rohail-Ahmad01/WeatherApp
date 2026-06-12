import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/weather_viewmodel.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather App')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Bar
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Enter city name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    if (_controller.text.isNotEmpty) {
                      context.read<WeatherViewModel>().fetchWeather(_controller.text);
                    }
                  },
                  child: const Text('Get Weather'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Weather Display Area
            Expanded(
              child: Consumer<WeatherViewModel>(
                builder: (context, viewModel, child) {
                  if(viewModel.isLoading) {
                    return Center(child: CircularProgressIndicator(),);
                  }
                  if(viewModel.errorMessage.isNotEmpty) {
                    return Center(child: Text('Error : ${viewModel.errorMessage}'),);
                  }
                  if (viewModel.weather != null) {
                    final weather = viewModel.weather!;
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(weather.cityName, style: const TextStyle(fontSize: 32)),
                        const SizedBox(height: 8),
                        Text('${weather.temperature.toStringAsFixed(1)}°C', style: const TextStyle(fontSize: 48)),
                        const SizedBox(height: 8),
                        Text(weather.condition, style: const TextStyle(fontSize: 20)),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              children: [
                                const Icon(Icons.water_drop),
                                Text('Humidity: ${weather.humidity}%'),
                              ],
                            ),
                            const SizedBox(width: 32),
                            Column(
                              children: [
                                const Icon(Icons.air),
                                Text('Wind: ${weather.windSpeed} km/h'),
                              ],
                            ),
                          ],
                        ),
                      ],
                    );
                  }
                  return const Center(child: Text('Enter a city name to get started!'));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}