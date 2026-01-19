class Book {
  String title, author, synopsis, content, category, imageUrl;
  int stock;
  bool isFavorite;

  Book({
    required this.title, required this.author, required this.synopsis,
    required this.content, required this.category, required this.stock,
    required this.imageUrl, this.isFavorite = false,
  });
}

// Simulasi Database Global
List<Map<String, String>> globalBorrowHistory = []; 
List<Book> userHistoryBooks = []; 
List<Map<String, String>> registeredUsers = [
  {"user": "admin", "pass": "admin123"},
  {"user": "member", "pass": "member123"},
];

// KOLEKSI 10 BUKU LENGKAP
List<Book> masterBooks = [
  Book(title: "Laskar Pelangi", author: "Andrea Hirata", category: "Novel", stock: 10, synopsis: "Mimpi anak Belitung.", content: "Di sebuah desa terpencil di Belitung, sekolah Muhammadiyah yang nyaris roboh menjadi saksi bisu perjuangan sepuluh anak luar biasa. Mereka membuktikan bahwa kemiskinan bukan penghalang mimpi.", imageUrl: "https://picsum.photos/seed/laskar/200"),
  Book(title: "Atomic Habits", author: "James Clear", category: "Edukasi", stock: 15, synopsis: "Perubahan kecil.", content: "James Clear menjelaskan bahwa perubahan besar dalam hidup tidak datang dari lompatan raksasa, melainkan dari akumulasi kebiasaan kecil (atomic habits) yang dilakukan secara konsisten.", imageUrl: "https://picsum.photos/seed/atomic/200"),
  Book(title: "Bumi", author: "Tere Liye", category: "Fantasi", stock: 5, synopsis: "Dunia Paralel.", content: "Raib adalah remaja berusia 15 tahun yang bisa menghilang hanya dengan menutup wajahnya. Bersama Seli dan Ali, mereka terseret ke dunia paralel yang menakjubkan.", imageUrl: "https://picsum.photos/seed/bumi/200"),
  Book(title: "Sapiens", author: "Yuval Noah Harari", category: "Sejarah", stock: 7, synopsis: "Sejarah manusia.", content: "Buku ini mengeksplorasi sejarah umat manusia dari Zaman Batu hingga abad ke-21. Menjelaskan bagaimana Revolusi Kognitif dan Pertanian membentuk peradaban.", imageUrl: "https://picsum.photos/seed/sapiens/200"),
  Book(title: "Filosofi Teras", author: "Henry Manampiring", category: "Edukasi", stock: 12, synopsis: "Stoisisme.", content: "Memperkenalkan ajaran Stoisisme kuno yang membantu kita mengatasi emosi negatif dan menjadi lebih tangguh dalam menghadapi tantangan kehidupan modern.", imageUrl: "https://picsum.photos/seed/teras/200"),
  Book(title: "Harry Potter", author: "J.K. Rowling", category: "Fantasi", stock: 4, synopsis: "Bocah penyihir.", content: "Harry Potter mengetahui bahwa dia adalah penyihir di ulang tahunnya yang ke-11. Ia pergi ke Hogwarts dan menemukan teman sejati serta menghadapi kegelapan.", imageUrl: "https://picsum.photos/seed/hp/200"),
  Book(title: "Negeri 5 Menara", author: "A. Fuadi", category: "Novel", stock: 8, synopsis: "Man Jadda Wajada.", content: "Alif dan kawan-kawannya di Pondok Madani memegang prinsip 'Man Jadda Wajada'. Mereka bermimpi menaklukkan dunia dimulai dari bawah menara masjid.", imageUrl: "https://picsum.photos/seed/menara/200"),
  Book(title: "Steve Jobs", author: "Walter Isaacson", category: "Sejarah", stock: 3, synopsis: "Biografi Apple.", content: "Kisah tentang inovasi, kepemimpinan, dan perfeksionisme pendiri Apple yang merevolusi dunia teknologi, musik, dan film selamanya.", imageUrl: "https://picsum.photos/seed/jobs/200"),
  Book(title: "Cantik Itu Luka", author: "Eka Kurniawan", category: "Novel", stock: 6, synopsis: "Mitos & Sejarah.", content: "Berlatar di kota imajiner Halimunda, novel ini berkisah tentang Dewi Ayu dan sejarah tragis masa lalu yang bercampur dengan mitos lokal.", imageUrl: "https://picsum.photos/seed/cantik/200"),
  Book(title: "Think and Grow Rich", author: "Napoleon Hill", category: "Edukasi", stock: 20, synopsis: "Prinsip Sukses.", content: "Napoleon Hill merangkum 13 prinsip sukses. Mengajarkan bahwa kesuksesan finansial dimulai dari hasrat yang kuat dan pola pikir yang benar.", imageUrl: "https://picsum.photos/seed/rich/200"),
];