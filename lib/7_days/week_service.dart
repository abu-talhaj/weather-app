import 'package:http/http.dart' as http;

class DayService {
  Future<http.Response> getData() async {
    String url =
        " http://api.weatherapi.com/v1/forecast.json?key=72e7e4f689134be0b3640336252309&q=dhaka&days=7";

    http.Response response = await http.get(Uri.parse(url));
    return response;
  }
}
