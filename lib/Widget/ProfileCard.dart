import 'package:flutter/material.dart';
import 'package:matchup/ProviderClass.dart';
import 'package:provider/provider.dart';
import '../Models/UserModel.dart';

class ProfileCard extends StatelessWidget {
  final UserModel user;
  final VoidCallback onLike;
  // final VoidCallback onDislike;

  const ProfileCard({
    super.key,
    required this.user,
    required this.onLike,
    // required this.onDislike,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Card(
        margin: const EdgeInsets.all(12),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: Image.network(
                user.image,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding:  EdgeInsets.all(12),
              child: Column(
                children: [
                  Text(
                    '${user.name}, ${user.age}',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),



                      Align(
                        alignment: AlignmentGeometry.bottomRight,
                        child: Consumer<ProviderClass>(
                          builder: (context, value, child) {
                            return  IconButton(
                              onPressed: onLike,
                              icon:  Icon(value.matches.indexWhere((element) => element.id == user.id) != -1? Icons.favorite :Icons.favorite_border_outlined, color: Colors.pink),


                            );

                          },
                                             ),
                      )
                ],
              ),
            )
          ],
        ),

      ),
      onTap: () {
context.read<ProviderClass>().detailScreen(context,user);
      },
    );
  }
}
