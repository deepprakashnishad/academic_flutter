import 'package:shared_preferences/shared_preferences.dart';

class MyFactory{
  SharedPreferences prefs;

  static MyFactory _myFactory;

  MyFactory.createInstance();

  factory MyFactory(){
    if(_myFactory==null){
      _myFactory = MyFactory.createInstance();
    }
    return _myFactory;
  }

  getSharedPreferences() async {
    if(prefs == null){
      prefs = await SharedPreferences.getInstance();
    }
    return prefs;
  }

  getSharedPrefValue(String key) async{
    prefs = await SharedPreferences.getInstance();
  }
}