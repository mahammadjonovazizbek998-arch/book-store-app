import 'package:flutter/material.dart';import '../../../../model/listlar/kitob.dart';
import '../../../../model/model.dart';

class JanrlarProvydir extends ChangeNotifier {
  List<Kitob> Janlar_list = [];
  List<Kitob> qidiruv_list = [];
  RangeValues currentRange = const RangeValues(0, 1000000);
  void Holat_funsiya(Koptill holat) {
    Janlar_list = kitoblar
        .where((kitob) => kitob.Janri.ozbekcha == holat.ozbekcha)
        .toList();

    notifyListeners();
  }

  void qidiruv_funsiya(TextEditingController controller) {
    qidiruv_list.clear();
    String query = controller.text.trim().toLowerCase();

    if (query.isNotEmpty) {
      qidiruv_list = kitoblar.where((kitob) {
        return kitob.nomi.ozbekcha.toLowerCase().contains(query) ||
            kitob.nomi.ruscha.toLowerCase().contains(query) ||
            kitob.nomi.ingilzch.toLowerCase().contains(query) ||
            kitob.Mualif.ozbekcha.toLowerCase().contains(query) ||
            kitob.Mualif.ingilzch.toLowerCase().contains(query) ||
            kitob.Mualif.ruscha.toLowerCase().contains(query);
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
    qidiruv_list.clear();
    qidiruv_list=kitoblar.where((kitob){
      return kitob.narhi>currentRange.start && kitob.narhi<currentRange.end;
    }).toList();
    notifyListeners();
  }
}