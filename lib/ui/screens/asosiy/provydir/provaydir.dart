import 'package:flutter/cupertino.dart';

import '../../../../model/listlar/kitob.dart';
import '../../../../model/model.dart';

class AsosiyProvaydir extends ChangeNotifier {
  AsosiyProvaydir() {
    engYangiKitoblar();
    engYaxshiKitob();
    engTopKitoblar();
  }

  int _chipHolat = 0;

  int get chipHolat => _chipHolat;
  List<Kitob> topKitoblar = [];
  List<Kitob> engYaxshiTakliflart = [];
  List<Kitob> yangiKitoblar = [];


  void engYaxshiKitob() {
    engYaxshiTakliflart.clear();
    for (int i = 0; i < kitoblar.length; i++) {
      if (kitoblar[i].globalReyting > 4) {
        engYaxshiTakliflart.add(kitoblar[i]);
      }
    }
    notifyListeners();
  }

  void engYangiKitoblar() {
    yangiKitoblar.clear();
    for (int i = 0; i < kitoblar.length; i++) {
      Duration dateTime = DateTime.now().difference(kitoblar[i].yuklanganVaqti);
      int kun = dateTime.inDays;
      if (kun < 30) {
        yangiKitoblar.add(kitoblar[i]);
      }
    }
    notifyListeners();
  }

  String qolganVaqtniHisobla(int index) {

    if (index < 0 || index >= yangiKitoblar.length) {
      return "00 kun 00:00";
    }
    Duration farq =DateTime.now().difference(yangiKitoblar[index].yuklanganVaqti);
    int kunlar = farq.inDays;
    int soatlar = farq.inHours % 24;
    int minutlar = farq.inMinutes % 60;
    String k = kunlar.toString().padLeft(2, '0');
    String s = soatlar.toString().padLeft(2, '0');
    String m = minutlar.toString().padLeft(2, '0');
    return "$k kun $s:$m";
  }



  int yangiKitoblarUzunlig(List list) {
    if (list.length >= 4) {
      return 4;
    } else {
      return list.length;
    }
  }

  void engTopKitoblar() {
    topKitoblar.clear();
    int kun1 = 7;
    if (chipHolat == 0) {
      kun1 = 7;
    } else if (chipHolat == 1) {
      kun1 = 30;
    } else {
      kun1 = 365;
    }
    for (int i = 0; i < kitoblar.length; i++) {
      if (kitoblar[i].sotuvVaqtlari.isNotEmpty) {
        int soliganHoati = 0;
        for (int i = 0; i < kitoblar[i].sotuvVaqtlari.length; i++) {
          Duration dateTime = DateTime.now().difference(
            kitoblar[i].yuklanganVaqti,
          );
          int kun = dateTime.inDays;
          if (kun <= kun1) {
            soliganHoati += 1;
          }
        }
        if (soliganHoati >= 2) {
          topKitoblar.add(kitoblar[i]);
        }
      }
    }
    notifyListeners();
  }

  void chipniAlmashtir(int yangiIndeks) {
    _chipHolat = yangiIndeks;
    engTopKitoblar();
    notifyListeners();
  }
}
