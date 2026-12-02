import 'kendaraan.dart';

 class motor extends Kendaraan{
  String? jenishelm;
  String? Kapasitasmotor;

  motor({this.jenishelm,this.Kapasitasmotor,super.platnomor,super.merk});

  @override
  inijenishelm(){
    print("Jenis Helm = $jenishelm");
  }

  @override
  kapisitasmesin(){
    print("Kapasitasmotor = $Kapasitasmotor");
  }

  @override
  cetak(){
    inijenishelm();
    kapisitasmesin();
  }
}