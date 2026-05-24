import 'package:flutter/material.dart';
import 'screens/splash.dart';
import 'screens/register.dart';
import 'screens/home.dart';
import 'screens/community.dart';
import 'screens/msg.dart';
import 'screens/help.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(AadyaApp());
}

class AadyaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aadya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.pink),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => SplashScreen(),
        '/reg': (context) => RegScreen(),
        '/home': (context) => Home(),
        '/contacts': (context) => CommunityScreen(),
        '/msg': (context) => MsgScreen(),
        '/help': (context) => HelplineScreen(),
      },
    );
  }
}
