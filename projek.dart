import 'dart:io';

class Guru {
  String nama;
  String jamDatang;

  Guru(this.nama, this.jamDatang);
}

// logika priority queue
class LayananAntrean {
  List<Guru> databaseGuru;

  LayananAntrean(this.databaseGuru);

  // fungsi untuk input data guru menggunakan
  void tambahGuru() { 
    print("\n --- Registrasi Guru Baru ---");
    stdout.write("Nama Guru: ");
    String nama = stdin.readLineSync() ?? "Tanpa Nama";

    stdout.write("Jam Datang (format 24 jam, misal 07.30 / 09.15): ");
    String jam = stdin.readLineSync() ?? "07.00";

    databaseGuru.add(Guru(nama, jam));
    print("Data $nama berhasil disimpan ke sistem!");
  }

  // funsi untuk priority queue (membongkar tumpukan LIFO berkas fisik)
  void layananSMPGlenmore() {
    print("\n--- Layanan SMP (Priority Queue)");

    if (databaseGuru.isEmpty) {
      print("Tidak ada antrean berkas fisik di SMP.");
      return;
    }
    databaseGuru.sort((a, b) => a.jamDatang.compareTo(b.jamDatang));

    print("Berkas ditata ulang! Urutan pemanggilan berkas berdasarkan jam hadir:");
    for (int i = 0; i < databaseGuru.length; i++) {
      print("${i + 1}. Map ${databaseGuru[i].nama} (Hadir Jam ${databaseGuru[i].jamDatang} WIB)");
    }
    print("------------------------------");
    print("[SOLUSI AKHIR] Protes selesai! Guru dipanggil adil sesuai waktu kedatangan");
  }


  // fungsi Queue FIFO (Di dispendik)
  void layananDispendik() {
    print("\n--- SIMULASI ANTREAN LANGSUNG DI DISPENDIK (Queue - FIFO) ---");
    print("(Khusus Guru yang tidak bisa join Zoom dan membawa berkas baru)");

    if (databaseGuru.isEmpty) {
      print("Kondisi ruang tunggu loket Dsipendik sedang kosong.");
      return;
    }

    print("Proses Pemanggilan Antrean Loket (Sesuai urutan tiba):");

    while (databaseGuru.isNotEmpty) {

      Guru dipanggil = databaseGuru.removeAt(0);
      print("[LOKET DISPENDIK] Nomor urut beriktnya: ${dipanggil.nama}. Silahkan maju ke meja petugas.");
    }
    print("Semua antrean di loket Dispendik selesai dilayani.");
  }

  // fungsi searching
  void fiturSearching() {
    print("\n--- FITUR CARI DATA GURU ---");
    stdout.write("Masukkan nama guru yang dicari: ");
    String cari = stdin.readLineSync()?.toLowerCase() ?? "";

    bool ditemukan = false; //apakah dt guru yg dicari ketemu?
    for (var guru in databaseGuru) {
      if (guru.nama.toLowerCase().contains(cari)) { //menyisir data. contains = kata kunci
        print("\n[DATA DITEMUKAN]");
        print("Nama         : ${guru.nama}");
        print("Jam Hadir    : ${guru.jamDatang} WIB");
        ditemukan = true; //ketika data benar cocok
        break; //menghentikan paksa perulangan
      }
    }
    if (!ditemukan) {
      print("Maaf, data guru dengan nama '$cari' tidak ada di sistem");
    }
  }
}

class MenuUtama {
  LayananAntrean layanan;

  MenuUtama(this.layanan);

  void jalankan() {
    while (true) {
    print("\n--------------------------------------");
    print("      SISTEM ATREAN BERKAS TPP        ");
    print("--------------------------------------");
    print("[1] Registrasi / Tambah Data Guru");
    print("[2] Urutkan Antrean Berkas Fisik (Priority Queue - Skenario SMP)");
    print("[3] Jalankan Antrean Langsung (Queue FIFO - Layanan Dispendik)");
    print("[4] Cari Status Guru (searching)");
    print("[5] Keluar Aplikasi");
    stdout.write("Pilih Menu (1-5): ");
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1' :
        layanan.tambahGuru();
        break;
      case '2' :
        layanan.layananSMPGlenmore();
        break;
      case '3' :
        layanan.layananDispendik();
        break;
      case '4' :
        layanan.fiturSearching();
        break;
      case '5' :
        print("\n Terima kasih! Bismillah UAS skor tinggi");
        exit(0);
      default:
        print("\n Pilihan tidak valid. Coba pilih 1 - 5 ya.");
      }
    }
  }
}

void main() {
  List<Guru> databaseGuru = [
  Guru("Bu Win", "07.00"),
  Guru("Pak Ady", "07.10"),
  Guru("Pak Winata", "08.43"),
  Guru("Bu Dya", "09.00"),
];

LayananAntrean layanan = LayananAntrean(databaseGuru);

MenuUtama app = MenuUtama(layanan);
app.jalankan();
}