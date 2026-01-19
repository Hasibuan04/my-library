import 'package:flutter/material.dart';
import '../models/book.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Riwayat Pinjaman")),
      body: userHistoryBooks.isEmpty 
        ? const Center(child: Text("Belum ada riwayat")) 
        : ListView.builder(
            itemCount: userHistoryBooks.length,
            itemBuilder: (context, i) => ListTile(
              leading: const Icon(Icons.book),
              title: Text(userHistoryBooks[i].title),
              subtitle: const Text("Status: Dipinjam"),
            ),
          ),
    );
  }
}