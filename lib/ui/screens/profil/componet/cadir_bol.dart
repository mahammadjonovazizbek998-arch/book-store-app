import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../model/listlar/tillar.dart';
import '../../../../model/model.dart';
import '../../../../provaydir/till.dart';
import '../../../../theme_data/app_theme.dart';
import '../../../ruyhatdan_otish/screen_spalash.dart';
import '../profil_list.dart';

class MeningKomponentim extends StatefulWidget {
  const MeningKomponentim({super.key});

  @override
  State<MeningKomponentim> createState() => _MeningKomponentimState();
}

class _MeningKomponentimState extends State<MeningKomponentim> {
  bool obscureText = true;

  final formKey = GlobalKey<FormState>();
  late TextEditingController usercontroller = TextEditingController(
    text: Provider.of<Tillar>(context, listen: false)
        .screen[Provider.of<Tillar>(context, listen: false).userniIndex()!]
        .username
        .toString(),
  );
  late TextEditingController emailcontroller = TextEditingController(
    text: Provider.of<Tillar>(context, listen: false)
        .screen[Provider.of<Tillar>(context, listen: false).userniIndex()!]
        .email
        .toString(),
  );
  late TextEditingController passwodcontroller = TextEditingController(
    text: Provider.of<Tillar>(context, listen: false)
        .screen[Provider.of<Tillar>(context, listen: false).userniIndex()!]
        .password
        .toString(),
  );

  @override
  void initState() {
    usercontroller = TextEditingController(text: "");
    emailcontroller = TextEditingController();
    passwodcontroller = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    usercontroller.dispose();
    emailcontroller.dispose();
    passwodcontroller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final asosiyprovydir = context.watch<Tillar>();
    final myTheme = Theme.of(context).extension<AppTheme>()!;
    return (asosiyprovydir.userMalumot == null)
        ? SizedBox()
        : Column(
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                height: 150,
                child: Card(
                  child: Row(
                    children: [
                      SizedBox(
                        width: 130,
                        height: 150,
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: CircleAvatar(
                            child: Padding(
                              padding: const EdgeInsets.all(25),
                              child: Text(
                                asosiyprovydir
                                    .screen[asosiyprovydir.userniIndex()!]
                                    .username
                                    .substring(0, 1),
                                style: TextStyle(fontSize: 30),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 200,
                        child: Column(
                          mainAxisAlignment: .center,
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              maxLines: 1,
                              asosiyprovydir
                                  .screen[asosiyprovydir.userniIndex()!]
                                  .username,
                              style: TextStyle(fontSize: 18),
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 5),
                            Text(
                              maxLines: 1,
                              asosiyprovydir
                                  .screen[asosiyprovydir.userniIndex()!]
                                  .email,
                              style: TextStyle(
                                fontSize: 18,
                                color: myTheme.priceDiscount,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              (!asosiyprovydir.tahrilash)
                  ? Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              asosiyprovydir.tarjima(tillar[11]),
                              style: TextStyle(color: myTheme.priceDiscount),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: 60,
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 15, top: 15),
                              child: Text(
                                asosiyprovydir
                                    .screen[asosiyprovydir.userniIndex()!]
                                    .username,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Text(
                              asosiyprovydir.tarjima(tillar[12]),
                              style: TextStyle(color: myTheme.priceDiscount),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: 60,
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 15, top: 15),
                              child: Text(
                                asosiyprovydir
                                    .screen[asosiyprovydir.userniIndex()!]
                                    .email,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Text(
                              asosiyprovydir.tarjima(tillar[6]),
                              style: TextStyle(color: myTheme.priceDiscount),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: 60,
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 15, top: 15),
                              child: Text(
                                asosiyprovydir
                                    .screen[asosiyprovydir.userniIndex()!]
                                    .password,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: .center,
                          children: [
                            SizedBox(
                              height: 50,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: myTheme.onSurface,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                onPressed: () =>
                                    asosiyprovydir.tahrilangOzgatir(true),
                                child: Text(
                                  asosiyprovydir.tarjima(profilList[4]),
                                ),
                              ),
                            ),
                            SizedBox(width: 20),
                            SizedBox(
                              width: 140,
                              height: 50,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  side: BorderSide(color: Colors.red),
                                  foregroundColor: Colors.red,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                onPressed: () async {
                                  asosiyprovydir.ozarganUser("");
                                  Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const ScreenSpalash(),
                                    ),
                                    (Route<dynamic> route) => false,
                                  );
                                },
                                child: Text(
                                  asosiyprovydir.tarjima(profilList[5]),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                  : Form(
                      key: formKey,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: usercontroller,
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              labelText: asosiyprovydir.holatAniqlash(11),
                              border: OutlineInputBorder(),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "${asosiyprovydir.holatAniqlash(11)} kiriting";
                              } else {
                                return null;
                              }
                            },
                          ),
                          SizedBox(height: 25),
                          TextFormField(
                            controller: emailcontroller,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              labelText: asosiyprovydir.holatAniqlash(12),
                              border: OutlineInputBorder(),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "${asosiyprovydir.holatAniqlash(12)} kiriting";
                              } else {
                                return null;
                              }
                            },
                          ),
                          SizedBox(height: 25),
                          TextFormField(
                            controller: passwodcontroller,
                            obscureText: obscureText,
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    obscureText = !obscureText;
                                  });
                                },
                                icon: Icon(
                                  (obscureText)
                                      ? Icons.remove_red_eye
                                      : Icons.visibility_off,
                                ),
                              ),
                              labelText: asosiyprovydir.holatAniqlash(6),
                              border: OutlineInputBorder(),
                            ),

                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "${asosiyprovydir.holatAniqlash(6)} ${asosiyprovydir.holatAniqlash(1)}";
                              } else {
                                return null;
                              }
                            },
                          ),
                          SizedBox(height: 30),
                          SizedBox(
                            height: 55,
                            width: MediaQuery.of(context).size.width * 0.9,
                            child: Row(
                              mainAxisAlignment: .center,
                              children: [
                                SizedBox(
                                  width: 140,
                                  height: 50,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      foregroundColor: myTheme.onSurface,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    onPressed: () {
                                      if (formKey.currentState!.validate()) {
                                        Model model = Model(
                                          id: "",
                                          username: usercontroller.text,
                                          email: emailcontroller.text,
                                          password: passwodcontroller.text,
                                          confirmPassword:
                                              passwodcontroller.text,
                                        );
                                        asosiyprovydir.taxrilngUser(model);
                                        asosiyprovydir.tahrilangOzgatir(false);
                                      }
                                    },
                                    child: Text(
                                      asosiyprovydir.tarjima(profilList[6]),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 20),
                                SizedBox(
                                  width: 140,
                                  height: 50,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      side: BorderSide(color: Colors.red),
                                      foregroundColor: Colors.red,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    onPressed: () {
                                      asosiyprovydir.tahrilangOzgatir(false);
                                    },
                                    child: Text(
                                      asosiyprovydir.tarjima(profilList[5]),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
            ],
          );
  }
}
