import 'package:clinic_project/ui/poli_page.dart';
import 'package:flutter/material.dart';
import 'package:clinic_project/ui/beranda.dart';
import '../ui/login.dart';
import '../ui/pasien_page.dart';
import '../ui/pegawai_page.dart';


class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child:ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Colors.blueAccent, 
            gradient: LinearGradient(colors: [Colors.blueAccent, Color.fromARGB(255, 188, 234, 255)], begin: Alignment.topLeft, 
            end: Alignment.bottomRight)),
            accountName: Text("Admin", style:TextStyle(color: Colors.black),),
            accountEmail: Text("admin@adin.com", style:TextStyle(color: Colors.black),),
          ),
          ListTile(
            leading:Icon(Icons.home),
            title: Text("Beranda"),
            onTap: () {
              Navigator.push(context, 
              MaterialPageRoute(builder: (context) => const Beranda(),));
            },
          ),
          ListTile(
            leading:Icon(Icons.accessible),
            title: Text("Poli"),
            onTap: () {
              Navigator.push(context, 
              MaterialPageRoute(builder: (context) => const PoliPage(),));
            },
          ),
          ListTile(
            leading:Icon(Icons.people),
            title: Text("Pegawai"),
            onTap: () {
              Navigator.push(context, 
              MaterialPageRoute(builder: (context) => const PegawaiPage(),));
            },
          ),
          ListTile(
            leading:Icon(Icons.account_box_sharp),
            title: Text("Pasien"),
            onTap: () {
              Navigator.push(context, 
              MaterialPageRoute(builder: (context) => const PasienPage(),));
            },
          ),
          ListTile(
            leading:Icon(Icons.logout_rounded),
            title: Text("Logout"),
            onTap: () {
              Navigator.pushAndRemoveUntil(context, 
              MaterialPageRoute(builder: (context) => Login(),), (route) => false);
            },
          ),
        ]
      )
    );
  }
}