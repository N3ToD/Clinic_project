import 'package:clinic_project/ui/poli_page.dart';
import 'package:clinic_project/ui/pasien_page.dart';
import 'package:flutter/material.dart';

class ClinicShell extends StatelessWidget {
  final Widget child;

  const ClinicShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Klinik APP"),),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(image: DecorationImage(image: AssetImage("assets/gCiscoCampus.jpg"), fit: BoxFit.cover), color: Colors.blueAccent), 
              margin: EdgeInsets.only(bottom: 5.0),
              child: Text("Menu", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),),
            ),
            ListTile(
              title: const Text("Home"),
              leading: const Icon(Icons.home),
            ),
            ListTile(
              leading: const Icon(Icons.local_hospital),
              title: const Text("Poli"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, 
                MaterialPageRoute(builder: (context) => const PoliPage()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Pasien"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, 
                MaterialPageRoute(builder: (context) => const PasienPage()));
              },
            ),
          ],
        ),
      ),
      body:child,
    );
  }
}