import 'dart:io';

// BAGIAN 1: CLASS & OBJECT
class Mahasiswa {
  int id;
  String nama;
  String jurusan;
  int angkatan;

  Mahasiswa({
    required this.id,
    required this.nama,
    required this.jurusan,
    required this.angkatan,
  });

  // BAGIAN 3: MAP (Convert Object -> Map)
  Map<String, dynamic> toMap() {
    return {'id': id, 'nama': nama, 'jurusan': jurusan, 'angkatan': angkatan};
  }

  // BAGIAN 3: MAP (Convert Map -> Object)
  factory Mahasiswa.fromMap(Map<String, dynamic> map) {
    return Mahasiswa(
      id: map['id'],
      nama: map['nama'],
      jurusan: map['jurusan'],
      angkatan: map['angkatan'],
    );
  }
}

// BAGIAN 4: SIMULASI DATABASE MENGGUNAKAN LIST
List<Map<String, dynamic>> database = [];

//MENU CRUD
void main() {
  while (true) {
    print("\n===============================");
    print("   MENU MANAJEMEN MAHASISWA   ");
    print("===============================");
    print("1. Tambah Mahasiswa (Create)");
    print("2. Tampilkan Semua Data (Read)");
    print("3. Update Mahasiswa (Update)");
    print("4. Hapus Mahasiswa (Delete)");
    print("5. Keluar");
    stdout.write("Pilih Menu (1-5): ");

    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        // FITUR: TAMBAH DATA
        print("\n--- Tambah Mahasiswa ---");
        stdout.write("ID: ");
        int id = int.parse(stdin.readLineSync()!);
        stdout.write("Nama: ");
        String nama = stdin.readLineSync()!;
        stdout.write("Jurusan: ");
        String jurusan = stdin.readLineSync()!;
        stdout.write("Angkatan: ");
        int angkatan = int.parse(stdin.readLineSync()!);

        Mahasiswa mhsBaru = Mahasiswa(
          id: id,
          nama: nama,
          jurusan: jurusan,
          angkatan: angkatan,
        );
        database.add(mhsBaru.toMap());
        print("=> Data berhasil ditambahkan ke List!");
        break;

      case '2':
        // FITUR: TAMPILKAN DATA
        print("\n--- Daftar Mahasiswa (Database) ---");
        if (database.isEmpty) {
          print("Database masih kosong.");
        } else {
          // Mengubah setiap Map di List kembali menjadi Object untuk ditampilkan
          List<Mahasiswa> daftar = database
              .map((m) => Mahasiswa.fromMap(m))
              .toList();
          for (var mhs in daftar) {
            print(
              "ID: ${mhs.id} | Nama: ${mhs.nama} | Jurusan: ${mhs.jurusan} | Angkatan: ${mhs.angkatan}",
            );
          }
        }
        break;

      case '3':
        // FITUR: UPDATE DATA
        stdout.write("\nMasukkan ID mahasiswa yang ingin di-update: ");
        int idCari = int.parse(stdin.readLineSync()!);
        bool ketemu = false;

        for (int i = 0; i < database.length; i++) {
          if (database[i]['id'] == idCari) {
            print("Data ditemukan. Masukkan data baru:");
            stdout.write("Nama Baru: ");
            String nBaru = stdin.readLineSync()!;
            stdout.write("Jurusan Baru: ");
            String jBaru = stdin.readLineSync()!;
            stdout.write("Angkatan Baru: ");
            int aBaru = int.parse(stdin.readLineSync()!);

            Mahasiswa mhsUpdate = Mahasiswa(
              id: idCari,
              nama: nBaru,
              jurusan: jBaru,
              angkatan: aBaru,
            );
            database[i] = mhsUpdate.toMap();
            ketemu = true;
            print("=> Data berhasil diperbarui!");
            break;
          }
        }
        if (!ketemu) print("ID tidak ditemukan.");
        break;

      case '4':
        // FITUR: HAPUS DATA
        stdout.write("\nMasukkan ID mahasiswa yang ingin dihapus: ");
        int idHapus = int.parse(stdin.readLineSync()!);
        int jumlahAwal = database.length;

        database.removeWhere((m) => m['id'] == idHapus);

        if (database.length < jumlahAwal) {
          print("=> Mahasiswa dengan ID $idHapus berhasil dihapus.");
        } else {
          print("ID tidak ditemukan.");
        }
        break;

      case '5':
        print("Terima kasih! Program selesai.");
        exit(0);

      default:
        print("Pilihan tidak valid.");
    }
  }
}
