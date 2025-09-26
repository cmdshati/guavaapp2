import 'package:flutter/material.dart';
import 'package:guava_app/routes/app_routes.dart';
import 'package:guava_app/screens/disease_screen.dart';
import 'package:guava_app/screens/home_screen.dart';
import 'lifecyclescreen.dart';

class GuavaLifeCycleApp extends StatelessWidget {
  const GuavaLifeCycleApp({super.key});

  @override
  Widget build(BuildContext context) {
       return MaterialApp(
         title: "Guava Life Cycle Tracker",
         theme: ThemeData(primarySwatch: Colors.green),
         debugShowCheckedModeBanner: false,
         initialRoute: AppRoutes.home,
         routes: {
           AppRoutes.home: (_) => const HomeScreen(),
           AppRoutes.lifecycle: (_) => LifecycleScreen(),
          // AppRoutes.disease: (_) => const DiseaseScreen(),
         },
       );
  }
}


