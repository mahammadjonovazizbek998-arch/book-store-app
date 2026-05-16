import 'package:bookstore_app/provaydir/savat_provydir.dart';
import 'package:bookstore_app/provaydir/till.dart';
import 'package:bookstore_app/ui/ruyhatdan_otish/screen_spalash.dart';
import 'package:bookstore_app/ui/screens/screen_home.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'ThemeData/app_theme.dart';
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Tillar()),
        ChangeNotifierProvider(create: (_) => SavatProvydir()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final porvydir = Provider.of<Tillar>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: (porvydir.userMalumot != null) ? ScreenHome() : ScreenSpalash(),
theme: (porvydir.rechim)?ThemeData.light().copyWith(extensions: [lightCustom]):ThemeData.dark().copyWith(extensions: [darkCustom]),
    );
  }
}
