import 'package:flutter/material.dart';

Route<T> routing<T> (Widget screen) => MaterialPageRoute(
  builder: (context) => screen);