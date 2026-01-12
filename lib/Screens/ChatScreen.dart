

import 'package:flutter/material.dart';


import '../Models/UserModel.dart';
import '../Widget/ChatBubble,dart.dart';


class ChatScreen extends StatelessWidget {
  final UserModel user;

  ChatScreen({ required this.user});
  final List<String> messages = [
    "Hi 👋",
    "Hello!",
    "How are you?",
    "I am good 😊",
    "What about you?",
    "Doing great 💯",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: Color(0xFFF95882),

      appBar: AppBar(title: Text(user.name,style: TextStyle(color: Colors.white),)
        ,backgroundColor: Color(0xFFF95882),),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(

              padding: const EdgeInsets.only(top: 10),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return ChatBubble(
                  message: messages[index],
                  isMe: index % 2 != 0, // ODD = RIGHT, EVEN = ME
                );
              },
            ),
          ),

          //  Expanded(
          //   child:
          //   //
          //   // Center(
          //   //   child: Text('Dummy Chat UI',style: TextStyle(color: Colors.white),),
          //   // ),
          // ),
          Padding(
            padding:  EdgeInsets.all(8),
            child: Row(
              children: [
                 Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white, 
                      borderRadius: BorderRadius.circular(11)
                    ),
                    
                    child: TextField(

                      decoration: InputDecoration(


                        hintText: 'Type message...',
                        hintStyle: TextStyle(color: Colors.black45,)
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon:  Icon(Icons.send,color: Colors.white,),
                  onPressed: () {},
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
