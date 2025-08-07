import 'package:flutter/material.dart';
import 'halaman_02.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Home Page',
      home: HomePage(), // Panggil halaman utama di sini
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          'Form Pendaftaran Santri HSI',
          style: TextStyle(fontSize: 20),
        ),
        centerTitle: true,
      ),

      // Body
      body: Container(
        padding: EdgeInsets.all(24),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Judul di tengah
              Text(
                'Selamat Datang Di Aplikasi Pendaftaran Santri HSI',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 30),

              // Tombol Mulai Daftar
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  // Logic pindah halaman
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Halaman02()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(
                    'Mulai Daftar!',
                    style: TextStyle(fontSize: 25, color: Colors.black),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
