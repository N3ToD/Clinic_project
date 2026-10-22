import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formkey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(title: const Text("Login"),),
      body: SingleChildScrollView(
        child:SafeArea(child: 
        Container(
          height:MediaQuery.of(context).size.height,
          child:Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Login Admin",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500)),
              SizedBox(height: 50,),
              Center(
                child: Form(key: _formkey,
                child:Container(
                  width: MediaQuery.of(context).size.width / 1.3,
                  child: Column(
                    children: [
                      _usernameTextField(),
                      SizedBox(height: 20,),
                      _passwordTextField(),
                      SizedBox(height: 40,),
                      _loginButton()
                    ]
                  )
                )),)
            ]
          )
        ))
    )
    );
  
  }
  Widget _usernameTextField() {
    return TextFormField(
      decoration: InputDecoration(
        labelText: "Username" 
      ),
      controller: _usernameCtrl,
    );
  }
  Widget _passwordTextField() {
    return TextFormField(
      decoration: InputDecoration(
        labelText: "Password"
      ),
      obscureText: true,
      controller: _passwordCtrl,
    );
  }
  Widget _loginButton() {
    return Container(
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(child: Text("Login"), 
      onPressed: () {})
    );
  }
}