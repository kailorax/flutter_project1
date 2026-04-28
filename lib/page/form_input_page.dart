import 'package:flutter/material.dart';
import 'package:cherry_toast/cherry_toast.dart';
import 'package:cherry_toast/resources/arrays.dart';

class FormInputPage extends StatefulWidget {
  const FormInputPage({super.key});
  @override
  State<FormInputPage> createState() => _FormInputPageState();
}

class _FormInputPageState extends State<FormInputPage> {
  final nameCtrl = TextEditingController();
  final locCtrl = TextEditingController();
  final jobCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Project 1", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.person_add, size: 50, color: Colors.blue),
            const Text("Form Input Profil", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 25),
            _buildTextField(nameCtrl, "Nama Lengkap", Icons.person),
            _buildTextField(locCtrl, "Lokasi", Icons.location_on),
            _buildTextField(jobCtrl, "Profesi", Icons.work),
            _buildTextField(emailCtrl, "Email", Icons.email),
            _buildTextField(phoneCtrl, "No. HP", Icons.phone),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                onPressed: () {
                  // Munculkan Cherry Toast
                  CherryToast.success(
                    title: const Text("Berhasil", style: TextStyle(fontWeight: FontWeight.bold)),
                    description: const Text("Data kamu sudah disimpan!"),
                    animationType: AnimationType.fromTop,
                    autoDismiss: true,
                  ).show(context);

                  // Delay 1 detik lalu balik ke halaman utama membawa data
                  Future.delayed(const Duration(seconds: 1), () {
                    if (mounted) {
                      Navigator.pop(context, {
                        'nama': nameCtrl.text,
                        'lokasi': locCtrl.text,
                        'profesi': jobCtrl.text,
                        'email': emailCtrl.text,
                        'hp': phoneCtrl.text,
                      });
                    }
                  });
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: const Text("Simpan Data", style: TextStyle(color: Colors.white)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController ctrl, String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}