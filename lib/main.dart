import 'package:clinic_project/helpers/user_info.dart';
import 'package:clinic_project/ui/login.dart';
import 'package:flutter/material.dart';
import 'ui/beranda.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var token = await UserInfo().getToken();
  print(token);
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: token == null ? Login() : Beranda(),
  ));
}
