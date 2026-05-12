class Model {
  String Username;
  String Email;
  String Password;
  String Confirm_Password;

  Model({
    required this.Username,
    required this.Email,
    required this.Password,
    required this.Confirm_Password,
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
  Koptill Janri;
  Koptill nomi;
  Koptill Mualif;
  int narhi;
  int? chegirma;
  List<DateTime>sotuv_vaqtlari;
DateTime yuklangan_vaqti;
  bool s_oldimi = false;
  int? reyting;
double global_reyting;
  Kitob({
    required this.rasim,
    required this.Janri,
    required this.nomi,
    required this.narhi,
    required this.Mualif,
    required this.s_oldimi,
    this.chegirma,
    required this.sotuv_vaqtlari,
    required this.yuklangan_vaqti,
    this.reyting,
    required this.global_reyting
  });
}

class KKitob {
  String rasim;
  Koptill Janir;
  Koptill nomi;
  Koptill Mualif;
DateTime yukalndigan_vaqt;

  KKitob({
    required this.Mualif,
    required this.nomi,
    required this.rasim,
    required this.Janir,
    required this.yukalndigan_vaqt,
  });
}

class Savad_p{
  Kitob kitob;
  int son;
  Savad_p({required this.kitob,required this.son});
}