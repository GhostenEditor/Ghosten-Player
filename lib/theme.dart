import 'package:flutter/material.dart';

import 'adaptive/mobile/theme.dart' as mobile;
import 'adaptive/tv/theme.dart' as tv;
import 'constants.dart';

ThemeData lightTheme() {
  return kIsTV ? tv.lightTheme : mobile.lightTheme;
}

ThemeData darkTheme() {
  return kIsTV ? tv.darkTheme : mobile.darkTheme;
}
