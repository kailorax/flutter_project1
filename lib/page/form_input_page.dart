import 'package:flutter/material.dart';
import 'package:cherry_toast/cherry_toast.dart';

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
      appBar: AppBar(title: const Text("Register Trainer"), backgroundColor: const Color(0xFFFFCB05)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildTextField(nameCtrl, "Nama Lengkap", Icons.person),
            _buildTextField(locCtrl, "Lokasi", Icons.location_on),
            _buildTextField(jobCtrl, "Profesi", Icons.work),
            _buildTextField(emailCtrl, "Email", Icons.email),
            _buildTextField(phoneCtrl, "No. HP", Icons.phone),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  CherryToast.success(title: const Text("Berhasil"), description: const Text("Data Trainer Disimpan")).show(context);
                  Future.delayed(const Duration(seconds: 1), () => Navigator.pop(context, {'nama': nameCtrl.text, 'lokasi': locCtrl.text, 'profesi': jobCtrl.text, 'email': emailCtrl.text, 'hp': phoneCtrl.text}));
                },
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2A75BB)),
                child: const Text("Save Data", style: TextStyle(color: Colors.white)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController ctrl, String label, IconData icon) {
    return Padding(padding: const EdgeInsets.only(bottom: 15), child: TextField(controller: ctrl, decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon), border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)))));
  }
}