import 'package:bible_app/data/api_services/api_service.dart';
import 'package:bible_app/data/local/shared_preferences.dart';
import 'package:flutter/material.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SharedPreferencesService.init();
  ApiService.init();

  runApp(const MyApp());
}
