import 'package:flutter/material.dart';import '../../../../model/listlar/kitob.dart';
import '../../../../model/model.dart';

class JanrlarProvydir extends ChangeNotifier {
  List<Kitob> janlarList = [];
  List<Kitob> qidiruvList = [];
  RangeValues currentRange = const RangeValues(0, 1000000);
  void holatFunsiya(Koptill holat) {
    janlarList = kitoblar
        .where((kitob) => kitob.janri.ozbekcha == holat.ozbekcha)
        .toList();

    notifyListeners();
  }

  void qidiruvFunsiya(TextEditingController controller) {
    qidiruvList.clear();
    String query = controller.text.trim().toLowerCase();

    if (query.isNotEmpty) {
      qidiruvList = kitoblar.where((kitob) {
        return kitob.nomi.ozbekcha.toLowerCase().contains(query) ||
            kitob.nomi.ruscha.toLowerCase().contains(query) ||
            kitob.nomi.ingilzch.toLowerCase().contains(query) ||
            kitob.mualif.ozbekcha.toLowerCase().contains(query) ||
            kitob.mualif.ingilzch.toLowerCase().contains(query) ||
            kitob.mualif.ruscha.toLowerCase().contains(query);
      }).toList();
    }

    notifyListeners();
  }
  bool holat(TextEditingController controller) {
    return controller.text.isEmpty;
  }
  void rsholat(RangeValues values){
    currentRange = values;notifyListeners();
    notifyListeners();
  }
  void filtrlash(){
    qidiruvList.clear();
    qidiruvList=kitoblar.where((kitob){
      return kitob.narhi>currentRange.start && kitob.narhi<currentRange.end;
    }).toList();
    notifyListeners();
  }
}