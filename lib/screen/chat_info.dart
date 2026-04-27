import 'package:flutter/material.dart';
import 'package:flutter_01/screen/chat_details.dart';

class ChatInfo extends StatelessWidget {
   ChatInfo({super.key,required this.chat});
   final ChatDetails chat;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Column(
          children: [
            Text(chat.name,style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.black),textAlign: TextAlign.start,),
            Text(chat.status,style: TextStyle(fontSize: 15,color: Colors.black45),textAlign: TextAlign.left,),
          ],
        ),
        actions: [
          //Icon(Icons.call_outlined),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.call_outlined, color: Colors.white),
          ),
          SizedBox(width:15,),
          //Icon(Icons.videocam_outlined),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.videocam_outlined, color: Colors.white),
          ),
          SizedBox(width:15,),
        ],
      ),

      bottomNavigationBar: BottomAppBar(
        color: Colors.blue,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
          child: Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.camera_alt_outlined, color: Colors.white),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.image_outlined, color: Colors.white),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.mic_none_outlined, color: Colors.white),
              ),
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search_outlined, color: Colors.white70),
                    hintText: "Search",
                    suffixIcon:
                    IconButton(
                        onPressed: (){},
                        icon: Icon(Icons.emoji_emotions_outlined, color: Colors.white70,)
                    ),
                    hintStyle: TextStyle(color: Colors.white70),
                    fillColor: Colors.blueGrey,
                    filled: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 3.0),
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.thumb_up_alt_outlined, color: Colors.white),
              ),
            ],
          ),
        ),
      ),

    );
  }
}
