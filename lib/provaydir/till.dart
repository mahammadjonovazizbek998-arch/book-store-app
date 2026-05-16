import 'package:bookstore_app/model/listlar/tillar.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/model.dart';


class Tillar extends ChangeNotifier {
  int _holat = 0;

  int get holat => _holat;
  int? _userMalumot;
  int? get userMalumot=>_userMalumot;
  bool rechim = false;
  int _chipHolat = 0;
  int get chipHolat=>_chipHolat;
  bool _tahrilash = false;
  bool get tahrilash=>_tahrilash;
  SharedPreferences? _prefs;
  String selectedCity = 'UZB';

  Tillar() {
    _initPrefs();
  }
  Future<void>_initPrefs()async{
    _prefs=await SharedPreferences.getInstance();
    await hotirdanOqish();
    await userHoalti();
    await kunTunO();
    notifyListeners();
  }
  void kunTunY(bool rechimtanlash) async {
    rechim = rechimtanlash;
    notifyListeners();
    await _prefs?.setBool("kun tun rejim", rechimtanlash);
  }
  Future<void> kunTunO() async {
    rechim =_prefs?.getBool("kun tun rejim") ?? false;
  }
  Future<void> hotirdanOqish() async {
    _holat = _prefs?.getInt("til ozgarish") ?? 0;
    if(_holat==0){
      selectedCity="UZB";
    }else if(_holat==1){
      selectedCity='ING';
    }else if(_holat==2){
      selectedCity='RU';
    }
  }
  void ozgaragnTill(String holat) async {
    if(holat=="UZB"){
      _holat = 0;
      notifyListeners();
      await _prefs?.setInt("til ozgarish", 0);
    }
    if(holat=="ING"){
      _holat = 1;
      notifyListeners();
      await _prefs?.setInt("til ozgarish", 1);
    }
    if(holat=="RU"){
      _holat = 2;
      notifyListeners();
      await _prefs?.setInt("til ozgarish",2);
    }

  }
  Future<void> userHoalti() async {
    _userMalumot = _prefs?.getInt("user holat") ;
    notifyListeners();
  }
  Future<void> ozarganUser(int? yangiIndex) async {
    if (yangiIndex == null) {
      await _prefs?.remove("user holat");
    } else {
      await _prefs?.setInt("user holat", yangiIndex);
    }
    _userMalumot = yangiIndex;

  }
  String holatAniqlash(int index) {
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
  void chipHolatOzgartir(int chip) {
    _chipHolat = chip;
    notifyListeners();
  }
  void tahrilangOzgatir(bool ozgarish) {
    _tahrilash=ozgarish;
    notifyListeners();
  }

}
