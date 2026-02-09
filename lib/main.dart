import 'package:cred_carousel/DataModel/api_service/carousel_api.dart';
import 'package:cred_carousel/DataModel/repository/carousel_repository.dart';
import 'package:cred_carousel/viewmodel/provider/carousel_provider.dart';
import 'package:flutter/material.dart';
import 'package:cred_carousel/view/screens/carousel_screen.dart';
//import 'package:cred_carousel/view/screens/carouselScreen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) =>
          CarouselProvider(
              CarouselDataRepository(CarouselApiService()),
          ),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CRED PROJECT',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
        textTheme: GoogleFonts.figtreeTextTheme(),
      ),
      home: CarouselScreen(),
    );
  }
}
