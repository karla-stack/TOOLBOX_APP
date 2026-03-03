import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  Map<String, dynamic>? _weather;
  bool _loading = false;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    setState(() {
      _loading = true;
      _error = '';
    });

    final response = await http.get(
      Uri.parse(
        'https://api.open-meteo.com/v1/forecast?latitude=18.4861&longitude=-69.9312&current=temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m&timezone=America/Santo_Domingo',
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        _weather = data['current'];
        _loading = false;
      });
    } else {
      setState(() {
        _error = 'Error al obtener el clima';
        _loading = false;
      });
    }
  }

  String _getWeatherDescription(int code) {
    if (code == 0) return 'Despejado ☀️';
    if (code <= 3) return 'Parcialmente nublado ⛅';
    if (code <= 48) return 'Nublado ☁️';
    if (code <= 67) return 'Lluvia 🌧️';
    if (code <= 77) return 'Nieve 🌨️';
    if (code <= 82) return 'Chubascos 🌦️';
    return 'Tormenta ⛈️';
  }

  String _getWeatherIcon(int code) {
    if (code == 0) return '☀️';
    if (code <= 3) return '⛅';
    if (code <= 48) return '☁️';
    if (code <= 67) return '🌧️';
    if (code <= 77) return '🌨️';
    if (code <= 82) return '🌦️';
    return '⛈️';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima en RD'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1a237e), Color(0xFF42a5f5)],
          ),
        ),
        child: Center(
          child: _loading
              ? const CircularProgressIndicator(color: Colors.white)
              : _error.isNotEmpty
                  ? Text(_error, style: const TextStyle(color: Colors.white))
                  : _weather == null
                      ? const Text('Sin datos', style: TextStyle(color: Colors.white))
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Santo Domingo, RD',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              _getWeatherIcon(
                                (_weather!['weather_code'] as num).toInt(),
                              ),
                              style: const TextStyle(fontSize: 100),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              '${_weather!['temperature_2m']}°C',
                              style: const TextStyle(
                                fontSize: 64,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              _getWeatherDescription(
                                (_weather!['weather_code'] as num).toInt(),
                              ),
                              style: const TextStyle(
                                fontSize: 22,
                                color: Colors.white70,
                              ),
                            ),
                            const SizedBox(height: 30),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _infoCard(
                                  '💧 Humedad',
                                  '${_weather!['relative_humidity_2m']}%',
                                ),
                                const SizedBox(width: 16),
                                _infoCard(
                                  '💨 Viento',
                                  '${_weather!['wind_speed_10m']} km/h',
                                ),
                              ],
                            ),
                            const SizedBox(height: 30),
                            ElevatedButton.icon(
                              onPressed: _fetchWeather,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Actualizar'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.deepPurple,
                              ),
                            ),
                          ],
                        ),
        ),
      ),
    );
  }

  Widget _infoCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 4),
          Text(value,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}