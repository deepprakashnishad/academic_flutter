import 'package:academic/app_screens/note_detail.dart';
import 'package:academic/models/note.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:academic/utils/database_helper.dart';
import 'package:sqflite/sqlite_api.dart';

class NoteList extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return _NoteListState();
  }

}

class _NoteListState extends State<NoteList>{

  DatabaseHelper databaseHelper = DatabaseHelper();
  List<Note> noteList;



  int count = 0;

  @override
  Widget build(BuildContext context) {

    if(noteList == null){
        noteList = List<Note>();
    }

    return Scaffold(
      appBar: AppBar(title: Text("Notes")),
      body: getNoteListView(context),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          navigateToDetail(Note("", "", 1), "Add Note");
        }
      ),
    );
  }

  ListView getNoteListView(BuildContext context){

    TextStyle titleStyle = Theme.of(context).textTheme.subhead;

    return ListView.builder(
      itemCount: count,
      itemBuilder: (BuildContext context, int position){
        Note note = noteList[position];
        return Card(
          color: Colors.white,
          elevation: 2.0,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: getPriorityColor(note.priority),
              child: getPriorityIcon(note.priority),
            ),
            title: Text(note.title,
            style: titleStyle,),
            subtitle:GestureDetector(
              child: Text(note.date),
              onHorizontalDragEnd: (details){
                debugPrint(details.primaryVelocity.toString());
              },
            ),

            trailing: IconButton(
                icon: Icon(Icons.delete),
                onPressed: ()=>{
                  _delete(note)
                }
            ),
            onTap: (){
              navigateToDetail(note, "Edit Note");
            },
          ),
        );
      }
    );
  }

  Color getPriorityColor(int priority){
    switch(priority){
      case 1: return Colors.red;
      break;
      case 2: return Colors.yellow;
      break;
      default: return Colors.lightBlue;
    }
  }

  Icon getPriorityIcon(int priority){
    switch(priority){
      case 1: return Icon(Icons.play_arrow);
      break;
      case 2: return Icon(Icons.keyboard_arrow_right);
      break;
      default: return Icon(Icons.remove);
    }
  }

  navigateToDetail(Note note, String title) async{
    await Navigator.push(context, MaterialPageRoute(builder: (BuildContext context){
      return NoteDetail(note, title);
    }));
    updateNoteListView();
  }

  _delete(Note note) async{
    int result = await databaseHelper.deleteNote(note);
    if(result != 0){
      _showSnackBar("Note deleted Successfully");
      updateNoteListView();
    }
  }

  _showSnackBar(String content){
    SnackBar snackBar = SnackBar(
      content: Text(content)
    );
    Scaffold.of(context).showSnackBar(snackBar);
  }

  void updateNoteListView(){
    final Future<Database> dbFuture = databaseHelper.initializeDatabase();
    dbFuture.then((database){

      Future<List<Note>> noteListFuture = databaseHelper.getNoteList();
      noteListFuture.then((noteList){
        this.noteList = noteList;
        this.count = noteList.length;
        debugPrint(count.toString());
      });

    });
  }
}