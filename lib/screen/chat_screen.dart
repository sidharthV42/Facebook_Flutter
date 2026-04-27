import 'package:flutter/material.dart';
import 'package:flutter_01/screen/chat_details.dart';
import 'package:flutter_01/screen/chat_info.dart';
import 'package:flutter_01/screen/notes_screen.dart';
import 'package:flutter_01/screen/profile_settings_screen.dart';

class ChatScreen extends StatefulWidget {
   ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();

}

class _ChatScreenState extends State<ChatScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text("Chats"),
        actions: [
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfileSettingsScreen()));
          }, icon: Icon(Icons.settings_sharp)),
          SizedBox(width: 15,),
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>NotesScreen()));
          }, icon: Icon(Icons.note_alt_outlined)),
          SizedBox(width: 15,),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Row(
                spacing: 15,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //crossAxisAlignment: CrossAxisAlignment.,
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search_outlined),
                        hintText: "Search",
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
                  InkWell(
                      onTap: (){
                        print("Grok pressed");
                      },
                      child: Image(
                        image: AssetImage("assests/icons/icons8-grok-250.png"),height: 40,)
                  ),
                ],
              ),
              ListView.builder(
                itemCount: chats.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final chat = chats[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChatInfo(chat: chats[index]),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white70,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          spacing: 15,
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundImage: AssetImage(chat.dp),
                            ),
                            Column(
                              //spacing: 15,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(chat.name),
                                Text(chat.message),
                              ],
                            ),
                            Spacer(),
                            Text(chat.time),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
