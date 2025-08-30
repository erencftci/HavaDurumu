import 'package:auto_route/auto_route.dart';
import 'package:bottom_picker/bottom_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '/application/weather_watcher/weather_watcher_bloc.dart';
import '/core/page_statu/page_statu.dart';
import '/domain/hourly_weather.dart';
import '/presentation/route/app_router.gr.dart';
import '/presentation/weather/weather_card.dart';
import '/product/app_text_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../domain/day_weather.dart';

List<Color> sunnyColors = [Colors.yellow.shade400, Colors.orange.shade700];

List<Color> cloudyColors = [
  const Color.fromARGB(255, 83, 12, 224),
  const Color.fromARGB(255, 57, 10, 122)
];

@RoutePage()
class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WeatherWatcherBloc, WeatherWatcherState>(
      listener: (context, state) {
        if (state.isUpdated) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.green[700],
              content: Text(
                'İl Listen Başarılı Bir Şekilde Güncellendi',
                style: AppTextTheme.bodyTextStyle,
              )));
        }
        if (state.isNotificationTimerChanged) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.green[700],
              content: Text(
                'Bildirim Saati Başarılı Bir Şekilde Güncellendi',
                style: AppTextTheme.bodyTextStyle,
              )));
        }
      },
      builder: (context, state) {
        if (state.pageStatu is PageLoadingFailedStatu) {
          return Scaffold(
            body: SizedBox(
              height: MediaQuery.of(context).size.height,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Bir Hata Oluştu',
                    style: AppTextTheme.titleTextStyle,
                  ),
                  ElevatedButton(
                      onPressed: () {
                        context
                            .read<WeatherWatcherBloc>()
                            .add(const FetchWeather(location: 'Istanbul'));
                      },
                      child: const Text('Tekrar dene'))
                ],
              ),
            ),
          );
        }
        return state.pageStatu is PageLoadingStatu
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : Scaffold(
                body: Stack(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          WeatherCard(
                            icon: state.weathers.icon.isNotEmpty
                                ? Image.network(
                                    'https://${state.weathers.icon.substring(2)}',
                                    width: 96,
                                    height: 96,
                                    fit: BoxFit.fill,
                                  )
                                : const Text('hello'),
                            weatherCondition: state.weathers.condition,
                            linearGradientColors: cloudyColors,
                            location:
                                '${state.weathers.region}, ${state.weathers.country}',
                            day: DateFormat.yMMMd().format(DateTime.now()),
                            celciusDegree: '${state.weathers.temp}°',
                            wind: state.weathers.wind,
                            pressure: state.weathers.pressure,
                            humidity: state.weathers.humidity,
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16.0),
                            child: _buildHours(context, state),
                          ),
                          _buildForecastDays(state.weathers.dailyWeathers)
                        ],
                      ),
                    ),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: InkWell(
                          onTap: () {
                            context.router.push(const WeatherOptionsRoute());
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.grey.withOpacity(0.5)),
                            child: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Icon(
                                Icons.menu,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Align(
                          alignment: Alignment.topRight,
                          child: InkWell(
                            onTap: () {
                              BottomPicker.time(
                                use24hFormat: true,
                                initialTime: Time.now(),
                                pickerTitle: const Text(
                                  'Bildirim Saati',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                                dismissable: true,
                                buttonContent: const Text(
                                  'Kaydet',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                                pickerTextStyle: const TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                                onSubmit: (index) {
                                  context.read<WeatherWatcherBloc>().add(
                                      SetNotificationTimer(
                                          alarmTime: DateFormat('HH:mm')
                                              .format(index as DateTime)));
                                },
                              ).show(context);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.grey.withOpacity(0.5)),
                              child: const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Icon(
                                  Icons.notifications,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              );
      },
    );
  }

  Widget _buildHours(BuildContext context, WeatherWatcherState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Bugün',
              style: AppTextTheme.titleTextStyle.copyWith(fontSize: 16),
            ),
          ],
        ),
        const SizedBox(
          height: 12,
        ),
        Container(
          constraints: const BoxConstraints(maxHeight: 120),
          child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: state.weathers.hourlyWeathers.length,
              itemBuilder: (ctx, index) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: _buildHourCard(state.weathers.hourlyWeathers[index]),
                  )),
        )
      ],
    );
  }

  Widget _buildForecastDays(List<DailyWeather> dailyWeathers) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: dailyWeathers.length,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (ctx, index) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: _buildForecastDayCard(dailyWeathers[index], index),
              )),
    );
  }

  Widget _buildForecastDayCard(DailyWeather dailyWeather, int index) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          color: const Color.fromRGBO(34, 34, 34, 1),
          borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              DateFormat.E().format(DateTime(DateTime.now().year,
                  DateTime.now().month, DateTime.now().day + index)),
              style: AppTextTheme.bodyTextStyle,
            ),
            Expanded(
                child: Image.network(
              'https://${dailyWeather.iconURL.substring(2)}',
              width: 42,
              height: 42,
            )),
            Expanded(
              flex: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    dailyWeather.minTemp,
                    style: AppTextTheme.bodyTextStyle,
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Expanded(
                      child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: LinearGradient(
                            colors: [Colors.blue, Colors.orange.shade700])),
                  )),
                  const SizedBox(
                    width: 8,
                  ),
                  Text(
                    dailyWeather.maxTemp,
                    style: AppTextTheme.bodyTextStyle,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHourCard(HourlyWeather weather) {
    final iconURL = weather.iconURL.substring(2);

    return Container(
      decoration: BoxDecoration(
          color: const Color.fromRGBO(34, 34, 34, 1),
          borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        child: Column(
          children: [
            Image.network(
              'https://' + iconURL,
              width: 48,
              height: 48,
            ),
            Text(
              '${weather.temp}°',
              style: AppTextTheme.titleTextStyle.copyWith(fontSize: 20),
            ),
            Text(
              '${weather.hour.split(' ')[1]}',
              style: AppTextTheme.bodyTextStyle,
            )
          ],
        ),
      ),
    );
  }
}
