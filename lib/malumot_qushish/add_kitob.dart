
// class KitobQoshishOynasi extends StatefulWidget {
//   const KitobQoshishOynasi({super.key});
//
//   @override
//   State<KitobQoshishOynasi> createState() => _KitobQoshishOynasiState();
// }
//
// class _KitobQoshishOynasiState extends State<KitobQoshishOynasi> {
//   // Controllerlar har bir field uchun
//   final _rasimController = TextEditingController();
//
//   // Janr uchun controllerlar
//   final _janrUz = TextEditingController();
//   final _janrRu = TextEditingController();
//   final _janrEn = TextEditingController();
//
//   // Nomi uchun controllerlar
//   final _nomiUz = TextEditingController();
//   final _nomiRu = TextEditingController();
//   final _nomiEn = TextEditingController();
//
//   // Muallif uchun controllerlar
//   final _mualifUz = TextEditingController();
//   final _mualifRu = TextEditingController();
//   final _mualifEn = TextEditingController();
//
//   // Boshqa fieldlar
//   final _narhiController = TextEditingController();
//   final _chegirmaController = TextEditingController();
//   final _globalReytingController = TextEditingController();
//
//   bool _sOldimi = false;
//
//   @override
//   Widget build(BuildContext context) {
//     final porvydir = Provider.of<Tillar>(context);
//     return (porvydir.isHolat)
//         ? Center(child: CircularProgressIndicator())
//         : Scaffold(
//       appBar: AppBar(title: const Text("Yangi Kitob Qo'shish")),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             // 1. Rasm manzili
//             _buildTextField(
//               _rasimController,
//               "Rasm URL yoki manzili",
//               Icons.image,
//             ),
//             const SizedBox(height: 20),
//
//             // 2. Janr (3 tilda)
//             _buildLanguageSection("Janri", _janrUz, _janrRu, _janrEn),
//
//             // 3. Nomi (3 tilda)
//             _buildLanguageSection(
//               "Kitob Nomi",
//               _nomiUz,
//               _nomiRu,
//               _nomiEn,
//             ),
//
//             // 4. Muallif (3 tilda)
//             _buildLanguageSection(
//               "Muallif",
//               _mualifUz,
//               _mualifRu,
//               _mualifEn,
//             ),
//
//             // 5. Narxi va Chegirma
//             Row(
//               children: [
//                 Expanded(
//                   child: _buildTextField(
//                     _narhiController,
//                     "Narxi",
//                     Icons.money,
//                     isNumeric: true,
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: _buildTextField(
//                     _chegirmaController,
//                     "Chegirma (%)",
//                     Icons.percent,
//                     isNumeric: true,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 15),
//             _buildTextField(
//               _globalReytingController,
//               "Global Reyting (masalan: 4.5)",
//               Icons.star,
//               isNumeric: true,
//             ),
//
//             SwitchListTile(
//               title: const Text("Sotib bo'linganmi?"),
//               value: _sOldimi,
//               onChanged: (val) => setState(() => _sOldimi = val),
//             ),
//
//             const SizedBox(height: 30),
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: ElevatedButton(
//                 onPressed: _saqlash,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blueAccent,
//                 ),
//                 child: const Text(
//                   "MA'LUMOTLARNI SAQLASH",
//                   style: TextStyle(color: Colors.white),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Yordamchi vidjet: Oddiy TextField uchun
//   Widget _buildTextField(
//       TextEditingController controller,
//       String hint,
//       IconData icon, {
//         bool isNumeric = false,
//       }) {
//     return TextField(
//       controller: controller,
//       keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
//       decoration: InputDecoration(
//         labelText: hint,
//         prefixIcon: Icon(icon),
//         border: const OutlineInputBorder(),
//       ),
//     );
//   }
//
//   // Yordamchi vidjet: 3 ta tilni bitta bo'limda ko'rsatish uchun
//   Widget _buildLanguageSection(
//       String title,
//       TextEditingController uz,
//       TextEditingController ru,
//       TextEditingController en,
//       ) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//             color: Colors.blueGrey,
//           ),
//         ),
//         const SizedBox(height: 10),
//         _buildTextField(uz, "$title (O'zbekcha)", Icons.language),
//         const SizedBox(height: 8),
//         _buildTextField(ru, "$title (Ruscha)", Icons.language),
//         const SizedBox(height: 8),
//         _buildTextField(en, "$title (Inglizcha)", Icons.language),
//         const SizedBox(height: 20),
//       ],
//     );
//   }
//
//   void _saqlash() async {
//     final yangiKitob = Kitob(
//       rasim: _rasimController.text,
//       janri: Koptill(
//         ozbekcha: _janrUz.text,
//         ruscha: _janrRu.text,
//         ingilzch: _janrEn.text,
//       ),
//       nomi: Koptill(
//         ozbekcha: _nomiUz.text,
//         ruscha: _nomiRu.text,
//         ingilzch: _nomiEn.text,
//       ),
//       mualif: Koptill(
//         ozbekcha: _mualifUz.text,
//         ruscha: _mualifRu.text,
//         ingilzch: _mualifEn.text,
//       ),
//       narhi: int.tryParse(_narhiController.text) ?? 0,
//       chegirma: int.tryParse(_chegirmaController.text),
//       sotuvVaqtlari: [],
//       // Yangi kitobda sotuv hali bo'lmagan
//       yuklanganVaqti: DateTime.now(),
//       sOldimi: _sOldimi,
//       globalReyting: double.tryParse(_globalReytingController.text) ?? 0.0,
//     );
//     try {
//       await context.read<Tillar>().addKitob(yangiKitob);
//       print("hoalt tekshrlidi");
//     } catch (e) {
//       await showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//           title: const Text("Xatolik yuz berdi"),
//           content: const Text(
//             "Malumot uzatishda xatolik yuz berdi iltmos tamoqni tekshring",
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: const Text("OK"),
//             ),
//           ],
//         ),
//       );
//     } finally {
//       context.read<Tillar>().ogarish(false);
//     }
//   }
// }
// class KitobQoshishOynasi extends StatefulWidget {
//   const KitobQoshishOynasi({super.key});
//
//   @override
//   State<KitobQoshishOynasi> createState() => _KitobQoshishOynasiState();
// }
//
// class _KitobQoshishOynasiState extends State<KitobQoshishOynasi> {
//   // Controllerlar har bir field uchun
//   final _rasimController = TextEditingController();
//
//   // Janr uchun controllerlar
//   final _janrUz = TextEditingController();
//   final _janrRu = TextEditingController();
//   final _janrEn = TextEditingController();
//
//   // Nomi uchun controllerlar
//   final _nomiUz = TextEditingController();
//   final _nomiRu = TextEditingController();
//   final _nomiEn = TextEditingController();
//
//   // Muallif uchun controllerlar
//   final _mualifUz = TextEditingController();
//   final _mualifRu = TextEditingController();
//   final _mualifEn = TextEditingController();
//
//   // Boshqa fieldlar
//   final _narhiController = TextEditingController();
//   final _chegirmaController = TextEditingController();
//   final _globalReytingController = TextEditingController();
//
//   bool _sOldimi = false;
//
//   @override
//   Widget build(BuildContext context) {
//     final porvydir = Provider.of<Tillar>(context);
//     return (porvydir.isHolat)
//         ? Center(child: CircularProgressIndicator())
//         : Scaffold(
//       appBar: AppBar(title: const Text("Yangi Kitob Qo'shish")),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             // 1. Rasm manzili
//             _buildTextField(
//               _rasimController,
//               "Rasm URL yoki manzili",
//               Icons.image,
//             ),
//             const SizedBox(height: 20),
//
//             // 2. Janr (3 tilda)
//             _buildLanguageSection("Janri", _janrUz, _janrRu, _janrEn),
//
//             // 3. Nomi (3 tilda)
//             _buildLanguageSection(
//               "Kitob Nomi",
//               _nomiUz,
//               _nomiRu,
//               _nomiEn,
//             ),
//
//             // 4. Muallif (3 tilda)
//             _buildLanguageSection(
//               "Muallif",
//               _mualifUz,
//               _mualifRu,
//               _mualifEn,
//             ),
//
//             // 5. Narxi va Chegirma
//             Row(
//               children: [
//                 Expanded(
//                   child: _buildTextField(
//                     _narhiController,
//                     "Narxi",
//                     Icons.money,
//                     isNumeric: true,
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: _buildTextField(
//                     _chegirmaController,
//                     "Chegirma (%)",
//                     Icons.percent,
//                     isNumeric: true,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 15),
//             _buildTextField(
//               _globalReytingController,
//               "Global Reyting (masalan: 4.5)",
//               Icons.star,
//               isNumeric: true,
//             ),
//
//             SwitchListTile(
//               title: const Text("Sotib bo'linganmi?"),
//               value: _sOldimi,
//               onChanged: (val) => setState(() => _sOldimi = val),
//             ),
//
//             const SizedBox(height: 30),
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: ElevatedButton(
//                 onPressed: _saqlash,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blueAccent,
//                 ),
//                 child: const Text(
//                   "MA'LUMOTLARNI SAQLASH",
//                   style: TextStyle(color: Colors.white),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Yordamchi vidjet: Oddiy TextField uchun
//   Widget _buildTextField(
//       TextEditingController controller,
//       String hint,
//       IconData icon, {
//         bool isNumeric = false,
//       }) {
//     return TextField(
//       controller: controller,
//       keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
//       decoration: InputDecoration(
//         labelText: hint,
//         prefixIcon: Icon(icon),
//         border: const OutlineInputBorder(),
//       ),
//     );
//   }
//
//   // Yordamchi vidjet: 3 ta tilni bitta bo'limda ko'rsatish uchun
//   Widget _buildLanguageSection(
//       String title,
//       TextEditingController uz,
//       TextEditingController ru,
//       TextEditingController en,
//       ) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//             color: Colors.blueGrey,
//           ),
//         ),
//         const SizedBox(height: 10),
//         _buildTextField(uz, "$title (O'zbekcha)", Icons.language),
//         const SizedBox(height: 8),
//         _buildTextField(ru, "$title (Ruscha)", Icons.language),
//         const SizedBox(height: 8),
//         _buildTextField(en, "$title (Inglizcha)", Icons.language),
//         const SizedBox(height: 20),
//       ],
//     );
//   }
//
//   void _saqlash() async {
//     final yangiKitob = Kitob(
//       rasim: _rasimController.text,
//       janri: Koptill(
//         ozbekcha: _janrUz.text,
//         ruscha: _janrRu.text,
//         ingilzch: _janrEn.text,
//       ),
//       nomi: Koptill(
//         ozbekcha: _nomiUz.text,
//         ruscha: _nomiRu.text,
//         ingilzch: _nomiEn.text,
//       ),
//       mualif: Koptill(
//         ozbekcha: _mualifUz.text,
//         ruscha: _mualifRu.text,
//         ingilzch: _mualifEn.text,
//       ),
//       narhi: int.tryParse(_narhiController.text) ?? 0,
//       chegirma: int.tryParse(_chegirmaController.text),
//       sotuvVaqtlari: [],
//       // Yangi kitobda sotuv hali bo'lmagan
//       yuklanganVaqti: DateTime.now(),
//       sOldimi: _sOldimi,
//       globalReyting: double.tryParse(_globalReytingController.text) ?? 0.0,
//     );
//     try {
//       await context.read<Tillar>().addKitob(yangiKitob);
//       print("hoalt tekshrlidi");
//     } catch (e) {
//       await showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//           title: const Text("Xatolik yuz berdi"),
//           content: const Text(
//             "Malumot uzatishda xatolik yuz berdi iltmos tamoqni tekshring",
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: const Text("OK"),
//             ),
//           ],
//         ),
//       );
//     } finally {
//       context.read<Tillar>().ogarish(false);
//     }
//   }
// }
// class KitobQoshishOynasi extends StatefulWidget {
//   const KitobQoshishOynasi({super.key});
//
//   @override
//   State<KitobQoshishOynasi> createState() => _KitobQoshishOynasiState();
// }
//
// class _KitobQoshishOynasiState extends State<KitobQoshishOynasi> {
//   // Controllerlar har bir field uchun
//   final _rasimController = TextEditingController();
//
//   // Janr uchun controllerlar
//   final _janrUz = TextEditingController();
//   final _janrRu = TextEditingController();
//   final _janrEn = TextEditingController();
//
//   // Nomi uchun controllerlar
//   final _nomiUz = TextEditingController();
//   final _nomiRu = TextEditingController();
//   final _nomiEn = TextEditingController();
//
//   // Muallif uchun controllerlar
//   final _mualifUz = TextEditingController();
//   final _mualifRu = TextEditingController();
//   final _mualifEn = TextEditingController();
//
//   // Boshqa fieldlar
//   final _narhiController = TextEditingController();
//   final _chegirmaController = TextEditingController();
//   final _globalReytingController = TextEditingController();
//
//   bool _sOldimi = false;
//
//   @override
//   Widget build(BuildContext context) {
//     final porvydir = Provider.of<Tillar>(context);
//     return (porvydir.isHolat)
//         ? Center(child: CircularProgressIndicator())
//         : Scaffold(
//       appBar: AppBar(title: const Text("Yangi Kitob Qo'shish")),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             // 1. Rasm manzili
//             _buildTextField(
//               _rasimController,
//               "Rasm URL yoki manzili",
//               Icons.image,
//             ),
//             const SizedBox(height: 20),
//
//             // 2. Janr (3 tilda)
//             _buildLanguageSection("Janri", _janrUz, _janrRu, _janrEn),
//
//             // 3. Nomi (3 tilda)
//             _buildLanguageSection(
//               "Kitob Nomi",
//               _nomiUz,
//               _nomiRu,
//               _nomiEn,
//             ),
//
//             // 4. Muallif (3 tilda)
//             _buildLanguageSection(
//               "Muallif",
//               _mualifUz,
//               _mualifRu,
//               _mualifEn,
//             ),
//
//             // 5. Narxi va Chegirma
//             Row(
//               children: [
//                 Expanded(
//                   child: _buildTextField(
//                     _narhiController,
//                     "Narxi",
//                     Icons.money,
//                     isNumeric: true,
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: _buildTextField(
//                     _chegirmaController,
//                     "Chegirma (%)",
//                     Icons.percent,
//                     isNumeric: true,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 15),
//             _buildTextField(
//               _globalReytingController,
//               "Global Reyting (masalan: 4.5)",
//               Icons.star,
//               isNumeric: true,
//             ),
//
//             SwitchListTile(
//               title: const Text("Sotib bo'linganmi?"),
//               value: _sOldimi,
//               onChanged: (val) => setState(() => _sOldimi = val),
//             ),
//
//             const SizedBox(height: 30),
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: ElevatedButton(
//                 onPressed: _saqlash,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blueAccent,
//                 ),
//                 child: const Text(
//                   "MA'LUMOTLARNI SAQLASH",
//                   style: TextStyle(color: Colors.white),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Yordamchi vidjet: Oddiy TextField uchun
//   Widget _buildTextField(
//       TextEditingController controller,
//       String hint,
//       IconData icon, {
//         bool isNumeric = false,
//       }) {
//     return TextField(
//       controller: controller,
//       keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
//       decoration: InputDecoration(
//         labelText: hint,
//         prefixIcon: Icon(icon),
//         border: const OutlineInputBorder(),
//       ),
//     );
//   }
//
//   // Yordamchi vidjet: 3 ta tilni bitta bo'limda ko'rsatish uchun
//   Widget _buildLanguageSection(
//       String title,
//       TextEditingController uz,
//       TextEditingController ru,
//       TextEditingController en,
//       ) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//             color: Colors.blueGrey,
//           ),
//         ),
//         const SizedBox(height: 10),
//         _buildTextField(uz, "$title (O'zbekcha)", Icons.language),
//         const SizedBox(height: 8),
//         _buildTextField(ru, "$title (Ruscha)", Icons.language),
//         const SizedBox(height: 8),
//         _buildTextField(en, "$title (Inglizcha)", Icons.language),
//         const SizedBox(height: 20),
//       ],
//     );
//   }
//
//   void _saqlash() async {
//     final yangiKitob = Kitob(
//       rasim: _rasimController.text,
//       janri: Koptill(
//         ozbekcha: _janrUz.text,
//         ruscha: _janrRu.text,
//         ingilzch: _janrEn.text,
//       ),
//       nomi: Koptill(
//         ozbekcha: _nomiUz.text,
//         ruscha: _nomiRu.text,
//         ingilzch: _nomiEn.text,
//       ),
//       mualif: Koptill(
//         ozbekcha: _mualifUz.text,
//         ruscha: _mualifRu.text,
//         ingilzch: _mualifEn.text,
//       ),
//       narhi: int.tryParse(_narhiController.text) ?? 0,
//       chegirma: int.tryParse(_chegirmaController.text),
//       sotuvVaqtlari: [],
//       // Yangi kitobda sotuv hali bo'lmagan
//       yuklanganVaqti: DateTime.now(),
//       sOldimi: _sOldimi,
//       globalReyting: double.tryParse(_globalReytingController.text) ?? 0.0,
//     );
//     try {
//       await context.read<Tillar>().addKitob(yangiKitob);
//       print("hoalt tekshrlidi");
//     } catch (e) {
//       await showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//           title: const Text("Xatolik yuz berdi"),
//           content: const Text(
//             "Malumot uzatishda xatolik yuz berdi iltmos tamoqni tekshring",
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: const Text("OK"),
//             ),
//           ],
//         ),
//       );
//     } finally {
//       context.read<Tillar>().ogarish(false);
//     }
//   }
// }

//
// class KKitobQoshishOynasi extends StatefulWidget {
//   const KKitobQoshishOynasi({super.key});
//
//   @override
//   State<KKitobQoshishOynasi> createState() => _KKitobQoshishOynasiState();
// }

// class _KKitobQoshishOynasiState extends State<KKitobQoshishOynasi> {
//   // Rasm controller
//   final _rasimController = TextEditingController();
//
//   // Nomi uchun controllerlar
//   final _nomiUz = TextEditingController();
//   final _nomiRu = TextEditingController();
//   final _nomiEn = TextEditingController();
//
//   // Janri uchun controllerlar
//   final _janirUz = TextEditingController();
//   final _janirRu = TextEditingController();
//   final _janirEn = TextEditingController();
//
//   // Muallif uchun controllerlar
//   final _mualifUz = TextEditingController();
//   final _mualifRu = TextEditingController();
//   final _mualifEn = TextEditingController();
//
//   // Vaqt uchun
//   DateTime _tanlanganVaqt = DateTime.now();
//   final _vaqtController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     // Dastlabki vaqtni formatlab yozish
//     _vaqtController.text = DateFormat('dd.MM.yyyy HH:mm').format(_tanlanganVaqt);
//   }
//
//   // Sana va vaqtni tanlash funksiyasi
//   Future<void> _vaqtniTanlash() async {
//     // 1. Sanani tanlash
//     final DateTime? sana = await showDatePicker(
//       context: context,
//       initialDate: _tanlanganVaqt,
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2100),
//       helpText: "Yuklanish sanasini tanlang",
//     );
//
//     if (sana != null) {
//       // 2. Vaqtni tanlash (Time Picker)
//       if (!mounted) return;
//       final TimeOfDay? vaqt = await showTimePicker(
//         context: context,
//         initialTime: TimeOfDay.fromDateTime(_tanlanganVaqt),
//         helpText: "Yuklanish vaqtini tanlang",
//         builder: (context, child) {
//           return MediaQuery(
//             data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
//             child: child!,
//           );
//         },
//       );
//
//       if (vaqt != null) {
//         setState(() {
//           _tanlanganVaqt = DateTime(
//             sana.year,
//             sana.month,
//             sana.day,
//             vaqt.hour,
//             vaqt.minute,
//           );
//           _vaqtController.text =
//               DateFormat('dd.MM.yyyy HH:mm').format(_tanlanganVaqt);
//         });
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     ChangeNotifierProvider(create: (_) => Tillar());
//     return
//       Scaffold(
//         appBar: AppBar(
//           title: const Text("Yangi Kitob Qo'shish"),
//           centerTitle: true,
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             children: [
//               // 1. Rasm URL
//               _buildTextField(_rasimController, "Rasm URL manzili", Icons.image),
//               const SizedBox(height: 15),
//
//               // 2. Yuklanish vaqti (Time Picker shu yerda ishlaydi)
//               _buildTextField(
//                 _vaqtController,
//                 "Yuklanish vaqti (Sana va Soat)",
//                 Icons.access_time_filled,
//                 readOnly: true,
//                 onTap: _vaqtniTanlash,
//               ),
//               const SizedBox(height: 25),
//
//               // 3. Kitob Nomi (3 tilda)
//               _buildLanguageSection("Kitob Nomi", _nomiUz, _nomiRu, _nomiEn),
//
//               // 4. Janri (3 tilda)
//               _buildLanguageSection("Janri", _janirUz, _janirRu, _janirEn),
//
//               // 5. Muallif (3 tilda)
//               _buildLanguageSection("Muallif", _mualifUz, _mualifRu, _mualifEn),
//
//               const SizedBox(height: 30),
//
//               // Saqlash tugmasi
//               SizedBox(
//                 width: double.infinity,
//                 height: 55,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blueAccent,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   onPressed: _saqlash,
//                   child: const Text(
//                     "MA'LUMOTLARNI SAQLASH",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 30),
//             ],
//           ),
//         ),
//       );
//   }
//
//   // Til bo'limlari uchun yordamchi vidjet
//   Widget _buildLanguageSection(
//       String title,
//       TextEditingController uz,
//       TextEditingController ru,
//       TextEditingController en,
//       ) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//             color: Colors.blueGrey,
//           ),
//         ),
//         const Divider(thickness: 1.2),
//         const SizedBox(height: 10),
//         _buildTextField(uz, "$title (O'zbekcha)", Icons.language),
//         const SizedBox(height: 10),
//         _buildTextField(ru, "$title (Ruscha)", Icons.language),
//         const SizedBox(height: 10),
//         _buildTextField(en, "$title (Inglizcha)", Icons.language),
//         const SizedBox(height: 25),
//       ],
//     );
//   }
//
//   // Umumiy TextField dizayni
//   Widget _buildTextField(
//       TextEditingController controller,
//       String hint,
//       IconData icon, {
//         bool readOnly = false,
//         VoidCallback? onTap,
//       }) {
//     return TextField(
//       controller: controller,
//       readOnly: readOnly,
//       onTap: onTap,
//       decoration: InputDecoration(
//         labelText: hint,
//         prefixIcon: Icon(icon, color: Colors.blueAccent),
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: Colors.grey.shade400),
//         ),
//         filled: true,
//         fillColor: Theme.of(context).cardColor,
//       ),
//     );
//   }
//
//   // Saqlash funksiyasi
//   void _saqlash() async{
//     if (_rasimController.text.isEmpty || _nomiUz.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Rasm va O'zbekcha nom majburiy!")),
//       );
//       return;
//     }
//     final yangiKKitob = KKitob(
//       rasim: _rasimController.text,
//       nomi: Koptill(
//         ozbekcha: _nomiUz.text,
//         ruscha: _nomiRu.text,
//         ingilzch: _nomiEn.text,
//       ),
//       janir: Koptill(
//         ozbekcha: _janirUz.text,
//         ruscha: _janirRu.text,
//         ingilzch: _janirEn.text,
//       ),
//       mualif: Koptill(
//         ozbekcha: _mualifUz.text,
//         ruscha: _mualifRu.text,
//         ingilzch: _mualifEn.text,
//       ),
//       yukalndiganVaqt: _tanlanganVaqt,
//     );
//     try{
//       await context.read<Tillar>().postFerbas(yangiKKitob);
//     }catch(e){
//       showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//           title: const Text("Muvaffaqiyatli"),
//           content: Text("${yangiKKitob.nomi.ozbekcha} ro'yxatga qo'shildi!\nVaqt: ${DateFormat('dd.MM.yyyy HH:mm').format(yangiKKitob.yukalndiganVaqt)}"),
//           actions: [
//             TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK"))
//           ],
//         ),
//       );
//     }
//
//
//
//   }
// }