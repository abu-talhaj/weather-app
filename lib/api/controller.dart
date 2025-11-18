import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'weather_model.dart';
import 'service.dart';

class Controller extends GetxController {
  var weather = Rxn<WeatherModel>();
  late Service service;

  @override
  void onInit() {
    service = Service();
    fetchWeather();
    super.onInit();
  }

  Future<void> fetchWeather() async {
    try {
      http.Response response = await service.getData();

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        weather.value = WeatherModel.fromJson(jsonData);
      } else {
        print(response.statusCode);
      }
    } catch (e) {
      print(e);
    }
  }
}
