import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../Models/UserModel.dart';


class ProfileDetailScreen extends StatelessWidget {
  final UserModel user;

  const ProfileDetailScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.name)
      ,backgroundColor: Color(0xFFF95882),),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Image.network(user.image),
              Padding(
                padding:  EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Name: ${user.name},',
                        style:  TextStyle(color: Colors.white,fontSize:20.sp)),
                     SizedBox(height: 3.h),
                    Text("Age: ${user.age}",
                        style:  TextStyle(color: Colors.white,fontSize:20.sp)),

                    SizedBox(height: 3.h,),
                    Text("Bio: ${user.bio}",
                        style:  TextStyle(color: Colors.white,fontSize:20.sp)),

                     SizedBox(height: 3.h),
                    Row(
                      children: [
                        Text("User Interest: ${user.interests}",style: TextStyle(color: Colors.white,fontSize: 20.sp),)
                      ],
                    )

                  ],
                ),
              )
            ],
          ),
        ),
      ),
      backgroundColor: Color(0xFFF95882),
    );
  }
}
