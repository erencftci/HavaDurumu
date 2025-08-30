import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '/infrastructure/turkey_province_repo.dart';
import '/presentation/route/app_router.gr.dart';
import '/product/app_text_theme.dart';

import '../../injectable/injectable.dart';

@RoutePage()
class SearchWeatherPage extends StatefulWidget {
  const SearchWeatherPage({super.key});

  @override
  State<SearchWeatherPage> createState() => _SearchWeatherPageState();
}

class _SearchWeatherPageState extends State<SearchWeatherPage> {
  late final TextEditingController searchController;
  List<String> filteredList = [];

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
      body: FutureBuilder(
          future: getIt<TurkeyProvincesRepo>().getProvinces(),
          builder: (context, ss) {
            return SafeArea(
              top: true,
              bottom: false,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12.0, vertical: 16),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: Column(
                    children: [
                      TextFormField(
                        cursorColor: Colors.white,
                        style: AppTextTheme.bodyTextStyle,
                        onChanged: (value) {
                          if (ss.data == null || value.isEmpty) {
                            filteredList = [];
                            return;
                          }
                          setState(() {
                            filteredList = ss.data!
                                .where((province) => province.contains(value))
                                .toList();
                          });
                        },
                        decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 12),
                            hintStyle: AppTextTheme.bodyTextStyle
                                .copyWith(color: Colors.grey),
                            hintText: filteredList.isEmpty
                                ? "Aramak istediğiniz il"
                                : null,
                            suffixIcon: const Icon(
                              Icons.search,
                              color: Colors.white,
                            ),
                            prefixIcon: InkWell(
                                onTap: () {
                                  context.router.pop();
                                },
                                child: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                ))),
                      ),
                      const SizedBox(height: 20),
                      if (filteredList.isNotEmpty)
                        Expanded(
                          child: ListView.builder(
                              itemCount: filteredList.length,
                              itemBuilder: (ctx, index) => InkWell(
                                    onTap: () {
                                      context.router.push(WeatherDetailRoute(
                                          location: filteredList[index]));
                                    },
                                    child: Text(
                                      filteredList[index],
                                      style: AppTextTheme.bodyTextStyle,
                                    ),
                                  )),
                        )
                    ],
                  ),
                ),
              ),
            );
          }),
    );
  }
}
