import 'package:flutter/cupertino.dart';

import '../model/model.dart';

class SavatProvydir extends ChangeNotifier {
  int _selectedIndex = 0;
  int get selectedIndex=>_selectedIndex;
  List<SavadP> svadP = [];
  double _qiymat = 0;
  double get qiymat=>_qiymat;
  int _kotonSoni = 0;
  int get kotonSoni=>_kotonSoni;
  double _jamiSumma = 0;
  double get jamiSumma=>_jamiSumma;

  void botiNBArAlmashtir(int yangiIndeks) {
    _selectedIndex = yangiIndeks;
    notifyListeners();
  }

  void add(Kitob model) {
    int index = svadP.indexWhere((elmane) => elmane.kitob == model);
    if (index == -1) {
      SavadP savadgaMalumotYigish = SavadP(kitob: model, son: 1);
      svadP.add(savadgaMalumotYigish);
    } else {
      svadP.removeAt(index);
    }
    suma();
    notifyListeners();
    holat(model);
  }

  bool holat(Kitob model) {
    int index = svadP.indexWhere((elmane) => elmane.kitob == model);
    if (index == -1) {
      return false;
    } else {
      return true;
    }
  }

  void suma() {
    _qiymat = 0;
    if (svadP.isNotEmpty) {
      for (var kitobHolat in svadP) {
        double summa = 0;
        if (kitobHolat.kitob.chegirma == null) {
          summa = kitobHolat.kitob.narhi.toDouble();
        } else {
          summa =
              kitobHolat.kitob.narhi * (1 - (kitobHolat.kitob.chegirma! / 100));
        }
        _qiymat += summa;
      }
    }
  }

  void cler(SavadP kitonlar) {
    int index = svadP.indexWhere((hoat) => hoat == kitonlar);
    if (index != -1) {
      svadP.removeAt(index);
      suma();
    }
    notifyListeners();
    ummiySumma();
  }

  double kitob(SavadP kitob) {
    if (kitob.kitob.chegirma == null) {
      return kitob.kitob.narhi.toDouble();
    } else {
      return kitob.kitob.narhi * (1 - (kitob.kitob.chegirma! / 100));
    }
  }

  void plus(SavadP kitob) {
    int index = svadP.indexWhere((holat) => holat == kitob);
    if (index != -1) {
      svadP[index].son += 1;
    }
    notifyListeners();
    ummiySumma();
  }

  void minus(SavadP kitob) {
    int index = svadP.indexWhere((holat) => holat == kitob);
    if (index != -1) {
      if (svadP[index].son > 1) {
        svadP[index].son -= 1;
      } else {
        cler(kitob);
      }
    }
    notifyListeners();
    ummiySumma();
  }

  int kitonSoni() {
    _kotonSoni=0;
    for (var qiyma in svadP) {
      _kotonSoni += qiyma.son;
    }
    return _kotonSoni;
  }

  double ummiySumma() {
   _jamiSumma=0;
    for (var element in svadP) {
      double bittaKitobNarxi = 0;
      if (element.kitob.chegirma != null) {
        bittaKitobNarxi =
            element.kitob.narhi * (1 - (element.kitob.chegirma! / 100));
      } else {
        bittaKitobNarxi = element.kitob.narhi.toDouble();
      }
      _jamiSumma += (bittaKitobNarxi * element.son);
    }
    _qiymat = _jamiSumma;

    return _jamiSumma;
  }
  void sotibOlish(){
for (var obekt in svadP) {
  obekt.kitob.sOldimi=true;
}
svadP.clear();
notifyListeners();
  }
}
