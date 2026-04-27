import 'package:flutter/material.dart';

class ProfileSettingsScreen extends StatelessWidget {
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text("Profile Settings",textAlign: TextAlign.center,),
      ),

      body:SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(15),
           child: Column(
             spacing: 15,
             children: [
               Row(
                 spacing: 10,
                 children: [
                   Icon(Icons.archive_outlined),
                   Text("Archive"),
                 ],
               ),

               Row(
                 spacing: 10,
                 children: [
                   Icon(Icons.remove_red_eye_outlined),
                   Text("View as"),
                 ],
               ),

               Row(
                 spacing: 10,
                 children: [
                   Icon(Icons.security_outlined),
                   Text("Unlock profile"),
                 ],
               ),

               Row(
                 spacing: 10,
                 children: [
                   Icon(Icons.menu_open_outlined),
                   Text("Activity log"),
                 ],
               ),

               Row(
                 spacing: 10,
                 children: [
                   Icon(Icons.text_snippet_outlined),
                   Text("Manage posts"),
                 ],
               ),

               Row(
                 spacing: 10,
                 children: [
                   Icon(Icons.markunread_mailbox_outlined),
                   Text("Review posts and tag"),
                 ],
               ),

               Row(
                 spacing: 10,
                 children: [
                   Icon(Icons.lock_outline_rounded),
                   Text("Privacy"),
                 ],
               ),

               Row(
                 spacing: 10,
                 children: [
                   Icon(Icons.search),
                   Text("Search"),
                 ],
               ),

               Row(
                 children: [
                   Icon(Icons.person_pin_outlined),
                   SizedBox(width: 10),
                   Expanded(
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text("Turn on professional mode"),
                         SizedBox(height: 3),
                         Text(
                           "Professional mode is not available when you've locked your profile",
                           overflow: TextOverflow.ellipsis,
                         ),
                       ],
                     ),
                   ),
                 ],
               ),

               Row(
                 spacing: 10,
                 children: [
                   Icon(Icons.share_outlined),
                   Text("Share profile"),
                 ],
               ),
               Container(
                 width: double.infinity,
                 height: 150,
                 decoration: BoxDecoration(
                   color: Colors.yellow,
                   borderRadius: BorderRadius.circular(20)
                 ),

                 child: Column(
                   spacing: 1,
                   mainAxisAlignment: MainAxisAlignment.start,
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     Row(
                       spacing: 15,
                       mainAxisAlignment: MainAxisAlignment.start,
                       children: [
                         Image(image: AssetImage("assests/icons/icons8-meta-375.png"),height: 50,alignment: AlignmentGeometry.topLeft,),
                         Text("Meta",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
                       ],
                     ),
                     Text("Account centre",style: TextStyle(fontSize: 25),),
                     Text("Control your experience across Whatsapp, Facebook, Instagram and more."),
                   ],
                 )
               ),

               Container(
                 width: double.infinity,
                 height: 130,
                 decoration: BoxDecoration(
                     color: Colors.red,
                     borderRadius: BorderRadius.circular(20),
                 ),

                 child: Column(
                   spacing: 1,
                   mainAxisAlignment: MainAxisAlignment.start,
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     Text(" Also from Meta",style: TextStyle(fontSize: 20),),
                     Row(
                       spacing: 1,
                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                       //crossAxisAlignment: CrossAxisAlignment.,
                       children: [
                         Column(
                           spacing: 1,
                           children: [
                             Image(image: AssetImage("assests/icons/icons8-instagram-240.png"),height: 50,),
                             Text("Instagram"),
                           ],
                         ),

                         Column(
                           spacing: 1,
                           children: [
                             Image(image: AssetImage("assests/icons/icons8-whatsapp-480.png"),height: 50,),
                             Text("Whatsapp"),
                           ],
                         ),

                         Column(
                           spacing: 1,
                           children: [
                             Image(image: AssetImage("assests/icons/icons8-x-250.png"),height: 50,),
                             Text("X"),
                           ],
                         ),

                         Column(
                           spacing: 1,
                           children: [
                             Image(image: AssetImage("assests/icons/icons8-grok-250.png"),height: 50,),
                             Text("Grok AI"),
                           ],
                         ),
                       ],
                     ),
                   ],
                 ),
               ),
             ],
           ),
            ),
      ),
    );
  }
}
