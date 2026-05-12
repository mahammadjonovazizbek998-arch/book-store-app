import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../model/model.dart';

class Savat_provydir extends ChangeNotifier {
  int selectedIndex = 0;
  List<Savad_p> Svad_p = [];
  double qiymat = 0;

  void BotiNBArAlmashtir(int yangiIndeks) {
    selectedIndex = yangiIndeks;
    notifyListeners();
  }

  void Add(Kitob model) {
    int index = Svad_p.indexWhere((elmane) => elmane.kitob == model);
    if (index == -1) {
      Savad_p savad_p = Savad_p(kitob: model, son: 1);
      Svad_p.add(savad_p);
    } else {
      Svad_p.removeAt(index);
    }
    suma();
    notifyListeners();
    holat(model);
  }

  bool holat(Kitob model) {
    int index = Svad_p.indexWhere((elmane) => elmane.kitob == model);
    if (index == -1) {
      return false;
    } else {
      return true;
    }
  }

  void suma() {
    qiymat = 0;
    if (Svad_p.isNotEmpty) {
      for (var kitobHolat in Svad_p) {
        double summa = 0;
        if (kitobHolat.kitob.chegirma == null) {
          summa = kitobHolat.kitob.narhi.toDouble();
        } else {
          summa =
              kitobHolat.kitob.narhi * (1 - (kitobHolat.kitob.chegirma! / 100));
        }
        qiymat += summa;
      }
    }
  }

  void cler(Savad_p kitonlar) {
    int index = Svad_p.indexWhere((hoat) => hoat == kitonlar);
    if (index != -1) {
      Svad_p.removeAt(index);
      suma();
    }
    notifyListeners();
    ummiySumma();
  }

  double kitob(Savad_p kitob) {
    if (kitob.kitob.chegirma == null) {
      return kitob.kitob.narhi.toDouble();
    } else {
      return kitob.kitob.narhi * (1 - (kitob.kitob.chegirma! / 100));
    }
  }

  void add(Savad_p kitob) {
    int index = Svad_p.indexWhere((holat) => holat == kitob);
    if (index != -1) {
      Svad_p[index].son += 1;
    }
    notifyListeners();
    ummiySumma();
  }

  void minus(Savad_p kitob) {
    int index = Svad_p.indexWhere((holat) => holat == kitob);
    if (index != -1) {
      if (Svad_p[index].son > 1) {
        Svad_p[index].son -= 1;
      } else {
        cler(kitob);
      }
    }
    notifyListeners();
    ummiySumma();
  }

  int kiton_soni() {
    int koton_soni = 0;
    for (var qiyma in Svad_p) {
      koton_soni += qiyma.son;
    }
    return koton_soni;
  }

  double ummiySumma() {
    double jamiSumma = 0;
    for (var element in Svad_p) {
      double bittaKitobNarxi = 0;
      if (element.kitob.chegirma != null) {
        bittaKitobNarxi =
            element.kitob.narhi * (1 - (element.kitob.chegirma! / 100));
      } else {
        bittaKitobNarxi = element.kitob.narhi.toDouble();
      }
      jamiSumma += (bittaKitobNarxi * element.son);
    }
    qiymat = jamiSumma;

    return jamiSumma;
  }
}
