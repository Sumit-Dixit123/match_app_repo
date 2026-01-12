
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:matchup/ProviderClass.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class SignUpScreen extends StatefulWidget{
  @override
  State<SignUpScreen> createState() => _SignUpScreen();



}
class _SignUpScreen extends State<SignUpScreen>{
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailCon=TextEditingController();
  TextEditingController passwordCon=TextEditingController();
  TextEditingController ageCon=TextEditingController();
  String? gender = "Male";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        backgroundColor: Color(0xFFF95882),
        title:  Text("Login",style: TextStyle(color: Colors.white,fontSize: 20.sp),),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            // crossAxisAlignment: CrossAxisAlignment.center,
            //
            children: [
              Text("Sign Up",style: TextStyle(color: Colors.white,fontSize: 25.sp),),
              Text("Let's sign up into your account first",style: TextStyle(color: Colors.white),),
              SizedBox(height: 5.h,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Form(
                  key: _formKey,
        
                    child:Column(
        
                      children: [
                        TextFormField(
                          style: TextStyle(color: Colors.white),
                          cursorColor: Colors.white,
                          controller: emailCon,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                              errorStyle: TextStyle(color: Colors.white),

                            hintText: ' Enter Email',
                            hintStyle: TextStyle(color: Colors.white,fontSize: 16.sp),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(11)
                                  ,borderSide: BorderSide(
                              color: Colors.white
                                  ,width: 1.5
                            )
                            ),enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(11)
                              ,borderSide: BorderSide(
                              color: Colors.white
                              ,width: 1.5
                          )
                          )
                          ),
                          validator: (value){
                            if (value == null || value.isEmpty) {
                              return 'Please enter email';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 3.h,),
                        TextFormField(
                          style: TextStyle(color: Colors.white),
        
                          cursorColor: Colors.white,
                          controller: passwordCon,
                          keyboardType: TextInputType.number,
                          obscureText: true,

                          decoration: InputDecoration(
                            errorStyle: TextStyle(color: Colors.white),
                              hintText: ' Enter Password',
                              hintStyle: TextStyle(color: Colors.white,fontSize: 16.sp),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(11)
                                  ,borderSide: BorderSide(
                                  color: Colors.white
                                  ,width: 1.5
                              )
                              ),enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(11)
                              ,borderSide: BorderSide(
                              color: Colors.white
                              ,width: 1.5
                          )
                          )
                          ),
                          validator: (value){
                            if (value == null || value.isEmpty) {
                              return 'Please enter email';

                            }
                            if (value.length < 6) {
                              return "Password must be at least 6 characters";
                            }
                            return null;


                          },
                        ),
                        SizedBox(height: 3.h,),


                DropdownButtonFormField<String>(
                value: gender,
iconEnabledColor: Colors.white,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.sp,
                ),
                  selectedItemBuilder: (context) {
                    return ['Male', 'Female', 'Other']
                        .map(
                          (e) => Text(
                        e,
                        style: TextStyle(
                          color: Colors.white,

                        ),
                      ),
                    )
                        .toList();
                  },
                items: ['Male', 'Female', 'Other']
                    .map(
                      (e) => DropdownMenuItem(
                    value: e,

                    child: Text(
                      e,
                      style: const TextStyle(color: Colors.black),
                    ),
                  ),
                )
                    .toList(),
                onChanged: (v) {
                  setState(() {
                    gender = v;
                  });
                },
                decoration: InputDecoration(
                  errorStyle: TextStyle(color: Colors.white),
                  hintText: ' Gender',

                  hintStyle: TextStyle(color: Colors.white, fontSize: 16.sp),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: const BorderSide(color: Colors.white, width: 1.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: const BorderSide(color: Colors.white, width: 1.5),
                  ),
                ),
              ),

          SizedBox(height: 3.h,),
                        TextFormField(
                          style: TextStyle(color: Colors.white),

                          cursorColor: Colors.white,
                          controller: ageCon,
                          keyboardType: TextInputType.number,
                          obscureText: true,
                          decoration: InputDecoration(
                              errorStyle: TextStyle(color: Colors.white),

                              hintText: ' Enter Age',
                              hintStyle: TextStyle(color: Colors.white,fontSize: 16.sp),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(11)
                                  ,borderSide: BorderSide(
                                  color: Colors.white
                                  ,width: 1.5
                              )
                              ),enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(11)
                              ,borderSide: BorderSide(
                              color: Colors.white
                              ,width: 1.5
                          )
                          )
                          ),
                          validator: (value){
                            if (value == null || value.isEmpty) {
                              return 'Please enter email';
                            }
                          },
                        ),
                        SizedBox(height: 3.h,),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5)
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                context.read<ProviderClass>().homeScreen(context);
                              }
                            },
                            child: const Text('Sign Up'),
                          ),
                        )
                      ],
                    )
        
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