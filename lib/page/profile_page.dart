import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final Map<String, dynamic> data;
  final VoidCallback onDataReset;

  const ProfilePage({super.key, required this.data, required this.onDataReset});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Image (DO SOMETHING GREAT)
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 180, 
                  width: double.infinity, 
                  color: Colors.black,
                  child: const Center(
                    child: Text(
                      "DO SOMETHING GREAT", 
                      style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)
                    )
                  ),
                ),
                Positioned(
                  bottom: -45,
                  child: Container(
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    padding: const EdgeInsets.all(4),
                    child: const CircleAvatar(
                      radius: 50, 
                      backgroundColor: Colors.blue,
                      child: Icon(Icons.person, size: 50, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 55),

            // Nama & Info Singkat (Bisa diklik untuk Detail)
            InkWell(
              onTap: () => _showPopUp(context),
              borderRadius: BorderRadius.circular(10),
              child: Column(
                children: [
                  Text(
                    data['nama'] ?? '-', 
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)
                  ),
                  Text(
                    data['lokasi'] ?? '-', 
                    style: const TextStyle(color: Colors.grey, fontSize: 16)
                  ),
                  Text(
                    data['profesi'] ?? '-', 
                    style: const TextStyle(color: Colors.blue, fontSize: 14)
                  ),
                ],
              ),
            ),
            
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15), 
              child: Divider()
            ),

            // List Informasi Pribadi ala Jack Ow Len
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Informasi Pribadi", 
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                  ),
                  const SizedBox(height: 10),
                  _tile(Icons.person, "Nama Lengkap", data['nama']),
                  _tile(Icons.location_on, "Lokasi", data['lokasi']),
                  // INI YANG TADI KETINGGALAN: Bagian Pekerjaan/Profesi
                  _tile(Icons.work, "Pekerjaan", data['profesi']), 
                  _tile(Icons.email, "Email", data['email']),
                  _tile(Icons.phone, "No. HP", data['hp']),
                ],
              ),
            ),

            const SizedBox(height: 30),
            
            // Tombol Hapus Data
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onDataReset, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: const StadiumBorder()
                  ), 
                  child: const Text("Hapus Data", style: TextStyle(color: Colors.white)),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Widget Helper untuk List Info (Card Look ala ListTile)
  Widget _tile(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      subtitle: Text(
        value == null || value.isEmpty ? '-' : value, 
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)
      ),
      contentPadding: EdgeInsets.zero,
    );
  }

  void _showPopUp(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Text("Detail Lengkap"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nama: ${data['nama']}"),
            Text("Lokasi: ${data['lokasi']}"),
            Text("Profesi: ${data['profesi']}"),
            Text("Email: ${data['email']}"),
            Text("No HP: ${data['hp']}"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx), 
            child: const Text("Tutup")
          )
        ],
      ),
    );
  }
}