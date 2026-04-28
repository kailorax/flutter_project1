import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'package:flutter_application_1/page/beranda_page.dart';
import 'package:flutter_application_1/page/profile_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _currentPage = 0;
  
  // Data pusat sesuai referensi gambar
  Map<String, dynamic> userData = {
    'nama': '-', 'lokasi': '-', 'profesi': '-', 'email': '-', 'hp': '-',
  };

  void _updateData(Map<String, dynamic> newData) {
    setState(() => userData = newData);
  }

  void _resetData() {
    setState(() {
      userData = {'nama': '-', 'lokasi': '-', 'profesi': '-', 'email': '-', 'hp': '-'};
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: Scaffold(
        body: IndexedStack(
          index: _currentPage,
          children: [
            BerandaPage(onDataUpdated: _updateData),
            ProfilePage(data: userData, onDataReset: _resetData),
          ],
        ),
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: _currentPage,
          onTap: (i) => setState(() => _currentPage = i),
          items: [
            SalomonBottomBarItem(icon: const Icon(Icons.home), title: const Text("Beranda"), selectedColor: Colors.blue),
            SalomonBottomBarItem(icon: const Icon(Icons.person), title: const Text("Profile"), selectedColor: Colors.blue),
          ],
        ),
      ),
    );
  }
}