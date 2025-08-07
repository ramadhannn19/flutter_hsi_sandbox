import 'package:flutter/material.dart';
import 'package:flutter_hsi_sandbox/forminput.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Variable Data Dummy
  List<String> students = ['Rama', 'Dinda', 'Johan', 'Kageyama'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 5,
        backgroundColor: Colors.green,
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Icon(Icons.school, size: 45, color: Colors.white),
        ),
        title: const Text(
          'Daftar Nama Siswa',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index) {
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              elevation: 2,
              child: ListTile(
                leading: const Icon(Icons.person),
                title: Text(students[index]),

                //+ fitur hapus data
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.grey),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text(
                            'Hapus Siswa',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          content: const Text(
                            'Yakin ingin hapus?',
                            style: TextStyle(fontSize: 14),
                          ),
                          actionsPadding: const EdgeInsets.only(
                            right: 8,
                            bottom: 4,
                          ),
                          actions: [
                            TextButton(
                              child: const Text(
                                'Batal',
                                style: TextStyle(fontSize: 14),
                              ),
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            ),
                            TextButton(
                              child: const Text(
                                'Hapus',
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 14,
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  students.removeAt(index);
                                });
                                Navigator.of(context).pop();
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          final hasil = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FormInputPage()),
          );

          print('Hasil dari form : $hasil'); // debug print

          if (hasil != null && hasil is String) {
            setState(() {
              students.add(hasil); //add data list view
            });
          }
        },
      ),
    );
  }
}
