import 'package:bookstore_app/model/listlar/tillar.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/model.dart';

class Tillar extends ChangeNotifier {
  int _holat = 0;

  int get holat => _holat;
  int? user_malumot = null;
  bool rechim = false;

  Tillar() {
    hotirdan_oqish();
    User_hoalti();
    kun_tun_o();
  }
  String selectedCity = 'UZB';
  void kun_tun_y(bool rechimtanlash) async {
    rechim = rechimtanlash;
    notifyListeners();
    final ozgarishni_saqlash = await SharedPreferences.getInstance();
    await ozgarishni_saqlash.setBool("kun tun rejim", rechimtanlash);
  }

  Future<void> kun_tun_o() async {
    final ozgarishni_saqlash = await SharedPreferences.getInstance();
    rechim = ozgarishni_saqlash.getBool("kun tun rejim") ?? false;
  }

  Future<void> hotirdan_oqish() async {
    final ozgarishni_saqlash = await SharedPreferences.getInstance();
    _holat = ozgarishni_saqlash.getInt("til ozgarish") ?? 0;
    if(_holat==0){
      selectedCity="UZB";
    }else if(_holat==1){
      selectedCity='ING';
    }else if(_holat==2){
      selectedCity='RU';
    }
  }

  void Ozgaragn_till(String holat) async {
    if(holat=="UZB"){
      _holat = 0;
      notifyListeners();
      final ozgarishni_saqlash = await SharedPreferences.getInstance();
      await ozgarishni_saqlash.setInt("til ozgarish", 0);
    }
    if(holat=="ING"){
      _holat = 1;
      notifyListeners();
      final ozgarishni_saqlash = await SharedPreferences.getInstance();
      await ozgarishni_saqlash.setInt("til ozgarish", 1);
    }
    if(holat=="RU"){
      _holat = 2;
      notifyListeners();
      final ozgarishni_saqlash = await SharedPreferences.getInstance();
      await ozgarishni_saqlash.setInt("til ozgarish",2);
    }

  }

  Future<void> User_hoalti() async {
    final user_holat = await SharedPreferences.getInstance();
    user_malumot = user_holat.getInt("user holat") ?? null;
    notifyListeners();
  }

  void Ozargan_User(int? yangiIndex) async {
    user_malumot = yangiIndex;
    notifyListeners();
    final user_holat = await SharedPreferences.getInstance();
    if (yangiIndex == null) {
      await user_holat.remove("user holat");
    } else {
      await user_holat.setInt("user holat", yangiIndex!);
    }
  }

  String Holat(int index) {
    if (holat == 0) {
      return tillar[index].ozbekcha;
    } else if (holat == 1) {
      return tillar[index].ingilzch;
    } else {
      return tillar[index].ruscha;
    }
  }

  String tarjima(Koptill koptillObekt) {
    if (holat == 0) {
      return koptillObekt.ozbekcha;
    } else if (holat == 1) {
      return koptillObekt.ingilzch;
    } else {
      return koptillObekt.ruscha;
    }
  }

  int chip_holat = 0;

  void chip_holathoat(int chip) {
    chip_holat = chip;
    notifyListeners();
  }

  bool tahrilash = false;



  void tahrilang(bool ozgarish) {
    tahrilash=ozgarish;
    notifyListeners();
  }

}
