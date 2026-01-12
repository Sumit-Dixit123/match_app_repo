


import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:matchup/ProviderClass.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class SplashScreen extends StatefulWidget{
  @override
  State<SplashScreen> createState() => _SplashScreen();



}
class _SplashScreen extends State<SplashScreen>{
  @override
  void initState() {
   Timer(
     Duration(seconds: 2),
       (){
              context.read<ProviderClass>().signUpScreen(context);
       }
   );

  }
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     body: Center(
       child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         crossAxisAlignment: CrossAxisAlignment.center,
         children: [
           Text("MatchUp",style: TextStyle(fontSize: 20.sp),),
         ],
       ),
     ),
     backgroundColor: Color(0xFFF95882),
   );

  }
}