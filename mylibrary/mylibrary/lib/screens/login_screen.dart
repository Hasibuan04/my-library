import 'package:flutter/material.dart';
import '../models/book.dart';
import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _u = TextEditingController();
  final _p = TextEditingController();

  void _login() {
    var user = registeredUsers.any((element) => element['user'] == _u.text && element['pass'] == _p.text);
    if (user) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(role: _u.text == "admin" ? "Admin" : "Member")));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("User tidak ditemukan!")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.auto_stories, size: 70, color: Colors.indigo),
            const Text("MyLibrary", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            TextField(controller: _u, decoration: const InputDecoration(labelText: "Username")),
            TextField(controller: _p, obscureText: true, decoration: const InputDecoration(labelText: "Password")),
            const SizedBox(height: 20),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _login, child: const Text("LOGIN"))),
            TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterScreen())), child: const Text("Belum punya akun? Daftar"))
          ],
        ),
      ),
    );
  }
}