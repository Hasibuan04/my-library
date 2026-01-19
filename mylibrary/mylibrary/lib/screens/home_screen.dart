import 'package:flutter/material.dart';
import '../models/book.dart';
import 'detail_screen.dart';
import 'history_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  final String role;
  const HomeScreen({super.key, required this.role});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _activeCat = "Semua";
  String _query = "";

  @override
  Widget build(BuildContext context) {
    bool isAdmin = widget.role == "Admin";

    // Logika Filter & Search (Termasuk Filter Favorit)
    var filtered = masterBooks.where((b) {
      final matchesSearch = b.title.toLowerCase().contains(_query.toLowerCase());
      if (_activeCat == "Favorit") return b.isFavorite && matchesSearch;
      final matchesCat = _activeCat == "Semua" || b.category == _activeCat;
      return matchesSearch && matchesCat;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(isAdmin ? "Admin Dashboard" : "Library Member"),
        actions: [if (isAdmin) IconButton(icon: const Icon(Icons.assignment), onPressed: _showAdminReport)],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: isAdmin ? Colors.redAccent : Colors.indigo),
              accountName: Text(widget.role), accountEmail: Text("${widget.role.toLowerCase()}@lib.com"),
            ),
            if (!isAdmin) ListTile(leading: const Icon(Icons.history), title: const Text("Riwayat Pinjaman"), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const HistoryScreen()))),
            const Spacer(),
            ListTile(leading: const Icon(Icons.logout), title: const Text("Keluar"), onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen()))),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(hintText: "Cari judul buku...", prefixIcon: Icon(Icons.search), border: OutlineInputBorder()),
            ),
          ),
          SizedBox(
            height: 45,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: ["Semua", "Novel", "Edukasi", "Fantasi", "Sejarah", "Favorit"].map((cat) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: ChoiceChip(
                  label: Text(cat),
                  selected: _activeCat == cat,
                  onSelected: (v) => setState(() => _activeCat = cat),
                  selectedColor: Colors.indigo.withOpacity(0.2),
                ),
              )).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, i) {
                final b = filtered[i];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: Image.network(b.imageUrl, width: 40, fit: BoxFit.cover),
                    title: Text(b.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("Stok: ${b.stock}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // FITUR TOMBOL FAVORIT
                        if (!isAdmin)
                          IconButton(
                            icon: Icon(b.isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.red),
                            onPressed: () => setState(() => b.isFavorite = !b.isFavorite),
                          ),
                        if (isAdmin)
                          IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => setState(() => masterBooks.remove(b))),
                        const Icon(Icons.chevron_right),
                      ],
                    ),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(
                      book: b, role: widget.role, 
                      onBorrow: () { 
                        setState(() { 
                          b.stock--; 
                          userHistoryBooks.add(b); 
                          globalBorrowHistory.add({"user": widget.role, "book": b.title, "date": DateTime.now().toString().substring(0,16)});
                        }); 
                        Navigator.pop(context); 
                      },
                    ))),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showAdminReport() {
    showModalBottomSheet(context: context, builder: (context) => Container(
      padding: const EdgeInsets.all(20),
      child: ListView.builder(
        itemCount: globalBorrowHistory.length,
        itemBuilder: (context, i) => ListTile(
          title: Text(globalBorrowHistory[i]['book']!),
          subtitle: Text("Peminjam: ${globalBorrowHistory[i]['user']}"),
        ),
      ),
    ));
  }
}