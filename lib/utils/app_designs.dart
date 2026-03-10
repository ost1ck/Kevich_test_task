import "package:flutter/material.dart";

class AppDesigns {
  static BoxDecoration getDynamicBackground(int? timezoneOffset) {
    int hour;
    if (timezoneOffset != null) {
      final cityTime = DateTime.now().toUtc().add(Duration(seconds: timezoneOffset));
      hour = cityTime.hour;
    } else {
      hour = DateTime.now().hour;
    }

    final List<Color> gradientColors = switch (hour) {
      >= 5 && < 23 => [const Color(0xFF0266FA), const Color(0xFF00DBFA)],
      (>= 5 && < 8 ) || (>= 17 && < 23) => [const Color(0xFF443880), const Color(0xFFBC7388)],
    _ => [const Color(0xFF05061A), const Color(0xFF203A43)],
    };

    return BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: gradientColors
            // [Color(0xFF05061A), Color(0xFF384563)]
        )
    );
  }
}