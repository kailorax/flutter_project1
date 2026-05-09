import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'page/beranda_page.dart';
import 'page/profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pokedex Trainer',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFFCB05)),
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  Map<String, dynamic> userData = {
    'nama': 'Ashyfa Ratu Balqis',
    'nim': '241011700552',
    'lokasi': 'Bandar Lampung',
    'profesi': 'Pokemon Trainer / Student',
    'email': 'ashyfaratubalqis21@gmail.com',
    'hp': '081234567890',
  };

  void updateData(Map<String, dynamic> newData) {
    setState(() {
      userData = newData;
    });
  }

  void resetData() {
    setState(() {
      userData = {
        'nama': 'Ashyfa Ratu Balqis',
        'nim': '241011700552',
        'lokasi': 'Bandar Lampung',
        'profesi': 'Pokemon Trainer',
        'email': 'ashyfaratubalqis21@gmail.com',
        'hp': '081234567890',
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      BerandaPage(onDataUpdated: updateData),
      const ListPertemuanPage(), 
      ProfilePage(data: userData, onDataReset: resetData),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: SalomonBottomBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.home),
              title: const Text("Beranda"),
              selectedColor: const Color(0xFF2A75BB),
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.school),
              title: const Text("E-Learning"),
              selectedColor: Colors.redAccent,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.person),
              title: const Text("Profile"),
              selectedColor: Colors.orange,
            ),
          ],
        ),
      ),
    );
  }
}

// --- HALAMAN DAFTAR PERTEMUAN (E-LEARNING STYLE) ---
class ListPertemuanPage extends StatelessWidget {
  const ListPertemuanPage({super.key});

  final List<Map<String, dynamic>> dataPertemuan = const [
    {
      "pertemuan": 1,
      "topik": "Intro & Installation",
      "materi": "Flutter adalah framework UI dari Google untuk membangun aplikasi secara native dari satu codebase. Dart adalah bahasa utamanya yang mendukung Hot Reload untuk proses development cepat.",
      "praktek": "1. Install Flutter SDK & Android Studio\n2. Running 'flutter doctor' di terminal\n3. Create project pertama dengan 'flutter create my_first_app'\n4. Jalankan emulator.",
      "tugas": "Screenshot hasil 'flutter doctor' kamu dan upload link drive-nya di sini!"
    },
    {
      "pertemuan": 2,
      "topik": "Widget & Layouting",
      "materi": "Hampir semua hal di Flutter adalah Widget. Layouting menggunakan Container (bungkus), Row (horizontal), dan Column (vertical). Scaffold digunakan sebagai struktur dasar halaman.",
      "praktek": "1. Buat Stateless Widget baru\n2. Gunakan Column untuk menyusun Text dan Icon secara vertikal\n3. Tambahkan Padding agar UI tidak mentok ke pinggir layar.",
      "tugas": "Buatlah layout kartu nama sederhana menggunakan Row, Column, dan CircleAvatar!"
    },
    {
      "pertemuan": 3,
      "topik": "Navigation & Assets",
      "materi": "Navigation memungkinkan perpindahan antar layar menggunakan Navigator.push. Assets seperti gambar harus didaftarkan di file pubspec.yaml agar bisa dipanggil oleh aplikasi.",
      "praktek": "1. Daftarkan folder assets di pubspec.yaml\n2. Panggil gambar menggunakan Image.asset()\n3. Buat tombol yang ketika diklik akan pindah ke halaman Detail.",
      "tugas": "Buat aplikasi 2 halaman dimana halaman pertama berisi daftar menu dan halaman kedua berisi detail menu tersebut."
    },
    {
      "pertemuan": 4,
      "topik": "Stateful & Form",
      "materi": "StatefulWidget digunakan saat UI perlu berubah (misal: input teks, counter). Form widget membantu mengelola input user dan validasi data menggunakan GlobalKey.",
      "praktek": "1. Gunakan TextEditingController untuk menangkap input\n2. Tambahkan FormFieldValidator untuk mengecek apakah input kosong\n3. Update UI menggunakan setState().",
      "tugas": "Buatlah Form Register yang memiliki validasi email (harus ada @) dan password minimal 6 karakter!"
    },
    {
      "pertemuan": 5,
      "topik": "REST API Integration",
      "materi": "Integrasi data dari internet menggunakan package 'http'. Data yang diterima biasanya berformat JSON yang perlu di-convert (parsing) menjadi model Dart agar mudah digunakan.",
      "praktek": "1. Tambahkan dependencies http di pubspec\n2. Buat fungsi Future untuk fetch data\n3. Gunakan FutureBuilder untuk menampilkan data ke dalam ListView.",
      "tugas": "Cari public API (misal: JSONPlaceholder) dan tampilkan daftar judul postingan ke dalam aplikasi!"
    },
    {
      "pertemuan": 6,
      "topik": "Local Database SQLite",
      "materi": "SQLite digunakan untuk menyimpan data secara permanen di memori HP (offline). Menggunakan package 'sqflite' untuk melakukan operasi CRUD (Create, Read, Update, Delete).",
      "praktek": "1. Buat DatabaseHelper untuk inisialisasi database\n2. Buat fungsi Insert untuk menyimpan data ke tabel\n3. Tampilkan data dari database menggunakan FutureBuilder.",
      "tugas": "Buatlah fitur 'Add to Favorite' dimana data Pokémon disimpan ke database lokal!"
    },
    {
      "pertemuan": 7,
      "topik": "Final Project & Build",
      "materi": "Tahap akhir adalah mengoptimasi aplikasi dan melakukan build menjadi file APK (Android) atau IPA (iOS). Pastikan semua error sudah bersih dan icon aplikasi sudah diganti.",
      "praktek": "1. Ganti launcher icon menggunakan package flutter_launcher_icons\n2. Jalankan perintah 'flutter build apk --split-per-abi'\n3. Cek folder build/app/outputs/flutter-apk/.",
      "tugas": "Submit file APK final project kamu ke portal pengumpulan tugas universitas!"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDE7),
      appBar: AppBar(
        title: const Text("E-Learning Pokedex", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFFFCB05),
        elevation: 2,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: dataPertemuan.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPertemuanElearning(data: dataPertemuan[index]),
                  ),
                );
              },
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(color: Color(0xFF2A75BB), shape: BoxShape.circle),
                child: Text("${index + 1}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              title: Text("Pertemuan ${index + 1}", style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(dataPertemuan[index]['topik']),
              trailing: const Icon(Icons.chevron_right, color: Color(0xFF2A75BB)),
            ),
          );
        },
      ),
    );
  }
}

// --- DETAIL PERTEMUAN DENGAN TAB BAR ---
class DetailPertemuanElearning extends StatelessWidget {
  final Map<String, dynamic> data;
  const DetailPertemuanElearning({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Pertemuan ${data['pertemuan']}"),
          backgroundColor: const Color(0xFFFFCB05),
          bottom: const TabBar(
            indicatorColor: Color(0xFF2A75BB),
            labelColor: Color(0xFF2A75BB),
            unselectedLabelColor: Colors.black54,
            tabs: [
              Tab(icon: Icon(Icons.menu_book), text: "Materi"),
              Tab(icon: Icon(Icons.code), text: "Praktek"),
              Tab(icon: Icon(Icons.task), text: "Tugas"),
            ],
          ),
        ),
        body: Container(
          color: const Color(0xFFFFFDE7),
          child: TabBarView(
            children: [
              _buildPage("📚 Penjelasan Teori", data['materi'], Colors.blue.shade700),
              _buildPage("💻 Instruksi Praktikum", data['praktek'], Colors.orange.shade800),
              _buildAssignment(context, data['tugas']),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPage(String title, String content, Color accentColor) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: accentColor)),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
            ),
            child: Text(content, style: const TextStyle(fontSize: 16, height: 1.6, color: Colors.black87)),
          ),
        ],
      ),
    );
  }

  Widget _buildAssignment(BuildContext context, String task) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("📝 Tugas Pertemuan", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.redAccent)),
          const SizedBox(height: 10),
          Text(task, style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic)),
          const SizedBox(height: 25),
          const TextField(
            maxLines: 5,
            decoration: InputDecoration(
              hintText: "Tuliskan link GitHub atau jawabanmu di sini...",
              fillColor: Colors.white,
              filled: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Tugas Terkirim! Semangat Ashyfa!")));
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2A75BB)),
              child: const Text("KUMPULKAN TUGAS", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}