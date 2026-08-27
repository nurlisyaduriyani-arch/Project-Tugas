void main() {
  var mahasiswa = [
    {'nama': 'Budi', 'nilai': [85, 90, 78, 92, 88], 'absensi': 2},
    {'nama': 'Siti', 'nilai': [55, 60, 58, 62, 45], 'absensi': 5},
    {'nama': 'Ahmad', 'nilai': [92, 88, 95, 90, 93], 'absensi': 1},
    {'nama': 'Dewi', 'nilai': [70, 75, 80, 68, 72], 'absensi': 3},
    {'nama': 'Rizki', 'nilai': [40, 50, 45, 55, 48], 'absensi': 4},
  ];

  print('=== LAPORAN NILAI MAHASISWA ===\n');
  List<double> semuaRata = [];

  for (var m in mahasiswa) {
    double rata = hitungRataRata(m['nilai'] as List<int>);
    semuaRata.add(rata);
    print('Nama      : ${m['nama']}');
    print('Nilai     : ${m['nilai']}');
    print('Rata-rata : ${rata.toStringAsFixed(1)}');
    print('Grade     : ${konversiGrade(rata)}');
    print('Status    : ${cekKelulusan(rata, m['absensi'] as int) ? "LULUS" : "TIDAK LULUS"}\n');
  }

  print('=== STATISTIK KELAS ===');
  print('Nilai Tertinggi : ${semuaRata.reduce((a, b) => a > b ? a : b).toStringAsFixed(1)}');
  print('Nilai Terendah  : ${semuaRata.reduce((a, b) => a < b ? a : b).toStringAsFixed(1)}');
  print('Rata-rata Kelas : ${(semuaRata.reduce((a, b) => a + b) / semuaRata.length).toStringAsFixed(1)}');
}

// Fungsi hitung rata-rata
double hitungRataRata(List<int> nilai) {
  return nilai.reduce((a, b) => a + b) / nilai.length;
}

// Fungsi konversi grade
String konversiGrade(double r) {
  if (r >= 85) return 'A';
  if (r >= 70) return 'B';
  if (r >= 55) return 'C';
  if (r >= 40) return 'D';
  return 'E';
}

// Fungsi cek kelulusan
bool cekKelulusan(double rataRata, int absensi) {
  return rataRata >= 60 && absensi <= 3;
}