import 'package:flutter/material.dart';
import 'form_input_page.dart';

class BerandaPage extends StatelessWidget {
  final Function(Map<String, dynamic>) onDataUpdated;
  const BerandaPage({super.key, required this.onDataUpdated});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.catching_pokemon, size: 100, color: Colors.red),
              const SizedBox(height: 30),
              _btnMenu(context, "Show Alert", Colors.grey, () => _showAlertDialog(context)),
              const SizedBox(height: 15),
              _btnMenu(context, "Input Trainer Data", const Color(0xFF2A75BB), () async {
                final result = await Navigator.push(context, MaterialPageRoute(builder: (ctx) => const FormInputPage()));
                if (result != null) onDataUpdated(result);
              }),
            ],
          ),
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
        style: ElevatedButton.styleFrom(backgroundColor: color, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
        child: Text(text, style: const TextStyle(color: Colors.white)),
      ),
    );
  }

  void _showAlertDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Info"),
        content: const Text("Aplikasi siap digunakan, Trainer!"),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("OK"))],
      ),
    );
  }
}