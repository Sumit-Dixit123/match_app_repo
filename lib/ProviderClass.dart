

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:matchup/Models/UserModel.dart';
import 'package:matchup/Screens/ChatScreen.dart';
import 'package:matchup/Screens/MatchesScreen.dart';
import 'package:matchup/Screens/ProfileDetailScreen.dart';


import 'Screens/HomeScreen.dart';
import 'Screens/SignUpScreen.dart';


class ProviderClass extends ChangeNotifier{


  List<UserModel> matches = [];

  void signUpScreen(BuildContext context){

Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignUpScreen(),));
  }
  void homeScreen(BuildContext context){
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (_) => HomeScreen()),
    );
  }
  void detailScreen(BuildContext context ,UserModel user){
    Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileDetailScreen(user: user),));
  }
  void like(BuildContext context ,UserModel user) {
    int index = matches.indexWhere((element) => element.id == user.id,);
    if (index == -1) {
      matches.add(user);

    }
    else
    {
      matches.remove(user);

    }
    notifyListeners();
  }
  // void unLike(BuildContext context,UserModel user){
  //   matches.remove(user);
  // }
  void matchesScreen(BuildContext context){
    Navigator.push(context, MaterialPageRoute(builder: (context) => MatchesScreen(matches: matches),));
  }
  void chatScreen(BuildContext context,UserModel user){
    Navigator.push(context, MaterialPageRoute(builder: (context) => ChatScreen(user:user),));
  }
}