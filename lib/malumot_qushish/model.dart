//import '../model/model.dart';

// class KitobQushiq {
//   String rasim;
//   Koptill janri;
//   Koptill nomi;
//   Koptill mualif;
//   int narhi;
//   int? chegirma;
//   List<DateTime>sotuvVaqtlari;
//   DateTime yuklanganVaqti;
//   bool? sOldimi = false;
//   int? reyting;
//   double globalReyting;
//   KitobQushiq({
//     required this.rasim,
//     required this.janri,
//     required this.nomi,
//     required this.narhi,
//     required this.mualif,
//     required this.sOldimi,
//     this.chegirma,
//     required this.sotuvVaqtlari,
//     required this.yuklanganVaqti,
//     this.reyting,
//     required this.globalReyting
//   });
// }
//funksiya



//  bool isHolat = false;
// void ogarish(bool hoawdfsef){
//   isHolat=hoawdfsef;notifyListeners();
// }
//   Future<void> addKitob(Kitob kitob) async {
//     try {
//       ogarish(true);
//       final url = Uri.parse(
//         "https://fir-ishlashni-organish-default-rtdb.firebaseio.com/kitob.json",
//       );
//       final response = await http.post(url, body: jsonEncode({
//         "rasim":kitob.rasim,
//         "janri":{
//           "ozbekcha":kitob.janri.ozbekcha,
//           "ruscha":kitob.janri.ruscha,
//           "ingilzch":kitob.janri.ingilzch
//         },
//         "nomi":{
//           "ozbekcha":kitob.nomi.ozbekcha,
//           "ruscha":kitob.nomi.ruscha,
//           "ingilzch":kitob.nomi.ingilzch
//         },
//         "mualif":{
//           "ozbekcha":kitob.mualif.ozbekcha,
//           "ruscha":kitob.mualif.ruscha,
//           "ingilzch":kitob.mualif.ingilzch
//         },
//         "narhi":kitob.narhi,
//         "chegirma":kitob.chegirma,
//         "sotuvVaqtlari":kitob.sotuvVaqtlari,
//         "yuklanganVaqti":kitob.yuklanganVaqti.toIso8601String(),
//         "sOldimi":kitob.sOldimi,
//         "globalReyting":kitob.globalReyting,
//       }));
//       print("hoat url");
//     } catch (e) {
//       rethrow;
//     }
//   }