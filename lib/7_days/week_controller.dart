import 'dart:convert';
import 'package:get/get.dart';
import 'package:talhaj/7_days/week_service.dart';

import 'model_day.dart';
//
// class WeekController extends GetxController {
//   var weather = Rxn<Day>();
//   late DayService dayService;
//
//   @override
//   void onInit() {
//     dayService = DayService();
//     fetchWeekForecast();
//     super.onInit();
//   }
//
//   Future<void> fetchWeekForecast() async {
//     try {
//       final response = await dayService.getData();
//       if (response.statusCode == 200) {
//         final jsonData = jsonDecode(response.body);
//         weather.value = Day.fromJson(jsonData);
//       } else {
//         print(response.statusCode);
//       }
//     } catch (e) {
//       print(e);
//     }
//   }
// }




class WeekController extends GetxController {
  var forecastDays = <ForecastDay>[].obs;
  var isLoading = true.obs;

  late DayService dayService;

  @override
  void onInit() {
    dayService = DayService();
    fetchWeekForecast();
    super.onInit();
  }

  Future<void> fetchWeekForecast() async {
    try {
      isLoading.value = true;

      final response = await dayService.getData();

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);

        final Day weekModel = Day.fromJson(jsonData);

        forecastDays.value = weekModel.forecast.forecastday;
      } else {
        print("API ERROR: ${response.statusCode}");
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
