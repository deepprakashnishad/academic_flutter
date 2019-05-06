import 'package:flutter/material.dart';

class FavoriteCity extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _FavoriteCityState();
  }
}

//Underscore makes the private
class _FavoriteCityState extends State<FavoriteCity> {
  String cityName = "";
  var _currencies = ["Rupees", "Dollor", "Pounds"];
  String _currentItemSelected = "Rupees";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
          margin: EdgeInsets.all(20.0),
      child: Column(
        children: <Widget>[
          TextField(
              onChanged: (String userInput) {
                setState(() {
                  cityName = userInput;
                });
          },
          ),
          DropdownButton(
              items: _currencies.map((String dropDownStringItem){
                return DropdownMenuItem<String>(
                  value: dropDownStringItem,
                    child: Text(dropDownStringItem)
                );
              }).toList(),
            onChanged: (String newValue){
                setState(() {
                  this._currentItemSelected = newValue;
                });
            },

            value: _currentItemSelected,
          ),
          Padding(
              padding: EdgeInsets.all(20.0),
              child: Text(
                "Your best city name is $cityName",
                style: TextStyle(fontSize: 24.0),
              ))
        ],
      ),
    ));
  }
}
