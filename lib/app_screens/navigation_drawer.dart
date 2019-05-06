import 'package:academic/app_screens/dashboard.dart';
import 'package:academic/app_screens/login.dart';
import 'package:academic/app_screens/note_list.dart';
import 'package:academic/app_screens/quiz.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NavigationDrawer extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _NavigationDrawerState();
  }

}

class _NavigationDrawerState extends State<NavigationDrawer>{

  String _name;
  String _email;

  _NavigationDrawerState();

  Future<Null> getSharedPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      if(prefs.containsKey('name')) {
        _name = prefs.getString('name');
      }
      if(prefs.containsKey('email')){
        _email = prefs.getString("email");
      }
      if(!prefs.containsKey('token')){
        navigateTo('logout');
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _name = "";
    _email="";
    getSharedPrefs();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 6.0,
      child: ListView(
        children: <Widget>[
          UserAccountsDrawerHeader(
            accountName: Text(_name==null?'':_name),
            accountEmail: Text(_email==null?'':_email),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.indigoAccent,
              child: Text(
                _name.length>0?_name.trim()[0].toUpperCase():"",
                style: TextStyle(
                    fontSize: 40.0
                ),
              )
            ),
          ),
          ListTile(
            trailing: Icon(Icons.dashboard),
            title: Text("Dashboard"),
            onTap: ()=>navigateTo('dashboard'),
          ),
          ListTile(
            title: Text("Take Quiz"),
            trailing: Icon(Icons.help_outline),
            onTap: ()=>navigateTo('quiz'),
          ),
          ListTile(
            title: Text("Settings"),
            trailing: Icon(Icons.settings),
            onTap: ()=>navigateTo('settings'),
          ),
          ListTile(
            title: Text("Logout"),
            trailing: Icon(Icons.launch),
            onTap: ()=>navigateTo('logout'),
          )
        ],
      ),
    );
  }

  navigateTo(String page) async {
    Navigator.of(context).pop();
    switch(page){
      case 'dashboard': Navigator.of(context).push(MaterialPageRoute(
          builder: (BuildContext context) => Dashboard())
      );
      break;
      case 'quiz':Navigator.of(context).push(MaterialPageRoute(
          builder: (BuildContext context) => Quiz())
      );
      break;
      case 'settings':Navigator.of(context).push(MaterialPageRoute(
          builder: (BuildContext context) => NoteList())
      );
      break;
      case 'logout':
        SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
        sharedPreferences.clear();
        Navigator.of(context).push(MaterialPageRoute(
          builder: (BuildContext context) => Login())
        );
      break;
    }
  }
}