import 'package:flutter/material.dart';
import 'package:guava_app/stage/screen/growth_stage.dart';
import 'package:guava_app/stage/screen/nursing_stage.dart';

class WeatherStage extends StatefulWidget {
  const WeatherStage({super.key});

  @override
  State<WeatherStage> createState() => _WeatherStageState();
}

class _WeatherStageState extends State<WeatherStage>
    with SingleTickerProviderStateMixin {
  double _temperature = 30;
  double _humidity = 60;
  double _rainfall = 50; // মি.মি. বৃষ্টিপাত
  double _windSpeed = 10; // কিমি/ঘণ্টা বায়ুর গতি
  String _weatherStatus = '';
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _controller.forward();
  }

  void _checkWeather() {
    if (_temperature >= 25 &&
        _temperature <= 35 &&
        _humidity >= 50 &&
        _humidity <= 80 &&
        _rainfall <= 100 &&
        _windSpeed <= 15) {
      _weatherStatus = '✅ পেয়ারা চাষের জন্য উপযুক্ত আবহাওয়া';
    } else {
      _weatherStatus = '❌ পেয়ারা চাষের জন্য অনুপযুক্ত আবহাওয়া';
    }
    setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFB2EBF2), Color(0xFFE0F7FA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                children: [
                  // Header
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black87),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        '☀️ আবহাওয়া',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // Weather icon
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: 5,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(24),
                    child: Image.asset(
                      'assets/images/weather.jpg',
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Info card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                       color: Colors.green.withOpacity(0.05),
                      // color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 12,
                          spreadRadius: 3,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'পেয়ারা চাষের জন্য আবহাওয়া',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'উষ্ণ ও আর্দ্র আবহাওয়া পেয়ারা চাষের জন্য সেরা।\n'
                              'বেশি বৃষ্টি বা ঝড়ো বাতাস গাছের ক্ষতি করতে পারে।',
                          style: TextStyle(
                              fontSize: 16, color: Colors.black87, height: 1.5),
                          textAlign: TextAlign.justify,
                        ),
                        const SizedBox(height: 20),

                        // Temperature Slider
                        Text(
                          '🌡️ তাপমাত্রা: ${_temperature.toStringAsFixed(1)}°C',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Slider(
                          value: _temperature,
                          min: 0,
                          max: 45,
                          divisions: 45,
                          label: '${_temperature.toStringAsFixed(1)}°C',
                          activeColor: Colors.orange,
                          onChanged: (value) {
                            setState(() {
                              _temperature = value;
                            });
                          },
                        ),

                        // Humidity Slider
                        Text(
                          '💧 আর্দ্রতা: ${_humidity.toStringAsFixed(0)}%',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Slider(
                          value: _humidity,
                          min: 0,
                          max: 100,
                          divisions: 100,
                          label: '${_humidity.toStringAsFixed(0)}%',
                          activeColor: Colors.blue,
                          onChanged: (value) {
                            setState(() {
                              _humidity = value;
                            });
                          },
                        ),

                        // Rainfall Slider
                        Text(
                          '🌧️ বৃষ্টিপাত: ${_rainfall.toStringAsFixed(0)} মি.মি.',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Slider(
                          value: _rainfall,
                          min: 0,
                          max: 200,
                          divisions: 200,
                          label: '${_rainfall.toStringAsFixed(0)} মি.মি.',
                          activeColor: Colors.teal,
                          onChanged: (value) {
                            setState(() {
                              _rainfall = value;
                            });
                          },
                        ),

                        // Wind Speed Slider
                        Text(
                          '💨 বাতাসের গতি: ${_windSpeed.toStringAsFixed(0)} কিমি/ঘণ্টা',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Slider(
                          value: _windSpeed,
                          min: 0,
                          max: 50,
                          divisions: 50,
                          label: '${_windSpeed.toStringAsFixed(0)} কিমি/ঘণ্টা',
                          activeColor: Colors.purple,
                          onChanged: (value) {
                            setState(() {
                              _windSpeed = value;
                            });
                          },
                        ),

                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: _checkWeather,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              'আবহাওয়া চেক করুন',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        if (_weatherStatus.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: _weatherStatus.contains('উপযুক্ত')
                                  ? Colors.green.withOpacity(0.2)
                                  : Colors.red.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  _weatherStatus.contains('উপযুক্ত')
                                      ? Icons.check_circle
                                      : Icons.cancel,
                                  color: _weatherStatus.contains('উপযুক্ত')
                                      ? Colors.green
                                      : Colors.red,
                                  size: 28,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    _weatherStatus,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: _weatherStatus.contains('উপযুক্ত')
                                          ? Colors.green[900]
                                          : Colors.red[900],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 20),

                        // Extra Tips
                        const Text(
                          '💡 টিপস:\n'
                              '- তাপমাত্রা 25-35°C এবং আর্দ্রতা 50-80% হলে পেয়ারা ভালো হয়।\n'
                              '- বৃষ্টিপাত 100 মি.মি. এর বেশি হলে পানি নিষ্কাশনের ব্যবস্থা নিন।\n'
                              '- বাতাসের গতি 15 কিমি/ঘণ্টার বেশি হলে গাছ সুরক্ষিত করুন।',
                          style: TextStyle(
                              fontSize: 15, color: Colors.black87, height: 1.5),
                        ),

                        const SizedBox(height: 30),

                        // Next Step button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder:
                                      (context)=>const GrowthStage()));
                            },
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 18),
                              backgroundColor: Colors.green[700],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              elevation: 6,
                              shadowColor: Colors.greenAccent,
                            ),
                            child: const Text(
                              "➡️ পরবর্তী ধাপ",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),





                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}






