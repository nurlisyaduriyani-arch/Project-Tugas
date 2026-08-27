import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Katalog Buku', home: const KatalogBuku());
  }
}

class KatalogBuku extends StatefulWidget {
  const KatalogBuku({super.key});
  @override
  State<KatalogBuku> createState() => _KatalogBukuState();
}

class _KatalogBukuState extends State<KatalogBuku> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<Map<String, dynamic>> _bukuList = [
    {
      'judul': 'Laskar Pelangi',
      'pengarang': 'Andrea Hirata',
      'tahunTerbit': 2005,
      'rating': 4.8,
      'tersedia': true,
      'genre': 'Fiksi',
    },
    {
      'judul': 'Harry Potter',
      'pengarang': 'J.K. Rowling',
      'tahunTerbit': 1997,
      'rating': 4.9,
      'tersedia': false,
      'genre': 'Fantasi',
    },
    {
      'judul': 'Dilan 1990',
      'pengarang': 'Pidi Baiq',
      'tahunTerbit': 2014,
      'rating': 4.2,
      'tersedia': true,
      'genre': 'Romansa',
    },
    {
      'judul': 'Atomic Habits',
      'pengarang': 'James Clear',
      'tahunTerbit': 2018,
      'rating': 4.7,
      'tersedia': true,
      'genre': 'Self-Help',
    },
    {
      'judul': 'Filosofi Teras',
      'pengarang': 'Henry Manampiring',
      'tahunTerbit': 2018,
      'rating': 4.6,
      'tersedia': false,
      'genre': 'Self-Help',
    },
    {
      'judul': 'Negeri 5 Menara',
      'pengarang': 'Ahmad Fuadi',
      'tahunTerbit': 2009,
      'rating': 3.8,
      'tersedia': true,
      'genre': 'Fiksi',
    },
  ];

  String kategoriRating(double rating) {
    if (rating >= 4.5)
      return 'Sangat Baik';
    else if (rating >= 3.5)
      return 'Baik';
    else
      return 'Cukup';
  }

  Set<String> get genreUnik =>
      _bukuList.map((b) => b['genre'] as String).toSet();

  List<Map<String, dynamic>> get bukuFiltered {
    if (_searchQuery.isEmpty) return _bukuList;
    return _bukuList.where((b) {
      final q = _searchQuery.toLowerCase();
      return b['judul'].toString().toLowerCase().contains(q) ||
          b['pengarang'].toString().toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Katalog Buku')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Wrap(
              spacing: 8,
              children: genreUnik.map((g) => Chip(label: Text(g))).toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: 'Cari...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => _searchQuery = v),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: bukuFiltered.length,
              itemBuilder: (context, index) {
                final buku = bukuFiltered[index];
                return Card(
                  color: buku['tersedia'] ? Colors.red[100] : Colors.green[100],
                  child: ListTile(
                    title: Text(
                      buku['judul'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'Rating: ${buku['rating']} (${kategoriRating(buku['rating'])})',
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailBuku(buku: buku),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class DetailBuku extends StatefulWidget {
  final Map<String, dynamic> buku;
  const DetailBuku({super.key, required this.buku});
  @override
  State<DetailBuku> createState() => _DetailBukuState();
}

class _DetailBukuState extends State<DetailBuku> {
  String? catatanPeminjam;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.buku['judul'])),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pengarang: ${widget.buku['pengarang']}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Tahun: ${widget.buku['tahunTerbit']}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Catatan: ${catatanPeminjam ?? "(Tidak ada catatan)"}',
              style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () =>
                  setState(() => catatanPeminjam = "Buku ini sedang dibaca."),
              child: const Text('Tambah Catatan'),
            ),
          ],
        ),
      ),
    );
  }
}
