class Model {
  String username;
  String email;
  String password;
  String confirmPassword;

  Model({
    required this.username,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });
}

class Koptill {
  String ozbekcha;
  String ingilzch;
  String ruscha;

  Koptill({
    required this.ozbekcha,
    required this.ruscha,
    required this.ingilzch,
  });
}

class Kitob {
  String rasim;
  Koptill janri;
  Koptill nomi;
  Koptill mualif;
  int narhi;
  int? chegirma;
  List<DateTime>sotuvVaqtlari;
DateTime yuklanganVaqti;
  bool sOldimi = false;
  int? reyting;
double globalReyting;
  Kitob({
    required this.rasim,
    required this.janri,
    required this.nomi,
    required this.narhi,
    required this.mualif,
    required this.sOldimi,
    this.chegirma,
    required this.sotuvVaqtlari,
    required this.yuklanganVaqti,
    this.reyting,
    required this.globalReyting
  });
}

class KKitob {
  String rasim;
  Koptill janir;
  Koptill nomi;
  Koptill mualif;
DateTime yukalndiganVaqt;

  KKitob({
    required this.mualif,
    required this.nomi,
    required this.rasim,
    required this.janir,
    required this.yukalndiganVaqt,
  });
}

class SavadP{
  Kitob kitob;
  int son;
  SavadP({required this.kitob,required this.son});
}