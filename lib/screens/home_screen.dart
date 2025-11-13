import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather/models/forecast_model.dart';
import 'package:weather/models/weather_model.dart';
import 'package:weather/services/weather_service.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherService _weatherService = WeatherService();
  WeatherModel? currentWeather;
  List<DailyForecast> dailyForecasts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchWeatherData();
  }

  Future<void> fetchWeatherData() async {
    try {
      final current = await _weatherService.fetchCurrentWeather("Denpasar");
      final forecast = await _weatherService.fetchFiveDayForecast("Denpasar");
      setState(() {
        currentWeather = current;
        dailyForecasts = forecast;
        isLoading = false;
      });
    } catch (e) {
      print("Error: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  String getWeatherAsset(String condition) {
    condition = condition.toLowerCase();
    if (condition.contains("rain")) return "assets/rainy.json";
    if (condition.contains("cloud")) return "assets/cloud.json";
    if (condition.contains("storm")) return "assets/storm.json";
    return "assets/sunny.json";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4C4DFB),
      body: SafeArea(
        child: isLoading
            ? const Center(
                child: CircularProgressIndicator(color: Colors.white),
              )
            : currentWeather == null
            ? const Center(
                child: Text(
                  "Gagal memuat data cuaca 😢",
                  style: TextStyle(color: Colors.white),
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),

                  // Kota dan tanggal
                  Text(
                    currentWeather!.cityName,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    DateFormat(
                      'EEEE, d MMMM y',
                      'id_ID',
                    ).format(DateTime.now()),
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Icon cuaca utama
                  Lottie.asset(
                    getWeatherAsset(currentWeather!.mainCondition),
                    height: 100,
                  ),

                  const SizedBox(height: 10),

                  // Suhu
                  Text(
                    "${currentWeather!.temperature.round()}°",
                    style: const TextStyle(
                      fontSize: 72,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),

                  Text(
                    currentWeather!.description,
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  const SizedBox(height: 8),

                  Text(
                    "Max: ${currentWeather!.tempMax.round()}°   Min: ${currentWeather!.tempMin.round()}°",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Judul Forecast
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        "5-Day Forecast",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  // 5-Day Forecast scroll horizontal + center layout
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: dailyForecasts.map((day) {
                            final item = day.hourlyForecasts.isNotEmpty
                                ? day.hourlyForecasts.first
                                : null;

                            return Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 20,
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: 18,
                                horizontal: 20,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    DateFormat('E', 'id_ID').format(day.date),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Lottie.asset(
                                    getWeatherAsset(item?.mainCondition ?? ""),
                                    height: 40,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    "${item?.temperature.round() ?? '--'}°",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
