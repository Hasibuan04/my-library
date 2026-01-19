import 'package:flutter/material.dart';
import '../models/book.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _uController = TextEditingController();
  final _pController = TextEditingController();

  void _doRegister() {
    if (_uController.text.isNotEmpty && _pController.text.isNotEmpty) {
      registeredUsers.add({"user": _uController.text.toLowerCase(), "pass": _pController.text});
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Daftar Berhasil!")));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Register Member")),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            TextField(controller: _uController, decoration: const InputDecoration(labelText: "Username Baru")),
            TextField(controller: _pController, obscureText: true, decoration: const InputDecoration(labelText: "Password Baru")),
            const SizedBox(height: 30),
            ElevatedButton(onPressed: _doRegister, child: const Text("DAFTAR SEKARANG")),
          ],
        ),
      ),
    );
  }
}