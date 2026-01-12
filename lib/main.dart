import 'package:flutter/material.dart';
import 'package:matchup/ProviderClass.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import 'Screens/SplashScreen.dart';

void main() {
  runApp(MultiProvider(providers: [

    ChangeNotifierProvider(create: (context) => ProviderClass()),

  ],child:  MyApp()));
}
final GlobalKey<NavigatorState> navigatorkey=GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {


     return MaterialApp(
      title: 'MatchUp',
      debugShowCheckedModeBanner: false
       ,
      navigatorKey: navigatorkey,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.pink,
      ),
      home: SplashScreen(),
    );
    },);
  }
}


