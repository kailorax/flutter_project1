import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final Map<String, dynamic> data;
  final VoidCallback onDataReset;
  const ProfilePage({super.key, required this.data, required this.onDataReset});

  void _showSummary(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Ringkasan Trainer", style: TextStyle(color: Color(0xFF2A75BB), fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nama: ${data['nama'] ?? 'Ashyfa Ratu Balqis'}"),
            Text("NIM: ${data['nim'] ?? '241011700552'}"),
            Text("Lokasi: ${data['lokasi'] ?? '-'}"),
            Text("Status: ${data['profesi'] ?? '-'}"),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Tutup")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDE7),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 180, 
                  width: double.infinity, 
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFCB05), 
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: Center(
                    // AKSEN PETIR DI BACKGROUND
                    child: Icon(
                      Icons.bolt, 
                      size: 150, 
                      color: Colors.white.withOpacity(0.3),
                    ),
                  ),
                ),
                // FOTO PROFIL
                Positioned(
                  bottom: -50,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white, 
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 2,
                        )
                      ],
                    ),
                    padding: const EdgeInsets.all(5),
                    child: CircleAvatar(
                      radius: 55,
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage: const AssetImage('assets/profile.jpeg'),
                      onBackgroundImageError: (e, s) => const Icon(Icons.person, size: 50),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 70),

            // INFO NAMA & NIM
            InkWell(
              onTap: () => _showSummary(context),
              child: Column(
                children: [
                  Text(
                    data['nama']?.toString() ?? 'Ashyfa Ratu Balqis', 
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2A75BB))
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "NIM: ${data['nim']?.toString() ?? '241011700552'}", 
                    style: const TextStyle(fontSize: 16, color: Colors.grey, letterSpacing: 1.2)
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20), 
              child: Divider(thickness: 0.8),
            ),

            // LIST DATA
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  _tile(Icons.location_on_rounded, "Lokasi Asal", data['lokasi']?.toString()),
                  _tile(Icons.badge_rounded, "Profesi/Kelas", data['profesi']?.toString()),
                  _tile(Icons.email_rounded, "Email", data['email']?.toString()),
                  _tile(Icons.phone_android_rounded, "WhatsApp", data['hp']?.toString()),
                ],
              ),
            ),

            const SizedBox(height: 30),
            
            // TOMBOL RESET
            ElevatedButton(
              onPressed: onDataReset,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2A75BB), // Biru Pokemon biar kontras
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: const Text("Reset Data Trainer", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _tile(IconData icon, String label, String? value) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFFFFCB05).withOpacity(0.2),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: const Color(0xFF2A75BB), size: 20),
      ),
      title: Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.w500)),
      subtitle: Text(
        value == null || value.isEmpty || value == "null" ? '-' : value, 
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black87)
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 2),
    );
  }
}