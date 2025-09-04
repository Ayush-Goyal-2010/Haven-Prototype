import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ayush_s_application2/theme/theme_helper.dart';
import 'package:ayush_s_application2/routes/app_routes.dart';

var globalMessengerKey = GlobalKey<ScaffoldMessengerState>();
Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
      apiKey: "AIzaSyDLrfAGLgWeTpKPDF2HE7DPcrkAT2ayGPI",
      appId: "1:854259513422:web:9a3d38f04501b643f0ab1f",
      messagingSenderId: "854259513422",
      projectId: "fir-authentication-8abb6",
    ));
  }
  await Firebase.initializeApp();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: theme,
      title: 'ayush_s_application2',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.welcomePageScreen,
      routes: AppRoutes.routes,
    );
  }
}
