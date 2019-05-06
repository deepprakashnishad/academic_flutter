import 'package:flutter/material.dart';

class ProgressButton extends StatefulWidget{

  ProgressButton();

  @override
  State<StatefulWidget> createState() {
    return _ProgressButtonState();
  }
}

class _ProgressButtonState extends State<ProgressButton> with TickerProviderStateMixin{

  bool _isPressed = false;
  int state = 0;
  double width = double.infinity;
  Animation _animation;
  GlobalKey _globalKey = GlobalKey();

  _ProgressButtonState();

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return PhysicalModel(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(25.0),
      child: Center(
        child: Container(
          key: _globalKey,
          height: 48.0,
          width: width,
          child: RaisedButton(
            elevation: _isPressed?6.0:4.0,
            padding: EdgeInsets.all(0.0),
            child: buildButtonChild(),
            onPressed: (){

            },
            onHighlightChanged: (isPressed){
              setState(() {
                _isPressed = isPressed;
                if(state==0){
                  animateButton();
                }
              });
            },
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.0)),
          ),
        ),
      )
    );
  }

  animateButton(){
    double initialWidth = _globalKey.currentContext.size.width;

    AnimationController controller = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this
    );
    _animation = Tween(begin: 0.0, end: 1.0)
      .animate(controller)
      ..addListener((){
        setState(() {
          width = initialWidth - ((initialWidth)-48.0)*_animation.value;
        });
      });

    controller.forward();
    setState(() {
      state=1;
    });
  }

  Widget buildButtonChild(){
    if(state==0){
      return Text(
        "Login",
        textScaleFactor: 1.5,
        style: TextStyle(color: Colors.white),
      );
    }else if(state==1){
      return SizedBox(
        width: 24.0,
        height: 24.0,
        child: CircularProgressIndicator(
          value: null,
          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
        ),
      );
    }else{
      return Icon(Icons.check, color: Colors.white);
    }
  }
}