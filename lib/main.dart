import 'package:academic/app_screens/dashboard.dart';
import 'package:academic/app_screens/home.dart';
 import 'package:flutter/material.dart';
import 'package:global_configuration/global_configuration.dart';

void main() async {

  await GlobalConfiguration().loadFromAsset("dev");

//  GlobalConfiguration cfg = new GlobalConfiguration();

  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Dashboard(),
    theme: ThemeData(
      buttonColor: Colors.lightBlue,
    ),
    )
  );
}




  void showSnackBar(BuildContext context, String content){
    var snackbar = SnackBar(
      content: Text(content),
      action: SnackBarAction(label: "Undo", onPressed: (){
        debugPrint("Undo clicked");
      }),
    );
    Scaffold.of(context).showSnackBar(snackbar);
  }

  Widget getListView(){
    var listView = ListView(
      children: <Widget>[
        ListTile(
          leading: Icon(Icons.landscape),
          title: Text("Landscape"),
          subtitle: Text("Beautiful View !"),
          trailing: Icon(Icons.wb_sunny),
          onTap: (){
            debugPrint("Landscape pressed");
          },
        )
      ],
    );

    return listView;
  }

  Widget getDynamicListView(){
    var listItems = getListItems();
    var listView = ListView.builder(itemBuilder: (context, index){
      debugPrint(index.toString());
      return ListTile(
        title: Text(listItems[index]),
        onTap: (){
          showSnackBar(context, "Item $index was pressed");
        },
      );
    });
    return listView;
  }

  List<String> getListItems(){
    var items = List<String>.generate(1000, (counter)=>"Item $counter");
    return items;
  }


class MyFlutterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "QPL",
        home: Scaffold(
            appBar: AppBar(
              title: Text("My First App Screen"),
              backgroundColor: Colors.red,
            ),
            body: Home()));
  }
}
