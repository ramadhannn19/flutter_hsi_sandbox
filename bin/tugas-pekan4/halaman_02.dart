import 'package:flutter/material.dart';

class Halaman02 extends StatefulWidget {
  @override
  State<Halaman02> createState() => _Halaman02State();
}

class _Halaman02State extends State<Halaman02> {
  // Controller untuk TextField
  final TextEditingController _namaController = TextEditingController();

  // State untuk form
  String? _jenisKelamin; // Radio button
  bool _setujuProgram = false; // Checkbox
  bool _notifikasi = false; // Switch

  // Fungsi Submit
  void _submitForm() {
    // Validasi
    if (_namaController.text.isEmpty || !_setujuProgram) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Nama harus diisi dan persetujuan program harus dicentang!',
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Ringkasan data
    String ringkasan =
        '''
Nama: ${_namaController.text}
Jenis Kelamin: ${_jenisKelamin ?? '-'}
Setuju Program: ${_setujuProgram ? 'Ya' : 'Tidak'}
Notifikasi: ${_notifikasi ? 'Aktif' : 'Tidak'}
''';

    // Tampilkan SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ringkasan), duration: Duration(seconds: 2)),
    );

    // Balik ke halaman utama setelah 2 detik
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Formulir Pendaftaran', style: TextStyle(fontSize: 20)),
        centerTitle: true,
      ),

      // Body bisa discroll
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TextField Nama
            TextField(
              controller: _namaController,
              decoration: InputDecoration(
                labelText: 'Nama Lengkap',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            // Radio Jenis Kelamin
            Text('Jenis Kelamin:', style: TextStyle(fontSize: 16)),
            RadioListTile<String>(
              title: Text('Laki-laki'),
              value: 'Laki-laki',
              groupValue: _jenisKelamin,
              onChanged: (value) {
                setState(() {
                  _jenisKelamin = value;
                });
              },
            ),
            RadioListTile<String>(
              title: Text('Perempuan'),
              value: 'Perempuan',
              groupValue: _jenisKelamin,
              onChanged: (value) {
                setState(() {
                  _jenisKelamin = value;
                });
              },
            ),
            SizedBox(height: 10),

            // Checkbox Persetujuan
            CheckboxListTile(
              title: Text('Saya bersedia mengikuti seluruh program'),
              value: _setujuProgram,
              onChanged: (value) {
                setState(() {
                  _setujuProgram = value ?? false;
                });
              },
            ),

            // Switch Notifikasi
            SwitchListTile(
              title: Text('Terima notifikasi pengingat'),
              value: _notifikasi,
              onChanged: (value) {
                setState(() {
                  _notifikasi = value;
                });
              },
            ),
            SizedBox(height: 20),

            // Tombol Submit
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  'Submit',
                  style: TextStyle(fontSize: 20, color: Colors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
