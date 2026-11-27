import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tentang Aplikasi',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ResepKu — UTP Mobile Programming',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Aplikasi eksplorasi resep kuliner berbasis Public REST API (TheMealDB) yang terintegrasi dengan penyimpanan lokal (SharedPreferences) untuk menyimpan favorit dan catatan memasak secara offline.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: const Column(
              children: [
                ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Nama Mahasiswa'),
                  subtitle: Text('Muhammad Daffa Fauzy'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.badge),
                  title: Text('NPM'),
                  subtitle: Text('065124133'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.storage),
                  title: Text('Pengelolaan Data'),
                  subtitle: Text('Opsi 3 (Public API http + SharedPreferences)'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}