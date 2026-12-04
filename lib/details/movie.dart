import 'package:flutter/material.dart';

import '../adaptive/mobile/details/movie.dart' as mobile;
import '../adaptive/tv/details/movie.dart' as tv;
import '../constants.dart';

class MoviePage extends StatelessWidget {
  const MoviePage({super.key});

  @override
  Widget build(BuildContext context) {
    return kIsTV ? const tv.MoviePage() : const mobile.MoviePage();
  }
}
