import 'package:demo_app/screens/navigation.dart';
import 'package:demo_app/screens/register.dart';
import 'package:demo_app/screens/splash.dart';

import 'package:flutter/material.dart';

import 'package:demo_app/provider/theme_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final sharedPrefs = await SharedPreferences.getInstance();
  final savedTheme = sharedPrefs.getBool("dark") ?? false;
  runApp(ProviderScope(
    overrides: [
      ThemeProvider.overrideWith((ref)=>savedTheme),
    ],
      child: demo()));
}

class demo extends ConsumerStatefulWidget {
  const demo({super.key});

  @override
  ConsumerState<demo> createState() => _demoState();
}

class _demoState extends ConsumerState<demo> {
  bool checklogin = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final istheme = ref.watch(ThemeProvider);
    return MaterialApp(
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: istheme ? ThemeMode.dark : ThemeMode.light,

      debugShowCheckedModeBanner: false,

      home: splashscreen(),
    );
  }
}
