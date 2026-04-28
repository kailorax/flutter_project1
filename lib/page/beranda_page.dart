import 'package:flutter/material.dart';
import 'package:flutter_application_1/page/form_input_page.dart';

class BerandaPage extends StatelessWidget {
  final Function(Map<String, dynamic>) onDataUpdated;
  const BerandaPage({super.key, required this.onDataUpdated});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Beranda", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Tombol Abu-abu
            _btnMenu(context, "Show Dialog", Colors.grey, () => _showAlertDialog(context)),
            const SizedBox(height: 15),
            // Tombol Biru
            _btnMenu(context, "Input Data", Colors.blue, () async {
              final result = await Navigator.push(context, MaterialPageRoute(builder: (ctx) => const FormInputPage()));
              if (result != null) onDataUpdated(result);
            }),
          ],
        ),
      ),
    );
  }

  Widget _btnMenu(BuildContext context, String text, Color color, VoidCallback action) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: action,
        style: ElevatedButton.styleFrom(backgroundColor: color, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        child: Text(text, style: const TextStyle(color: Colors.white)),
      ),
    );
  }

  void _showAlertDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("AlertDialog"),
        content: const Text("Ini AlertDialog"),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Tutup"))],
      ),
    );
  }
}