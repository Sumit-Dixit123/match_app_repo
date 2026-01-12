import 'package:flutter/material.dart';
import 'package:matchup/ProviderClass.dart';
import 'package:provider/provider.dart';

import '../Models/UserModel.dart';
import '../Widget/ProfileCard.dart';
import 'MatchesScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<UserModel> profiles = [
    UserModel(
      id:1,
      name: 'Ananya',
      age: 22,
      image: 'https://i.pravatar.cc/300?img=1',
      bio: 'Love travelling & music',
      interests: ['Music', 'Travel'],
      isLike: false
    ),
    UserModel(
      id: 2,
      name: 'Riya',
      age: 24,
      image: 'https://i.pravatar.cc/300?img=2',
      bio: 'Foodie & fitness lover',
      interests: ['Gym', 'Food'],
        isLike: false

    ),
  ];


  @override
  Widget build(BuildContext context) {
    final currentProfiles = List<UserModel>.from(profiles);

    return Scaffold(
      backgroundColor:Color(0xFFF95882),
      appBar: AppBar(
        title:  Text(
          'MatchUp',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFFF95882),
        actions: [
          IconButton(
            icon:  Icon(Icons.favorite, color: Colors.white),
            onPressed: () {
              context.read<ProviderClass>().matchesScreen(context);

            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: currentProfiles.length,
        itemBuilder: (context, index) {
          final user = currentProfiles[index];

          return ProfileCard(
            user: user,
            onLike: () {

              context.read<ProviderClass>().like(context, user);
            },
            // onDislike: () {
            //   context.read<ProviderClass>().unLike(context,user);
            // },
          );
        },
      ),
    );
  }
}
