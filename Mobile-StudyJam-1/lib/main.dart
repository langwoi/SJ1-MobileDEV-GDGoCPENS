import 'package:flutter/material.dart';
import 'halo.dart';
import 'profil.dart';
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Profil Peserta',
      debugShowCheckedModeBanner: false,
      home: MyHomePage(title: 'Profil Peserta'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final inisial = profilUtama.nama.isNotEmpty
        ? profilUtama.nama[0].toUpperCase()
        : '?';


    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF001437),
        centerTitle: true,
        elevation: 0,
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white70,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 36,
                backgroundColor: const Color(0xFF002D53),
                child: Text(
                  inisial,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: Colors.white54,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                buatSapaan("Kenalin Aku Galcips"),
                style: const TextStyle(
                    fontSize: 17,
                    color: Colors.black87
                ),
              ),
              const SizedBox(height: 16),
              Text(
                profilUtama.nama,
                style:const TextStyle(
                  fontSize: 16,
                  color: Colors.black87
                ),
              ),
              const SizedBox(height: 4),
              Text(
                profilUtama.programStudi,
                style: const TextStyle(
                  fontSize: 17,
                  color: Colors.black87
                ),
              ),
              const SizedBox(height: 16),
              Text(
                profilUtama.minat.join(','),
                style: const TextStyle(
                    fontSize: 17,
                    color: Colors.black87
                ),
              ),
              const SizedBox(height: 16),
              Text(
                profilUtama.semester,
                style: const TextStyle(
                    fontSize: 17,
                    color: Colors.black87
                ),
              ),
              const SizedBox(height: 16)
            ],
          ),
        ),
      ),
    );
  }
}
