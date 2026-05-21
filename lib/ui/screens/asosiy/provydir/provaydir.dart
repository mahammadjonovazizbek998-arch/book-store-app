import 'package:bookstore_app/provaydir/till.dart';
import 'package:flutter/cupertino.dart';
import '../../../../model/model.dart';

class AsosiyProvaydir extends ChangeNotifier {
  Tillar? _tillar;
  void updateTillar(Tillar yangiTillar){
    _tillar=yangiTillar;

    if (_tillar != null && _tillar!.kitoblar.isNotEmpty&& _tillar!.isLibrary==false) {
    engYangiKitoblar();
    engYaxshiKitob();
    engTopKitoblar();
    }
  }

  int _chipHolat = 0;
  int get chipHolat => _chipHolat;
  List<Kitob> topKitoblar = [];
  List<Kitob> engYaxshiTakliflart = [];
  List<Kitob> yangiKitoblar = [];
  void engYaxshiKitob() {
    engYaxshiTakliflart.clear();
    for (int i = 0; i < _tillar!.kitoblar.length; i++) {
      if (_tillar!.kitoblar[i].globalReyting > 4) {
        engYaxshiTakliflart.add(_tillar!.kitoblar[i]);
      }
    }
    notifyListeners();
  }

  void engYangiKitoblar() {
    yangiKitoblar.clear();
    for (int i = 0; i < _tillar!.kitoblar.length; i++) {
      Duration dateTime = DateTime.now().difference(_tillar!.kitoblar[i].yuklanganVaqti);
      int kun = dateTime.inDays;
      if (kun < 30) {
        yangiKitoblar.add(_tillar!.kitoblar[i]);
      }
    }
    notifyListeners();
  }

  String qolganVaqtniHisobla(int index) {
    if (index < 0 || index >= yangiKitoblar.length) {
      return "00 kun 00:00";
    }
    Duration farq =yangiKitoblar[index].yuklanganVaqti.difference(DateTime.now());
    if(farq.isNegative){
      return "00 kun 00:00";
    }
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
    if (chipHolat == 0) kun1 = 7;
   if (chipHolat == 1) kun1 = 30;
    if (chipHolat == 2) kun1 = 365;
    for (var holat in _tillar!.kitoblar) {
      if (holat.sotuvVaqtlari.isNotEmpty) {
        int soliganHoati = 0;
        for (var vaqt in holat.sotuvVaqtlari) {
          Duration dateTime = DateTime.now().difference(
           vaqt,
          );
          int kun = dateTime.inDays;
          if (kun <= kun1) {
            soliganHoati += 1;
          }
        }
        if (soliganHoati >= 2) {
          topKitoblar.add(holat);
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
