import 'package:clinic_project/model/poli.dart';
import 'package:clinic_project/ui/poli_detail.dart';
import 'package:flutter/material.dart';

class PoliForm extends StatefulWidget {
  const PoliForm({super.key});

  @override
  State<PoliForm> createState() => _PoliFormState();
}

class _PoliFormState extends State<PoliForm> {
  final _formkey = GlobalKey<FormState>();
  final _namaPoliCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: ListTile(title: const Text("Tambah Poli"),),),
      body: SingleChildScrollView(
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              _fieldNamaPoli(), SizedBox(height: 20), _tombolSimpan()
            ],
          ),
        ),
      ),
    );
  }

  TextField _fieldNamaPoli() {
    return TextField(
      decoration: const InputDecoration(
        labelText: "Nama Poli"
      ), controller: _namaPoliCtrl,
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(onPressed: () {
      Poli poli = Poli(namaPoli: _namaPoliCtrl.text);
      Navigator.pushReplacement(context, 
          MaterialPageRoute(builder: (context) => PoliDetail(poli: poli)));
    }, 
    child: const Text("Simpan"));
  }
}