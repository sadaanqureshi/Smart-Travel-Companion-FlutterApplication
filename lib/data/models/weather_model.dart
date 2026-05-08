class WeatherModel {
  final double temp;
  final String condition;
  final String icon;
  final String cityName;

  WeatherModel({
    required this.temp,
    required this.condition,
    required this.icon,
    required this.cityName,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      temp: json['main']['temp'].toDouble(),
      condition: json['weather'][0]['main'],
      icon: json['weather'][0]['icon'],
      cityName: json['name'],
    );
  }
}