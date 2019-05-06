import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
        child: Container(
            alignment: Alignment.center,
            padding: EdgeInsets.all(10.0),
            color: Colors.deepPurple,
            /*width: 100.0,
      height: 200.0,*/
            child: Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                        child: Text(
                      "SpiceJet",
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                          fontSize: 35.0,
                          decoration: TextDecoration.underline,
                          color: Colors.white,
                          fontFamily: 'ContrailOne'),
                    )),
                    Expanded(
                        child: Text(
                      "From Mumbai to Delhi",
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                          fontSize: 25.0,
                          decoration: TextDecoration.underline,
                          color: Colors.white,
                          fontFamily: 'ContrailOne'),
                    ))
                  ],
                ),
                FlightAssetImage(),
                FlightBookingButton()
              ],
            )));
  }
}

class FlightAssetImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    AssetImage assetImage = AssetImage('images/flight.png');
    Image image = Image(
      image: assetImage,
      width: 250.0,
      height: 250.0,
    );
    return image;
  }
}

class FlightBookingButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 30.0),
      width: 250.0,
      height: 50.0,
      child: RaisedButton(
          color: Colors.deepOrange,
          elevation: 6.0,
          child: Text(
            "Book your flight",
            style: TextStyle(color: Colors.white, fontSize: 20.0),
          ),
          onPressed: () => bookFlight(context)),
    );
  }

  bookFlight(BuildContext context) {
    var alertDialog = AlertDialog(
      title: Text("Flight Booked Successfully"),
      content: Text("Have a pleasant flight"),
    );

    showDialog(
        context: context,
        barrierDismissible: true,
        builder: (BuildContext context) => alertDialog);
  }
}
