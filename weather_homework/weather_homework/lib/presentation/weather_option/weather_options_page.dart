import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/presentation/route/app_router.gr.dart';
import '/product/app_text_theme.dart';

@RoutePage()
class WeatherOptionsPage extends StatefulWidget {
  const WeatherOptionsPage({super.key});

  @override
  State<WeatherOptionsPage> createState() => _WeatherOptionsPageState();
}

class _WeatherOptionsPageState extends State<WeatherOptionsPage> {
  late final TextEditingController searchController;

  @override
  void initState() {
    searchController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      top: true,
      bottom: false,
      child: FutureBuilder(
          future: SharedPreferences.getInstance(),
          builder: (context, ss) {
            if (ss.data == null) {
              return SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: const Center(child: CircularProgressIndicator()));
            }
            return Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12.0, vertical: 16),
              child: SizedBox(
                height: MediaQuery.of(context).size.height,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hava Durumu',
                      style: AppTextTheme.titleTextStyle.copyWith(fontSize: 24),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Row(
                      children: [
                        InkWell(
                          onTap: () {
                            context.router.pop();
                          },
                          child: const Icon(
                            Icons.arrow_back_ios,
                            color: Colors.white,
                          ),
                        ),
                        Expanded(
                          child: TextFormField(
                            readOnly: true,
                            cursorColor: Colors.white,
                            onTap: () {
                              context.router.push(const SearchWeatherRoute());
                            },
                            style: AppTextTheme.bodyTextStyle,
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 12),
                              hintStyle: AppTextTheme.bodyTextStyle
                                  .copyWith(color: Colors.grey),
                              hintText: 'Aramak istediğiniz il',
                              prefixIcon: const Icon(
                                Icons.search,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Kayıtlı İller',
                      style: AppTextTheme.appBarTitle,
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                        child: _buildWeatherCards(
                            locations: ss.data!.getStringList('saveLocations')))
                  ],
                ),
              ),
            );
          }),
    ));
  }

  Widget _buildWeatherCards({List<String>? locations}) {
    if (locations == null) {
      return SizedBox(
        height: MediaQuery.of(context).size.height,
        child: Center(
          child: Text(
            'Kayıtlı İl Bulunmamaktadır!',
            style: AppTextTheme.titleTextStyle.copyWith(fontSize: 24),
          ),
        ),
      );
    }
    return ListView.builder(
        itemCount: locations.length,
        itemBuilder: (ctx, index) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: InkWell(
                  onTap: () {
                    context.router
                        .push(WeatherDetailRoute(location: locations[index]));
                  },
                  child: _buildWeatherCard(locations[index])),
            ));
  }

  Widget _buildWeatherCard(String location) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          color: const Color.fromRGBO(34, 34, 34, 1),
          borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
        child: Text(
          location,
          style: AppTextTheme.titleTextStyle.copyWith(fontSize: 18),
        ),
      ),
    );
  }
}
