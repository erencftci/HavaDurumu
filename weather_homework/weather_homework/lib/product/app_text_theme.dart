import 'package:flutter/material.dart';

class AppTextTheme {
  static const appBarTextStyle =
      TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18);

  static final bodyTextStyle = TextStyle(
      color: Colors.white.withOpacity(0.8),
      fontWeight: FontWeight.w500,
      fontSize: 16);

  static const appBarTitle =
      TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 24);
  static const titleTextStyle =
      TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 48);

  static const buttonLabel = TextStyle(
      fontSize: 18,
      color: Color.fromRGBO(248, 248, 248, 1),
      fontWeight: FontWeight.bold);

  static const cardTitleTextStyle =
      TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16);
}
