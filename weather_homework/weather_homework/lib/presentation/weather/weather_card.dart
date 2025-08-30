import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '/product/app_text_theme.dart';

class WeatherCard extends StatelessWidget {
  const WeatherCard(
      {super.key,
      required this.location,
      required this.day,
      required this.celciusDegree,
      required this.wind,
      required this.pressure,
      required this.humidity,
      required this.icon,
      required this.weatherCondition,
      required this.linearGradientColors});

  final String location;
  final String day;
  final String celciusDegree;
  final String wind;
  final String pressure;
  final String humidity;
  final Widget icon;
  final String weatherCondition;
  final List<Color> linearGradientColors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          borderRadius:
              const BorderRadius.vertical(bottom: Radius.circular(20)),
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: linearGradientColors)),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 0),
          child: Column(
            children: [
              Text(
                location,
                style: AppTextTheme.appBarTextStyle,
              ),
              Text(
                day,
                style: AppTextTheme.bodyTextStyle,
              ),
              icon,
              Text(
                celciusDegree,
                style: AppTextTheme.titleTextStyle,
              ),
              Text(
                '$weatherCondition',
                style: AppTextTheme.bodyTextStyle,
              ),
              const SizedBox(
                height: 24,
              ),
              Row(
                children: [
                  Expanded(child: _buildPressureWindAndHumidty()),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPressureWindAndHumidty() => Container(
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(30)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 16),
          child: Row(
            children: [
              Expanded(
                  child: Column(
                children: [
                  Text(
                    "$wind km/h",
                    style: AppTextTheme.cardTitleTextStyle,
                    textAlign: TextAlign.center,
                  ),
                  const Text('Rüzgar')
                ],
              )),
              Container(
                height: 32,
                width: 2,
                decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10)),
              ),
              Expanded(
                  child: Column(
                children: [
                  Text(
                    "$pressure mbar",
                    style: AppTextTheme.cardTitleTextStyle,
                  ),
                  const Text('Basınç')
                ],
              )),
              Container(
                height: 32,
                width: 2,
                decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10)),
              ),
              Expanded(
                  child: Column(
                children: [
                  Text(
                    "%$humidity",
                    style: AppTextTheme.cardTitleTextStyle,
                  ),
                  const Text("Nem"),
                ],
              ))
            ],
          ),
        ),
      );
}
