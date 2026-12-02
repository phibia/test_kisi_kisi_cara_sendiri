import 'kendaraan.dart';

 class mobil extends Kendaraan{

  // String? jenishelm;
  String? tipemobil;
  int? jumlahpintupadamobil;

  mobil({this.tipemobil,this.jumlahpintupadamobil,super.platnomor,super.merk});

  @override
  tipemobilnya(){
    print("Tipe Mobil = $tipemobil");
  }

  @override
  jumlahpintu(){
    print("Jumlah Pintu Mobil = $jumlahpintupadamobil");
  }

  @override
  info(){
    tipemobilnya();
    jumlahpintu();
  }
}