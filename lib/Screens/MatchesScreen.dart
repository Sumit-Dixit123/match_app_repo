
import 'package:flutter/material.dart';
import 'package:matchup/ProviderClass.dart';
import 'package:provider/provider.dart';

import '../Models/UserModel.dart';
import 'ChatScreen.dart';


class MatchesScreen extends StatelessWidget {
  final List<UserModel> matches;

  const MatchesScreen({super.key, required this.matches});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Matches',style: TextStyle(color: Colors.white),)
      ,backgroundColor: Color(0xFFF95882),)
      ,
      body: ListView.builder(
        itemCount: matches.length,
        itemBuilder: (context, index) {
          return ListTile(
            
            leading: CircleAvatar(

              backgroundImage: NetworkImage(matches[index].image),
            ),
            title: Text(matches[index].name,style: TextStyle(color: Colors.white),),
            trailing: Icon(Icons.chat,color: Colors.white,),
            onTap: () {
              context.read<ProviderClass>().chatScreen(context, matches[index]);
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (_) => ChatScreen(user: matches[index]),
              //   ),
              // );
            },
          );
        },
      ),
      backgroundColor: Color(0xFFF95882),
    );
  }
}
