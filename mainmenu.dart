import 'dart:io';

import 'kendaraan.dart';
import 'mobil.dart';
import 'motor.dart';

void main() {
  List<Kendaraan> katalog = [];
  bool jalan = true;

  // MENU
  void menulistparkir() {
    print("=====================================");
    print("       --- Parkir Kendaraan ---      ");
    print("=====================================");
    print("1. Tambah Tarif Waktu Kendaraan");
    print("2. Pengecekan Tarif");
    print("3. Bayar Tarif");
    print("4. Selesai");
    print("=====================================");
    stdout.write("Pilih Menu (1/2/3/4) = ");
    int pilihmenu = int.parse(stdin.readLineSync()!);

    switch (pilihmenu) {
      case 1:
        print("--    IDENTIFIKASI KENDARAAN    --");
        print("==================================");
        print("1. Kendaraan Roda Empat (MOBIL)");
        print("2. Kendaraan Roda Dua (Motor)");
        print("==================================");
        stdout.write("Pilih Opsi Kendaraan (1/2) = ");
        int pilihopsikendaraan = int.parse(stdin.readLineSync()!);

        int? plat;
        String? namamerek;
        String? helm;
        String? cc;
        String? tipembl;
        int? jmlpintu;

        switch (pilihopsikendaraan) {
          case 1:
            print("Masukan Plat Nomor Kendaraan =");
            plat = int.parse(stdin.readLineSync()!);

            print("Masukan Nama Merek Kendaraan = ");
            namamerek = stdin.readLineSync();

            print("Masukan Tipe Mobil (angka) = ");
            tipembl = stdin.readLineSync();

            print("Masukan Jumlah Pintu Mobil = ");
            jmlpintu = int.parse(stdin.readLineSync()!);
            break;

          case 2:
            print("Masukan Plat Nomor Kendaraan =");
            plat = int.parse(stdin.readLineSync()!);

            print("Masukan Nama Merek Kendaraan = ");
            namamerek = stdin.readLineSync();

            print("Masukan Jenis Helm = ");
            helm = stdin.readLineSync();

            print("Masukan Kapasitas Motor = ");
            cc = stdin.readLineSync();
            break;
        }

        print("==================================");
        print("-- TAMBAH TARIF WAKTU KENDARAAN --");
        print("==================================");
        print("1. Tambah 1 Jam");
        print("2. Tambah 3 Jam");
        print("3. Tambah 5 Jam");
        print("==================================");
        stdout.write("Pilih Opsi (1/2/3) = ");
        int pilihopsi = int.parse(stdin.readLineSync()!);

        int jam = 1;
        if (pilihopsi == 2) {
          jam = 3;
        } else if (pilihopsi == 3) {
          jam = 5;
        }

        if (pilihopsikendaraan == 1) {
          var cekkendaraanmobil = mobil(
            platnomor: plat,
            jumlahpintupadamobil: jmlpintu,
            merk: namamerek,
            tipemobil : tipembl,
          );
          cekkendaraanmobil.setjammasuk = jam;
          katalog.add(cekkendaraanmobil);
          print(" -- INPUTAN BERHASIL MASUK");
        }

        if (pilihopsikendaraan == 2) {
          var cekkendaraanmotor = motor(
            platnomor: plat,
            Kapasitasmotor: cc,
            jenishelm: helm,
            merk: namamerek,
          );
          cekkendaraanmotor.setjammasuk = jam;
          katalog.add(cekkendaraanmotor);
          print(" -- INPUTAN BERHASIL MASUK");
        }
        break;

      case 2:
        if (katalog.isEmpty) {
          print(" Belom Tersedia Tarif Kendaraan");
        } else {
          print("===============================");
          print("    ---PENGECEKAN TARIF---     ");
          print("===============================");
          for (var cekkendaraan in katalog) {
            cekkendaraan.info();
            print("Biaya Parkir = ${cekkendaraan.hitungbiaya()}");
            print("-------------------------------");
          }
        }
        break;

      case 3:
        if (katalog.isEmpty) {
          print("Belum ada kendaraan yang perlu bayar.");
        } else {
          stdout.write("Masukan Plat Nomor Kendaraan yang Bayar = ");
          int platbayar = int.parse(stdin.readLineSync()!);
          bool ditemukan = false;

          for (int i = 0; i < katalog.length; i++) {
            if (katalog[i].platnomor == platbayar) {
              ditemukan = true;
              var total = katalog[i].hitungbiaya();
              print("Total yang harus dibayar = $total");
              stdout.write("Masukan Uang Pembayaran = ");
              int bayar = int.parse(stdin.readLineSync()!);

              if (bayar >= total) {
                print("Kembalian = ${bayar - total}");
                katalog.removeAt(i);
                print("Pembayaran berhasil, kendaraan keluar parkir.");
              } else {
                print("Uang pembayaran kurang!");
              }
              break;
            }
          }

          if (!ditemukan) {
            print("Plat nomor tidak ditemukan di katalog.");
          }
        }
        break;

      case 4:
        print("Terima kasih, program selesai.");
        jalan = false;
        break;
    }
  }

  // TAMPILKAN
  while (jalan) {
    menulistparkir();
  }
}