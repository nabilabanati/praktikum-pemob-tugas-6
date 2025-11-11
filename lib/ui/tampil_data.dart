import 'package:flutter/material.dart';

class TampilData extends StatelessWidget {
  final String namaMhs;
  final String nim;
  final String thnLahir;
  final String umur;

  const TampilData({
    Key? key,
    required this.namaMhs,
    required this.nim,
    required this.thnLahir,
    required this.umur,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Detail Data Mahasiswa',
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
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  namaMhs,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text('NIM: $nim', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text('Tahun Lahir: $thnLahir', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text('Umur: $umur', style: const TextStyle(fontSize: 18)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}