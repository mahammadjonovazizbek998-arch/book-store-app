import 'dart:convert';

import 'package:bookstore_app/model/listlar/tillar.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../model/model.dart';

class Tillar extends ChangeNotifier {
  int _holat = 0;

  int get holat => _holat;
  String? _userMalumot;

  String? get userMalumot => _userMalumot;
  bool rechim = false;
  int _chipHolat = 0;

  int get chipHolat => _chipHolat;
  bool _tahrilash = false;

  bool get tahrilash => _tahrilash;
  SharedPreferences? _prefs;
  String selectedCity = 'UZB';
  bool _isLoading = false;
  bool _isGEtFerbas = false;

  bool get isGEtFerbas => _isGEtFerbas;

  bool get isLoading => _isLoading;
  List<Kitob> kitoblar = [];
  List<KKitob> yangiKitoblar = [];
  List<Model> screen = [];
  bool _userBool = false;

  bool get userBool => _userBool;
  List<Kutubxona> kutubxona = [];
  bool _isLibrary = false;

  bool get isLibrary => _isLibrary;
  List<Kutubxona> orderPlaced=[];
  List<Kutubxona>orderAccepted=[];
  List<Kutubxona>delivered=[];

  Tillar() {
    _initPrefs();
  }

  Future<void> _initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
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
    rechim = _prefs?.getBool("kun tun rejim") ?? false;
  }

  Future<void> hotirdanOqish() async {
    _holat = _prefs?.getInt("til ozgarish") ?? 0;
    if (_holat == 0) {
      selectedCity = "UZB";
    } else if (_holat == 1) {
      selectedCity = 'ING';
    } else if (_holat == 2) {
      selectedCity = 'RU';
    }
  }

  void ozgaragnTill(String holat) async {
    if (holat == "UZB") {
      _holat = 0;
      notifyListeners();
      await _prefs?.setInt("til ozgarish", 0);
    }
    if (holat == "ING") {
      _holat = 1;
      notifyListeners();
      await _prefs?.setInt("til ozgarish", 1);
    }
    if (holat == "RU") {
      _holat = 2;
      notifyListeners();
      await _prefs?.setInt("til ozgarish", 2);
    }
  }

  Future<void> userHoalti() async {
    _userMalumot = _prefs?.getString("user holat");
    notifyListeners();
  }

  Future<void> ozarganUser(String id) async {
    if (id == "") {
      await _prefs?.remove("user holat");
    } else {
      await _prefs?.setString("user holat", id);
    }
    _userMalumot = id;
    userniIndex();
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
    _tahrilash = ozgarish;
    notifyListeners();
  }

  void isLoadingOzgatir(bool isLading) {
    _isLoading = isLading;
    notifyListeners();
  }

  Future<void> addUser(Model model) async {
    try {
      isLoadingOzgatir(true);
      final url = Uri.parse(
        'https://fir-ishlashni-organish-default-rtdb.firebaseio.com/user.json',
      );
      final response = await http.post(
        url,
        body: jsonEncode({
          "id": "",
          "username": model.username,
          "email": model.email,
          "password": model.password,
          "confirmPassword": model.confirmPassword,
        }),
      );
      if (response.statusCode == 200) {
        final responseid = jsonDecode(response.body);
        String id = responseid["name"];
        await ozarganUser(id);
        isLoadingOzgatir(false);
        try {
          final url3 = Uri.parse(
            'https://fir-ishlashni-organish-default-rtdb.firebaseio.com/user/$id.json',
          );
          await http.patch(url3, body: jsonEncode({"id": id}));
        } catch (e) {
          rethrow;
        }
      }
    } catch (e) {
      rethrow;
    }
  }

  void getKitob(bool asd) {
    _isGEtFerbas = asd;
    notifyListeners();
  }

  Future<void> getFerbas() async {
    getKitob(true);
    final url = Uri.parse(
      "https://fir-ishlashni-organish-default-rtdb.firebaseio.com/kitob.json",
    );
    final url2 = Uri.parse(
      "https://fir-ishlashni-organish-default-rtdb.firebaseio.com/yangiKitoblar.json",
    );
    try {
      final response = await http.get(url);
      final responseKK = await http.get(url2);
      if (response.body != "null" && responseKK.body != "null") {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final data2 = jsonDecode(responseKK.body) as Map<String, dynamic>;
        final List<Kitob> kitobYaratish = [];
        final List<KKitob> kKYaratish = [];
        data.forEach((key, value) {
          kitobYaratish.add(
            Kitob(
              id: key,
              narhi: (value["narhi"] ?? 0).toInt(),
              rasim: value["rasim"] ?? "",
              janri: Koptill(
                ozbekcha: value["janri"]?["ozbekcha"] ?? "",
                ruscha: value["janri"]?["ruscha"] ?? "",
                ingilzch: value["janri"]?["ingilzch"] ?? "",
              ),
              globalReyting: (value["globalReyting"] ?? 0.0).toDouble(),
              mualif: Koptill(
                ozbekcha: value["mualif"]?["ozbekcha"] ?? "",
                ruscha: value["mualif"]?["ruscha"] ?? "",
                ingilzch: value["mualif"]?["ingilzch"] ?? "",
              ),
              yuklanganVaqti: value["yuklanganVaqti"] != null
                  ? DateTime.parse(value["yuklanganVaqti"])
                  : DateTime.now(),
              nomi: Koptill(
                ozbekcha: value["nomi"]?["ozbekcha"] ?? "",
                ruscha: value["nomi"]?["ruscha"] ?? "",
                ingilzch: value["nomi"]?["ingilzch"] ?? "",
              ),
              chegirma: (value["chegirma"] ?? 0).toInt(),
              sotuvVaqtlari: value["sotuvVaqtlari"] != null
                  ? (value["sotuvVaqtlari"] as List)
                  .map((e) => DateTime.tryParse(e.toString()) ?? DateTime.now())
                  .toList()
                  : [],
              reyting: (value["reyting"] ?? 0.0).toDouble(),
            ),
          );
        });
        data2.forEach((key, value) {
          kKYaratish.add(
            KKitob(
              mualif: Koptill(
                ozbekcha: (value["mualif"]?["ozbekcha"]) ?? "",
                ruscha: (value["mualif"]?["ruscha"]) ?? "",
                ingilzch: (value["mualif"]?["ingilzch"]) ?? "",
              ),
              nomi: Koptill(
                ozbekcha: (value["nomi"]?["ozbekcha"]) ?? "",
                ruscha: (value["nomi"]?["ruscha"]) ?? "",
                ingilzch: (value["nomi"]?["ingilzch"]) ?? "",
              ),
              rasim: value["rasim"] ?? "",
              janir: Koptill(
                ozbekcha: (value["janir"]?["ozbekcha"]) ?? "",
                ruscha: (value["janir"]?["ruscha"]) ?? "",
                ingilzch: (value["janir"]?["ingilzch"]) ?? "",
              ),
              yukalndiganVaqt: value["yukalndiganVaqt"] != null
                  ? DateTime.parse(value["yukalndiganVaqt"])
                  : DateTime.now(),
              id: key,
            ),
          );
        });
        yangiKitoblar = kKYaratish;
        kitoblar = kitobYaratish;

        getKitob(false);
      }
    } catch (e) {
      rethrow;
    } finally {
      getKitob(false);
    }
  }

  void userHoat(bool adsfd) {
    _userBool = adsfd;
    notifyListeners();
  }

  Future<void> getUser() async {
    userHoat(true);
    final url = Uri.parse(
      "https://fir-ishlashni-organish-default-rtdb.firebaseio.com/user.json",
    );
    try {
      final response = await http.get(url);
      if (response.body != "null") {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final List<Model> kitobYaratish = [];
        data.forEach((key, value) {
          kitobYaratish.add(
            Model(
              id: value["id"] ?? "",
              username: value["username"] ?? "",
              email: value["email"] ?? "",
              password: value["password"] ?? "",
              confirmPassword: value["confirmPassword"] ?? "",
            ),
          );
        });
        screen = kitobYaratish;
      }
      userHoat(false);
    } catch (e) {
      rethrow;
    }
  }

  int? userniIndex() {
    int index = screen.indexWhere((elmen) => elmen.id == _userMalumot);
    if (index != -1) {
      return index;
    } else {
      return null;
    }
  }

  Future<void> taxrilngUser(Model model) async {
    final url = Uri.parse(
      "https://fir-ishlashni-organish-default-rtdb.firebaseio.com/user/$userMalumot.json",
    );
    try {
      await http.patch(
        url,
        body: jsonEncode({
          "username": model.username,
          "email": model.email,
          "password": model.password,
          "confirmPassword": model.confirmPassword,
        }),
      );
      getUser();
    } catch (e) {
      rethrow;
    }
  }

  void library(bool dfsd) {
    _isLibrary = dfsd;
    notifyListeners();
  }

  Future<void> books() async {
    library(true);
    final url = Uri.parse(
      "https://fir-ishlashni-organish-default-rtdb.firebaseio.com/savat.json",
    );
    try {
      final response = await http.get(url);
      if (response.body != "null") {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final List<Kutubxona> kitobYaratish = [];
        data.forEach((key, value) {
          kitobYaratish.add(
            Kutubxona(
              id: key,
              bookCount: value["bookCount"]??"",
              bookId: value["id"]??"",
              status: value["status"]??"",
              userId: value["userId"]??"",
            ),
          );
        });
        kutubxona=kitobYaratish;
        statusLis();
      }else{kutubxona=[];}
      statusLis();
      library(false);
    } catch (e) {
      rethrow;
    }
  }
  void statusLis(){
    orderPlaced=[];
    orderAccepted=[];
    delivered=[];
    for(var model in kutubxona){
      if(model.status=="Order Placed"&& model.userId==_userMalumot){
        orderPlaced.add(model);
      };
      if(model.status=="Order Accepted"&& model.userId==_userMalumot){
orderAccepted.add(model);
      }
      if(model.status=="Delivered"&&model.userId==_userMalumot){
        delivered.add(model);
      }
    }
    print( " orderPlaced                                               ${orderPlaced.length}");
    print(orderAccepted.length);
    print(delivered.length);
    notifyListeners();
  }
  Future<void> tekshrish(Kutubxona kitib) async{
    if(kitib.status=="Order Accepted"){
      final url=Uri.parse("https://fir-ishlashni-organish-default-rtdb.firebaseio.com/savat/${kitib.id}.json");
      try{
        await http.patch(url,body: jsonEncode({
          "status":"Delivered",
        }));
      }catch(e){
        rethrow;
      }
      
    }
  }
}
