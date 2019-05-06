import 'package:academic/models/note.dart';
import 'package:flutter/material.dart';
import 'package:academic/utils/database_helper.dart';
import 'package:intl/intl.dart';

class NoteDetail extends StatefulWidget {

  final String appBarTitle;
  final Note note;

  NoteDetail(this.note, this.appBarTitle);

  @override
  State<StatefulWidget> createState() {
    return _NoteDetailState(this.note, this.appBarTitle);
  }
}

class _NoteDetailState extends State<NoteDetail> {
  var _priorities = ["High", "Medium", "Low"];

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  DatabaseHelper dbHelper = DatabaseHelper();

  String appBarTitle;
  Note note;

  _NoteDetailState(this.note, this.appBarTitle);

  @override
  Widget build(BuildContext context) {

    TextStyle textStyle = Theme.of(context).textTheme.title;
    if(note!=null){
      titleController.text = note.title;
      descriptionController.text = note.description;
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(this.appBarTitle),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: ListView(
          children: <Widget>[
            ListTile(
              title: DropdownButton(
                  items: _priorities.map((String dropdownItem) {
                    return DropdownMenuItem<String>(
                        value: dropdownItem, child: Text(dropdownItem));
                  }).toList(),
                  style: textStyle,
                  value: getPriority(note.priority),
                  onChanged: (valueSelectedByUser){
                    setState(() {
                      updatePriorityAsString(valueSelectedByUser);
                    });
                  }),
            ),
            Padding(
              padding: EdgeInsets.all(20.0),
              child: TextField(
                controller: titleController,
                style: textStyle,
                onChanged: (value){
                  note.title = value;
                },
                decoration: InputDecoration(
                  labelText: "Title",
                  labelStyle: textStyle,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.0)
                  )
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20.0),
              child: TextField(
                controller: descriptionController,
                style: textStyle,
                onChanged: (value){
                  note.description = value;
                },
                decoration: InputDecoration(
                    labelText: "Description",
                    labelStyle: textStyle,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0)
                    )
                ),
              ),
            ),
            Row(
              children: <Widget>[
                Expanded(
                    child: RaisedButton(
                      color: Theme.of(context).primaryColorDark,
                        textColor: Theme.of(context).primaryColorLight,
                        child: Text("Save", textScaleFactor: 1.5,),
                        onPressed: (){
                          save();
                        }
                    )
                ),
                Container(width: 5.0,),
                Expanded(
                    child: RaisedButton(
                        color: Theme.of(context).primaryColorDark,
                        textColor: Theme.of(context).primaryColorLight,
                        child: Text("Delete", textScaleFactor: 1.5,),
                        onPressed: (){
                          setState(() {
                            debugPrint("Delete button pressed");
                          });
                        }
                    )
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  String getPriority(int priority){
    switch(priority){
      case 1: return "High";
      case 2: return "Medium";
      case 3: return "Low";
      default: return "Low";
    }
  }

  void updatePriorityAsString(String priority){
    switch(priority){
      case "High":note.priority = 1;
        break;
      case "Medium": note.priority = 2;
        break;
      case "Low": note.priority = 3;
        break;
      default: note.priority = 3;
    }
  }

  save() async{
    note.date = DateFormat.yMMMd().format(DateTime.now());
    note.title = titleController.text;
    note.description = descriptionController.text;
    int result;
    if(note.id == null){
      result = await dbHelper.insertNote(note);
    }else{
      result = await dbHelper.updateNote(note);
    }

    if(result != 0){
      _showAlertDialog("Save successfull", "Note has been saved successfully");
    }else{
      _showAlertDialog("Save Failed", "Note could not be saved");
    }
  }

  _showAlertDialog(String title, String message){
    AlertDialog alertDialog = AlertDialog(
      title: Text(title),
      content: Text(message),
    );
    showDialog(
        context: context,
      builder: (_)=>alertDialog
    );
  }
}
