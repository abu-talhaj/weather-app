import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:talhaj/7_days/week_controller.dart';
import 'package:talhaj/api/controller.dart';

class WeatherScreen2 extends StatelessWidget {
  WeatherScreen2({super.key});

  final Controller controller = Get.put(Controller());
  final WeekController weekController = Get.put(WeekController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0B1220),
      appBar: AppBar(
        backgroundColor: Color(0xFF0B1220),
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
        actions: [
          Icon(Icons.settings, color: Colors.white),
          SizedBox(width: 12.0),
        ],
      ),
      body: Obx(() {
        final weather = controller.weather.value;

        if (weather == null) {
          return Center(child: CircularProgressIndicator(color: Colors.brown));
        }
        return Padding(
          padding: EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(weather.current.condition.icon, height: 150),
                    Column(
                      children: [
                        Text(
                          "Tomorrow",
                          style: TextStyle(
                            fontSize: 22.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          weather.current.condition.text,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.6),
                          ),
                        ),
                        Text(
                          "${weather.current.tempC.round()}°",
                          style: const TextStyle(
                            fontSize: 60,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  tile("Temp", "${weather.current.feelslikeC.round()}°"),
                  tile("Wind", "${weather.current.windKph}km/h"),
                  tile("Humidity", "${weather.current.humidity}"),
                ],
              ),
              SizedBox(height: 30),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "In 7 days",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18.0,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

Widget tile(String title, String value) {
  return Column(
    children: [
      Text(title, style: TextStyle(color: Colors.white54, fontSize: 14)),
      SizedBox(height: 5),
      Text(
        value,
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  );
}
