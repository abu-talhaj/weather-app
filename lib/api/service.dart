import 'package:http/http.dart' as http;

class Service {
  Future<http.Response> getData() async {
    String url =
        "http://api.weatherapi.com/v1/current.json?key=72e7e4f689134be0b3640336252309&q=dhaka";

    http.Response response = await http.get(Uri.parse(url));
    return response;
  }
}

