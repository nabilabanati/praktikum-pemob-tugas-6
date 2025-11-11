import 'package:flutter/material.dart';
import 'package:h1d023086_tugas6/ui/tampil_data.dart';

class FormData extends StatefulWidget {
  const FormData({Key? key}) : super(key: key);

  @override
  FormDataState createState() => FormDataState();
}

class FormDataState extends State<FormData> {
  final _namaMhsController = TextEditingController();
  final _nimController = TextEditingController();
  final _thnLahirController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'Form Data Mahasiswa',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 18.0),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _textboxNamaMhs(),
                const SizedBox(height: 12),
                _textboxNIM(),
                const SizedBox(height: 12),
                _textboxThnLahir(),
                const SizedBox(height: 16),
                _buttonSimpan(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _textboxNamaMhs() {
    return TextField(
      decoration: const InputDecoration(labelText: 'Nama Mahasiswa'),
      controller: _namaMhsController,
    );
  }

  _textboxNIM() {
    return TextField(
      decoration: const InputDecoration(labelText: 'NIM'),
      controller: _nimController,
    );
  }

  _textboxThnLahir() {
    return TextField(
      decoration: const InputDecoration(labelText: 'Tahun Lahir'),
      controller: _thnLahirController,
    );
  }

  _buttonSimpan() {
    return ElevatedButton(
      onPressed: () {
        String namaMhs = _namaMhsController.text;
        String nim = _nimController.text;
        int thnLahir = int.parse(_thnLahirController.text);
        int umur = DateTime.now().year - thnLahir;

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TampilData(
              namaMhs: namaMhs,
              nim: nim,
              thnLahir: thnLahir.toString(),
              umur: umur.toString(),
            ),
          ),
        );
      },
      child: const Text('Simpan'),
    );
  }
}