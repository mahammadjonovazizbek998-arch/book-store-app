import 'package:bookstore_app/provaydir/till.dart';
import 'package:flutter/cupertino.dart';
import '../../../../model/listlar/kitob.dart';
import '../../../../model/listlar/kkitob.dart';
import '../../../../model/model.dart';

class Asosiy_Provaydir extends ChangeNotifier {
  Asosiy_Provaydir() {
    Eng_Yaxshi_kitob();
    Eng_Yangi_Kitoblar();
    Eng_Top_Kitoblar();
  }

  int chip_holat = 0;
  List<Kitob> Top_kitoblar = [];
  List<Kitob> Eng_Yaxshi_Takliflart = [];
  List<Kitob> Yangi_Kitoblar = [];

  void Eng_Yaxshi_kitob() {
    Eng_Yaxshi_Takliflart.clear();
    for (int i = 0; i < kitoblar.length; i++) {
      if (kitoblar[i].global_reyting > 4) {
        Eng_Yaxshi_Takliflart.add(kitoblar[i]);
      }
    }
    notifyListeners();
  }

  void Eng_Yangi_Kitoblar() {
    Yangi_Kitoblar.clear();
    for (int i = 0; i < kitoblar.length; i++) {
      Duration dateTime = DateTime.now().difference(
        kitoblar[i].yuklangan_vaqti,
      );
      int kun = dateTime.inDays;
      if (kun < 30) {
        Yangi_Kitoblar.add(kitoblar[i]);
      }
    }
    notifyListeners();
  }

  String qolganVaqtniHisobla(int index) {
    Duration farq = yangiKitoblar[index].yukalndigan_vaqt.difference(
      DateTime.now(),
    );
    if (farq.isNegative) {
      yangiKitoblar.removeAt(index);
      notifyListeners();
    }
    int kunlar = farq.inDays;
    int soatlar = farq.inHours % 24;
    int minutlar = farq.inMinutes % 60;
    String k = kunlar.toString().padLeft(2, '0');
    String s = soatlar.toString().padLeft(2, '0');
    String m = minutlar.toString().padLeft(2, '0');
    return "$k  kun  $s:$m ";
  }

  int yangiKitoblaruzunlig(List list) {
    if (list.length >= 4) {
      return 4;
    } else {
      return list.length;
    }
  }

  void Eng_Top_Kitoblar() {
    Top_kitoblar.clear();
    int kun1 = 7;
    if (chip_holat == 0) {
      kun1 = 7;
    } else if (chip_holat == 1) {
      kun1 = 30;
    } else {
      kun1 = 365;
    }
    for (int i = 0; i < kitoblar.length; i++) {
      if (kitoblar[i].sotuv_vaqtlari.isNotEmpty) {
        int soligan_hoati = 0;
        for (int i = 0; i < kitoblar[i].sotuv_vaqtlari.length; i++) {
          Duration dateTime = DateTime.now().difference(
            kitoblar[i].yuklangan_vaqti,
          );
          int kun = dateTime.inDays;
          if (kun <= kun1) {
            soligan_hoati += 1;
          }
        }
        if(soligan_hoati>=2){
          Top_kitoblar.add(kitoblar[i]);
        }
      }
    }
    notifyListeners();
  }

  void chipniAlmashtir(int yangiIndeks) {
    chip_holat = yangiIndeks;
    Eng_Top_Kitoblar();
    notifyListeners();
  }
}
