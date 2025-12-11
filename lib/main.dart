import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:resume_builder/screens/home_screen.dart';
import 'package:resume_builder/theme/app_theme.dart';

import 'model/config_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(ConfigModelAdapter());

  await Hive.openBox<ConfigModel>('configBox');

  runApp(const ProviderScope(child: MyApp()));
}


class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
     return MaterialApp(
       debugShowCheckedModeBanner: false,
       theme: appTheme,
       home: HomeScreen(),
     );
  }
}