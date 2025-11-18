class Day {
  Location location;
  Current current;
  Forecast forecast;

  Day({required this.location, required this.current, required this.forecast});

  factory Day.fromJson(Map<String, dynamic> json) {
    return Day(
      location: Location.fromJson(json['location']),
      current: Current.fromJson(json['current']),
      forecast: Forecast.fromJson(json['forecast']),
    );
  }
}

class Location {
  String name;
  String region;
  String country;
  double lat;
  double lon;
  String tzId;
  int localtimeEpoch;
  String localtime;

  Location({
    required this.name,
    required this.region,
    required this.country,
    required this.lat,
    required this.lon,
    required this.tzId,
    required this.localtimeEpoch,
    required this.localtime,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      name: json['name'],
      region: json['region'],
      country: json['country'],
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      tzId: json['tz_id'],
      localtimeEpoch: json['localtime_epoch'],
      localtime: json['localtime'],
    );
  }
}

class Current {
  double tempC;
  double tempF;
  int isDay;
  Condition condition;

  Current({
    required this.tempC,
    required this.tempF,
    required this.isDay,
    required this.condition,
  });

  factory Current.fromJson(Map<String, dynamic> json) {
    return Current(
      tempC: (json['temp_c'] as num).toDouble(),
      tempF: (json['temp_f'] as num).toDouble(),
      isDay: json['is_day'],
      condition: Condition.fromJson(json['condition']),
    );
  }
}

class Condition {
  String text;
  String icon;

  Condition({required this.text, required this.icon});

  factory Condition.fromJson(Map<String, dynamic> json) {
    return Condition(text: json['text'], icon: json['icon']);
  }
}

class Forecast {
  List<ForecastDay> forecastday;

  Forecast({required this.forecastday});

  factory Forecast.fromJson(Map<String, dynamic> json) {
    var list = json['forecastday'] as List;
    List<ForecastDay> forecastList = list
        .map((i) => ForecastDay.fromJson(i))
        .toList();
    return Forecast(forecastday: forecastList);
  }
}

class ForecastDay {
  String date;
  DayInfo day;

  ForecastDay({required this.date, required this.day});

  factory ForecastDay.fromJson(Map<String, dynamic> json) {
    return ForecastDay(date: json['date'], day: DayInfo.fromJson(json['day']));
  }
}

class DayInfo {
  double maxtempC;
  double mintempC;
  double avgtempC;
  Condition condition;

  DayInfo({
    required this.maxtempC,
    required this.mintempC,
    required this.avgtempC,
    required this.condition,
  });

  factory DayInfo.fromJson(Map<String, dynamic> json) {
    return DayInfo(
      maxtempC: (json['maxtemp_c'] as num).toDouble(),
      mintempC: (json['mintemp_c'] as num).toDouble(),
      avgtempC: (json['avgtemp_c'] as num).toDouble(),
      condition: Condition.fromJson(json['condition']),
    );
  }
}
