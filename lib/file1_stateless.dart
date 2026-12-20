import 'package:flutter/material.dart';

void main() => runApp(const StatelessApp());

class StatelessApp extends StatelessWidget {
  const StatelessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'File 1 - Stateless Widget',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanProfilStateless(),
    );
  }
}

class KartuMahasiswa extends StatelessWidget {
  final String nama;
  final String nim;
  final String prodi;

  const KartuMahasiswa({
    super.key,
    required this.nama,
    required this.nim,
    required this.prodi,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: Colors.teal.shade100,
          foregroundColor: Colors.teal.shade800,
          child: const Icon(Icons.school),
        ),
        title: Text(
          nama,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text('NIM: $nim\nProdi: $prodi'),
        ),
        isThreeLine: true,
        trailing: const Icon(Icons.badge_outlined, color: Colors.teal),
      ),
    );
  }
}

class HalamanProfilStateless extends StatelessWidget {
  const HalamanProfilStateless({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil & Kartu Mahasiswa'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bagian 1: Halaman Profil (CircleAvatar, Nama, dan Baris Ikon Kontak)
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 34,
                          backgroundColor: Colors.teal.shade100,
                          child: Icon(
                            Icons.person,
                            size: 36,
                            color: Colors.teal.shade800,
                          ),
                        ),
                        const SizedBox(width: 16),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Em Sandi Satu Wiyanto',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'NIM 3012210013 · Informatika UISI',
                                style: TextStyle(color: Colors.black54),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.teal.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.teal.shade200),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _ItemKontak(icon: Icons.email, label: 'Email'),
                          _ItemKontak(icon: Icons.phone, label: 'Telepon'),
                          _ItemKontak(icon: Icons.location_on, label: 'Lokasi'),
                          _ItemKontak(icon: Icons.code, label: 'GitHub'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Bagian 2: 3 Widget KartuMahasiswa dalam Column
            const Text(
              'Daftar Mahasiswa',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Column(
              children: [
                KartuMahasiswa(
                  nama: 'Em Sandi Satu Wiyanto',
                  nim: '3012210013',
                  prodi: 'Informatika',
                ),
                KartuMahasiswa(
                  nama: 'Budi Santoso',
                  nim: '3012210021',
                  prodi: 'Informatika',
                ),
                KartuMahasiswa(
                  nama: 'Siti Rahmawati',
                  nim: '3012210045',
                  prodi: 'Sistem Informasi',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemKontak extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ItemKontak({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.teal.shade700),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.teal.shade900,
          ),
        ),
      ],
    );
  }
}
