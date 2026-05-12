import 'package:bookstore_app/provaydir/savat_provydir.dart';
import 'package:bookstore_app/provaydir/till.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'iu/ruyhatdan_otish/screen_spalash.dart';
import 'iu/screens/screen_home.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Tillar()),
        ChangeNotifierProvider(create: (_) => Savat_provydir()),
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
      home: (porvydir.user_malumot != null) ? ScreenHome() : ScreenSpalash(),
      themeMode:

    );
  }
}
