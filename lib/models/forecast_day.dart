class ForecastDay{
  final String day;
  final double temp;
  final int humidity;
  final String condition;

  ForecastDay({
    required this.day,
    required this.temp,
    required this.humidity,
    required this.condition,
});

  factory ForecastDay.fromJson(Map<String, dynamic> json) {
    DateTime date = DateTime.fromMillisecondsSinceEpoch(json['dt'] * 1000);
    List<String> days = ['Monday', 'Tuesday', 'Wednesday', 'Thuersday', 'Friday', 'Saturday', 'Sunday'];

    return ForecastDay(
        day: days[date.weekday - 1],
        temp: (json['main']['temp'] as num).toDouble(),
        humidity: json['main']['humidity'],
        condition: json ['weather'][0]['main'],
    );
  }
}