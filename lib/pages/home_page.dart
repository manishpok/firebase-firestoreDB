import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crud_operation/components/my_list_tile.dart';
import 'package:crud_operation/services/firestore.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //get the firestore services

  final FirestoreServices firestoreServices = FirestoreServices();
  //get the contoller

  final textContoller = TextEditingController();
  void createNewNote() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: TextField(
          controller: textContoller,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            hintText: "Add a new Note",
          ),
        ),
        actions: [
          //cancel
          ElevatedButton(
            onPressed: () {
              //pop the box
              Navigator.pop(context);

              //clear the contoller
              textContoller.clear();
            },
            child: const Text("Cancel"),
          ),

          //add
          ElevatedButton(
            onPressed: () {
              //get the string to the contoller

              String addNotes = textContoller.text;

              //return if the contoller is empty

              if (addNotes.isEmpty) {
                return;
              }

              //add the note
              firestoreServices.addNotes(addNotes);

              //pop the box
              Navigator.pop(context);

              //clear the contoller
              textContoller.clear();
            },
            child: Text("Add"),
          ),
        ],
      ),
    );
  }

  void updateNote(String docID, String newNote) {
    TextEditingController controller = TextEditingController(text: newNote);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: TextField(
          controller: controller,
          decoration: InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          //cancel
          ElevatedButton(
            onPressed: () {
              //pop the box
              Navigator.pop(context);

              //clear the text contoller
              controller.clear();
            },
            child: Text("Cancel"),
          ),

          //update
          ElevatedButton(
            onPressed: () {
              //update the note
              firestoreServices.updateNote(docID, controller.text);

              //pop the box
              Navigator.pop(context);

              //clear the contoller
              controller.clear();
            },
            child: Text("Update"),
          ),
        ],
      ),
    );
  }

  void deleteHabit(String docsID) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Text("Are you sure you want to delete?"),
        actions: [
          //cancel
          ElevatedButton(
            onPressed: () {
              //pop the box
              Navigator.pop(context);
            },
            child: Text("Cancel"),
          ),

          //delete
          ElevatedButton(
            onPressed: () {
              //DELETE
              firestoreServices.deleteNote(docsID);

              //pop the box
              Navigator.pop(context);
            },
            child: Text("Delete"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Note", style: TextStyle(fontSize: 35))),
        backgroundColor: Colors.grey.shade400,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewNote,
        child: Icon(Icons.add),
      ),
      body: StreamBuilder(
        stream: firestoreServices.getNotesStream(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            List noteList = snapshot.data!.docs;

            return ListView.builder(
              itemCount: noteList.length,
              itemBuilder: (context, index) {
                //get the individual docs
                DocumentSnapshot document = noteList[index];

                String docsID = document.id;

                //get the note form the docs
                Map<String, dynamic> data =
                    document.data() as Map<String, dynamic>;

                String noteText = data['note'];

                //retrn the list tile ui
                return MyListTile(
                  text: noteText,
                  editHabit: () => updateNote(docsID, noteText),
                  deleteHabit: () => deleteHabit(docsID),
                );
              },
            );
          } else {
            return Text("No Notes...");
          }
        },
      ),
    );
  }
}
