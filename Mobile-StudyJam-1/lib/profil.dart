import 'halo.dart';

class Profil {
  final String nama;
  final String programStudi;
  final String semester;
  final List<String>minat;

  const Profil({
    required this.nama,
    required this.programStudi,
    required this.semester,
    required this.minat,
  });

  String sapa() => buatSapaan(nama.split(' ').first);
}

const profilUtama = Profil(
  nama: 'Galang Cipta Ramadhan',
  programStudi: 'Computer Engineering',
  semester: "Semester 2",
  minat: ['Mobile','Web Development'],
);
