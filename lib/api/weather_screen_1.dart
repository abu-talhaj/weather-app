import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:talhaj/api/controller.dart';
import 'package:talhaj/api/weather_model.dart';

import '../7_days/weather_screen_2.dart';

class WeatherScreen1 extends StatefulWidget {
  const WeatherScreen1({super.key});

  @override
  State<WeatherScreen1> createState() => _WeatherScreen1State();
}

class _WeatherScreen1State extends State<WeatherScreen1> {
  final Controller controller = Get.put(Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      // Color(0xff3B267BB2),
      body: Obx(() {
        final weather = controller.weather.value;
        if (weather == null) {
          return Center(child: CircularProgressIndicator(color: Colors.brown));
        }
        return Padding(
          padding: EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Center(
                  child: Text(
                    "${weather.location.name},${weather.location.country}",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                SizedBox(height: 30.0),
                Text(
                  ' today',
                  style: TextStyle(
                    fontSize: 14.0,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
                Image.network(height: 180, weather.current.condition.icon),
                Text(
                  " ${weather.current.tempC.round().toString()}°",
                  style: TextStyle(
                    fontSize: 50.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  weather.current.condition.text,
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(height: 12.0),
                Text(
                  weather.location.localtime,
                  style: TextStyle(color: Colors.brown),
                ),
                SizedBox(height: 30.0),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    sen("Temp", "${weather.current.feelslikeC.round()}°C"),
                    SizedBox(width: 100.0),
                    sen("Wind", "${weather.current.windKph} km/h"),
                    SizedBox(width: 100.0),
                    sen("Humidity", "${weather.current.humidity}%"),
                  ],
                ),
                SizedBox(height: 100),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Today",
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                        color: Color(0xffF83758),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.to(WeatherScreen2());
                      },
                      child: Text(
                        "View Full Report",
                        style: TextStyle(
                          fontSize: 19.0,
                          fontWeight: FontWeight.bold,
                          color: Color(0xffF83758),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                SizedBox(
                  height: 110,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(5, (index) {
                      final List hours = [
                        "2:00 AM",
                        "3:00 AM",
                        "4:00 AM",
                        "5:00 AM",
                        "6:00 AM",
                      ];
                      final List temps = ["36°", "28°", "18°", "22°", "30°"];
                      final List icons = [
                        "${weather.current.condition.icon}",
                        "${weather.current.condition.icon}",
                        "${weather.current.condition.icon}",
                        "${weather.current.condition.icon}",
                        "${weather.current.condition.icon}",
                      ];

                      return Container(
                        width: 70,
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white10,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.network(icons[index], height: 35),
                            const SizedBox(height: 6),
                            Text(
                              temps[index],
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              hours[index],
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

Widget sen(String title, String value) {
  return Column(
    children: [
      Text(title, style: TextStyle(color: Colors.white70, fontSize: 14)),
      SizedBox(height: 4),
      Text(
        value,
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  );
}
