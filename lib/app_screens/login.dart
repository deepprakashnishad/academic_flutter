import 'package:academic/services/user_service.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _LoginState();
  }
}

class _LoginState extends State<Login> {
  var _loginFormKey = GlobalKey<FormState>();

  String username, password;
  bool isPasswordVisible = true;
  bool isNewUser = false;
  int state=0;

  TextEditingController usernameController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    TextStyle textStyle = Theme.of(context).textTheme.title;

    return Scaffold(
        appBar: AppBar(
          title: Text("Login"),
        ),
        body: Form(
            key: _loginFormKey,
            child: Container(
              margin: EdgeInsets.all(20.0),
              child: ListView(
            children: <Widget>[
            Visibility(
                visible: isNewUser,
                child: TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(
                      labelText: "Name",
                      labelStyle: textStyle,
                      hintText: "Enter full name"),
                  validator: (String value) {
                    if (value.isEmpty) {
                      return "Please enter fullname";
                    }
                  },
                )),
          Visibility(
            visible: isNewUser,
            child: TextFormField(
              controller: mobileController,
              decoration: InputDecoration(
                  labelText: "Mobile",
                  labelStyle: textStyle,
                  hintText: "10 digit mobile number"),
              validator: (String value) {
                if (value.isEmpty) {
                  return "Please enter mobile number";
                }
              },
            ),
          ),
          Visibility(
            visible: isNewUser,
            child: TextFormField(
              controller: emailController,
              decoration: InputDecoration(
                  labelText: "Email",
                  labelStyle: textStyle,
                  hintText: "Enter valid email eg. test@abc.com"),
              validator: (String value) {
                if (value.isEmpty) {
                  return "Please enter email";
                }
              },
            ),
          ),
          Visibility(
            child: TextFormField(
              controller: usernameController,
              decoration: InputDecoration(
                  labelText: "Username",
                  labelStyle: textStyle,
                  hintText: "Enter unique username"),
              validator: (String value) {
                if (value.isEmpty) {
                  return "Please enter username";
                }
              },
            ),
          ),
          TextFormField(
            controller: passwordController,
            decoration: InputDecoration(
                labelText: "Password",
                labelStyle: textStyle,
                hintText: "Minimum 6 characters",
                suffixIcon: IconButton(
                  icon: isPasswordVisible
                      ? Icon(Icons.visibility_off)
                      : Icon(Icons.visibility),
                  onPressed: () {
                    setState(() {
                      isPasswordVisible = !isPasswordVisible;
                    });
                  },
                )),
            obscureText: !isPasswordVisible,
          ),
          Visibility(
              visible: isNewUser,
              child: TextFormField(
                controller: confirmPasswordController,
                decoration: InputDecoration(
                  labelText: "Confirm Password",
                  labelStyle: textStyle,
                  hintText: "Enter same password",
                ),
                validator: (value) {
                  if (value != passwordController.text && isNewUser) {
                    return "Please re-enter same password";
                  }
                },
                obscureText: true,
              )),
          Padding(
              padding: EdgeInsets.all(20.0),
              child: Container(
                width: 150.0,
                height: 50.0,
                child: RaisedButton(
                  child: getButtonChildWidget(),
                  onPressed: () {
                    if (_loginFormKey.currentState.validate()) {
                      onClickLogin();
                      refreshScreenOnStateChange(1);
                    }
                  },
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.0)),
                ),
              )
          ),
          Padding(
              padding: EdgeInsets.all(20.0),
              child: Container(
                width: 150.0,
                height: 50.0,
                child: FlatButton(
                  color: Colors.transparent,
                  child: Text(
                    isNewUser
                        ? "Existing User? Sign In"
                        : "New User? Sign Up",
                    textScaleFactor: 1.5,
                  ),
                  onPressed: () {
                    setState(() {
                      isNewUser = !isNewUser;
                    });
                  },
                ),
              )
          ),

          ],
        ),
            ),
            ));
  }

  onClickLogin() {
    Future<Map<String, dynamic>> map;
    if (!isNewUser) {
      map = UserService().login(usernameController.text, passwordController.text);
      map.then((data) {
        if (data['statusCode'] == 200) {
          refreshScreenOnStateChange(2);
          UserService().saveLoginDetails(data['response']);
        } else {
          refreshScreenOnStateChange(0);
        }
      });
    } else {
      UserService().register(
        usernameController.text,
        passwordController.text,
        nameController.text,
        mobileController.text,
        emailController.text
      );
      map.then((data) {
        if (data['statusCode'] == 201) {
          refreshScreenOnStateChange(2);
          UserService().saveLoginDetails(data['response']);
        } else {
          refreshScreenOnStateChange(0);
        }
      });
    }
  }

  Widget getButtonChildWidget(){
    if(state==0){
      return Text(
        isNewUser? "Sign Up":"Sign In",
        textScaleFactor: 1.5,
        style: TextStyle(
          color: Colors.white
        ),
      );
    }else if(state==1){
      return SizedBox(
        width: 30,
        height: 30,
        child: CircularProgressIndicator(
          value: null,
          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
        ),
      );
    }else{
      return Icon(Icons.check, color: Colors.white);
    }
  }

  refreshScreenOnStateChange(state){
    setState(() {
      this.state = state;
    });
  }
}
