import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _State();
}

class _State extends State<NotesScreen> {
  final TextEditingController controller=TextEditingController();
  final Box myBox= Hive.box("myBox");

  void addData(){
    if(controller.text.isNotEmpty){
      myBox.add(controller.text);
      controller.clear();
      setState(() {});
    }
  }
  void deleteData(int index){
    myBox.deleteAt(index);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final dataList=myBox.values.toList();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text("Notes"),
      ),

      body: Column(
        children: [
          Padding(padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Type Notes 📝",
                    ),
                  ),
                ),

                ElevatedButton(
                  onPressed: addData,
                  child: const Text("Add"),
                ),
                const SizedBox(height: 10,),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
                itemCount: dataList.length,
                itemBuilder: (context,index){
                  return ListTile(
                    title: Text(dataList[index].toString()),
                    trailing: IconButton(
                        onPressed: ()=> deleteData(index),
                        icon: const Icon(Icons.delete)),
                  );
                }
                ),
          )
        ],
      ),
    );
  }
}