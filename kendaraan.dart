class Kendaraan {
  int?    platnomor;
  String? merk;
  int? _jammasuk =  0;

  Kendaraan({this.platnomor,this.merk});

  get getjammasuk{
    return _jammasuk;
  }

  set setjammasuk(inijammasuknya){
    if(inijammasuknya >= 0){
        _jammasuk = inijammasuknya;
    }
  }
  @override
  info(){
    print(platnomor);
    print(merk);
    print(getjammasuk);
  }

  @override
  hitungbiaya(){
    var tarifparkir = 5000;
    var totalbiaya = 0;
    if(getjammasuk<= 1){
      totalbiaya = totalbiaya + tarifparkir;
    }else if(getjammasuk > 1){
      totalbiaya = totalbiaya + tarifparkir;
    }else{
      print("Biaya Anda Masuk!!");
    }
    return totalbiaya;
  }
}