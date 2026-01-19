import 'package:flutter/material.dart';
import '../models/book.dart';

class DetailScreen extends StatelessWidget {
  final Book book; final String role; final VoidCallback onBorrow;
  const DetailScreen({super.key, required this.book, required this.role, required this.onBorrow});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Isi Cerita")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.network(book.imageUrl, height: 250)),
            const SizedBox(height: 20),
            Text(book.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("Penulis: ${book.author}", style: const TextStyle(fontSize: 16, color: Colors.grey)),
            const Divider(height: 30),
            const Text("Cerita:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(book.content, style: const TextStyle(fontSize: 16, height: 1.5), textAlign: TextAlign.justify),
            const SizedBox(height: 40),
            if (role == "Member") 
              SizedBox(
                width: double.infinity, 
                height: 50, 
                child: ElevatedButton(
                  onPressed: book.stock > 0 ? onBorrow : null, 
                  child: Text(book.stock > 0 ? "PINJAM BUKU SEKARANG" : "STOK HABIS")
                )
              ),
          ],
        ),
      ),
    );
  }
}