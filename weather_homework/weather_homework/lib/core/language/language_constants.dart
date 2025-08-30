import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String LAGUAGE_CODE = 'languageCode';

//languages code
const String ENGLISH = 'en';
const String TURKISH = 'tr';
const String RUSSIAN = 'ru';
const String SPANISH = "es";
const String GERMAN = "de";

Future<Locale> setMyLocale(String languageCode) async {
  SharedPreferences _prefs = await SharedPreferences.getInstance();
  debugPrint(languageCode);
  await _prefs.setString(LAGUAGE_CODE, languageCode);
  return _locale(languageCode);
}

Future<Locale> getLocale() async {
  SharedPreferences _prefs = await SharedPreferences.getInstance();
  String languageCode = _prefs.getString(LAGUAGE_CODE) ?? TURKISH;
  debugPrint(languageCode);
  return _locale(languageCode);
}

Locale _locale(String languageCode) {
  switch (languageCode) {
    case ENGLISH:
      return const Locale(ENGLISH, 'US');
    case TURKISH:
      return const Locale(TURKISH, "TR");
    case RUSSIAN:
      return const Locale(RUSSIAN, "RU");
    case SPANISH:
      return const Locale(SPANISH, "ES");
    case GERMAN:
      return const Locale(SPANISH, "DE");
    default:
      return const Locale(ENGLISH, '');
  }
}
