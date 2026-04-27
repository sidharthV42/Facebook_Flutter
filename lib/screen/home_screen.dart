import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_01/screen/chat_screen.dart';

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key});
  List status=["a","b","c","d","e","f","g","h","i","j",];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        // actions: [
        //   Icon(Icons.menu_outlined),
        //   SizedBox(width:15,),
        // ],
        leading: Row(
          mainAxisSize: MainAxisSize.min, // keeps row compact
          children: [
            SizedBox(width: 15),
            IconButton(onPressed: (){},
                icon: Icon(Icons.menu_outlined),
            ),
            //SizedBox(width: 15), uncomment cheytal error varum
          ],
        ),
        title: Text("facebook"),
        actions: [
          //Icon(Icons.add_circle_outline,),
          IconButton(onPressed: (){},
              icon: Icon(Icons.add_circle_outline)
          ),
          SizedBox(width:15,),
          //Icon(Icons.search_outlined),
          IconButton(onPressed: (){},
              icon: Icon(Icons.search_outlined)
          ),
          SizedBox(width:15,),
          // Icon(Icons.message_outlined),
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatScreen()));
          },
              icon: Icon(Icons.message_outlined)),
          SizedBox(width:15,),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
            padding: EdgeInsets.all(15),
          child: Column(
            spacing: 15,
            children: [
            Row(
                  spacing: 15,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: (){
                        print("AK pressed");
                      },
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.black87,
                        child: Text("A K",style: TextStyle(color: Colors.white,fontSize: 20,),),
                      ),
                    ),

                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search_outlined),
                          hintText: "What's on your mind?",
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

                    //Icon(Icons.image_outlined,color: Colors.green,),
                    IconButton(onPressed: (){},
                        icon: Icon(Icons.image_outlined,color: Colors.green,)),
                  ],
                ),
          SizedBox(
                      height: 175,
                      child:ListView.builder(
                          //shrinkWrap: true,
                          //physics: NeverScrollableScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemCount: status.length,
                          itemBuilder: (context,index){
                            return Padding(
                                padding: EdgeInsets.only(bottom: 8),
                              child: InkWell(
                                onTap: (){
                                  print(status[index]);
                                },
                                child: Container(margin: EdgeInsets.only(right: 10),
                                  width: 100,
                                  //height: 55,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Colors.blue
                                  ),
                                  child: Center(
                                    child: Text(status[index]),
                                  ),
                                ),
                              ),
                            );
                          }
                    ),
                     ),


            ],
          ),

        ),
      ),
    );
  }
}
//
//   InkWell(
//     onTap: (){
//       print("Community");
//     },
//     child: Container(
//       width: 200,
//       height: 200,
//       decoration: BoxDecoration(
//         color: Colors.blue,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.add,color: Colors.white,),
//           Text("St_1",style: TextStyle(color: Colors.white),)
//         ],
//       ),
//     ),