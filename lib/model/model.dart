class Model {
  String? id;
  String username;
  String email;
  String password;
  String confirmPassword;

  Model({this.id,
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
  String? id;
  String rasim;
  Koptill janri;
  Koptill nomi;
  Koptill mualif;
  int narhi;
  int? chegirma;
  List<DateTime>sotuvVaqtlari;
DateTime yuklanganVaqti;
  double? reyting;
double globalReyting;
  Kitob({ this.id,
    required this.rasim,
    required this.janri,
    required this.nomi,
    required this.narhi,
    required this.mualif,
    this.chegirma,
    required this.sotuvVaqtlari,
    required this.yuklanganVaqti,
    this.reyting,
    required this.globalReyting
  });
}

class KKitob {
  String? id;
  String rasim;
  Koptill janir;
  Koptill nomi;
  Koptill mualif;
DateTime yukalndiganVaqt;

  KKitob({ this.id,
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
class Kutubxona{
  String userId;
  String id;
 int bookCount;
 String status;
 String bookId;
 Kutubxona({required this.id,required this.bookCount,required this.bookId,required this.status,required this.userId});
}