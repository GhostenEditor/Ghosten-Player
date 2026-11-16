import 'package:flutter/material.dart';

import '../adaptive/mobile/home.dart' as mobile;
import '../adaptive/tv/home.dart' as tv;
import '../constants.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return kIsTV ? const tv.HomePage() : const mobile.HomePage();
  }
}
