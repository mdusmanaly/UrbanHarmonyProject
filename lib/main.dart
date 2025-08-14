import 'package:flutter/material.dart';
import 'package:urban_harmony/screens/about_us.dart';
import 'package:urban_harmony/screens/all_products.dart';
import 'package:urban_harmony/screens/consultationtracking_screen.dart';
import 'package:urban_harmony/screens/contact_us.dart';
import 'package:urban_harmony/screens/details_screen.dart';
import 'package:urban_harmony/screens/editproduct_screen.dart';
import 'package:urban_harmony/screens/home_screen.dart';
import 'package:urban_harmony/screens/homeownerprofile_screen.dart';
import 'package:urban_harmony/screens/login_screen.dart';
import 'package:urban_harmony/screens/signup_screen.dart';
import 'package:urban_harmony/screens/splash_screen.dart';

void main() {
  runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/home',
      routes: {
        '/splash': (context) => SplashScreen(),
        '/login': (context) => LoginScreen(),
        '/register': (context) => SignUpScreen(),
        '/home': (context) => HomePage(),
        '/details': (context) => DetailPage(),
        '/products': (context) => ProductListing(),
        '/profile': (context) => ProfileScreen(),
        '/about': (context) => AboutUs(),
        '/contact': (context) => ContactUs(),
        '/customize': (context) => CustomizeProduct(),
        '/consultationtracking': (context) => ConsultationtrackingScreen()
      }));
}
