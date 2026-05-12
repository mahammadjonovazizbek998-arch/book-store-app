import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../model/listlar/tillar.dart';
import '../../../../model/model.dart';
import '../../../../model/screen.dart';
import '../../../../provaydir/till.dart';
import '../profil_list.dart';

class MeningKomponentim extends StatefulWidget {
  MeningKomponentim({super.key});

  @override
  State<MeningKomponentim> createState() => _MeningKomponentimState();
}

class _MeningKomponentimState extends State<MeningKomponentim> {
  bool obscureText = true;

  final formKey = GlobalKey<FormState>();
  late TextEditingController usercontroller = TextEditingController();
  late TextEditingController emailcontroller = TextEditingController();
  late TextEditingController passwodcontroller = TextEditingController();

  void initState() {
    usercontroller = TextEditingController();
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
    final asosiyprovydir = Provider.of<Tillar>(context);
    return Column(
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
                          Screen[asosiyprovydir.user_malumot!].Username
                              .substring(0, 1),
                          style: TextStyle(fontSize: 30),
                        ),
                      ),
                    ),
                  ),
                ),
                Column(
                  mainAxisAlignment: .center,
                  crossAxisAlignment: .start,
                  children: [
                    SizedBox(
                      width: 200,
                      child: Text(
                        maxLines: 1,
                        Screen[asosiyprovydir.user_malumot!].Username,
                        style: TextStyle(fontSize: 18),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(height: 5),
                    SizedBox(
                      width: 200,
                      child: Text(
                        maxLines: 1,
                        Screen[asosiyprovydir.user_malumot!].Email,
                        style: TextStyle(fontSize: 18, color: Colors.black54),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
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
                        style: TextStyle(color: Colors.black54),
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
                          Screen[asosiyprovydir.user_malumot!].Username,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text(
                        asosiyprovydir.tarjima(tillar[12]),
                        style: TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: 60,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 15, top: 15),
                        child: Text(Screen[asosiyprovydir.user_malumot!].Email),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text(
                        asosiyprovydir.tarjima(tillar[6]),
                        style: TextStyle(color: Colors.black54),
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
                          Screen[asosiyprovydir.user_malumot!].Password,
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
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () => asosiyprovydir.tahrilang(true),
                          child: Text(asosiyprovydir.tarjima(profil_list[4])),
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
                            asosiyprovydir.Ozargan_User(null);
                          },
                          child: Text(asosiyprovydir.tarjima(profil_list[5])),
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
                        labelText: asosiyprovydir.Holat(11),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "${asosiyprovydir.Holat(11)} kiriting";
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
                        labelText: asosiyprovydir.Holat(12),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "${asosiyprovydir.Holat(12)} kiriting";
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
                        labelText: asosiyprovydir.Holat(6),
                        border: OutlineInputBorder(),
                      ),

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "${asosiyprovydir.Holat(6)} ${asosiyprovydir.Holat(1)}";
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
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  Model model = Model(
                                    Username: usercontroller.text,
                                    Email: emailcontroller.text,
                                    Password: passwodcontroller.text,
                                    Confirm_Password: passwodcontroller.text,
                                  );
                                  Screen[asosiyprovydir.user_malumot!] = model;
                                  asosiyprovydir.tahrilang(false);
                                }
                              },
                              child: Text(
                                asosiyprovydir.tarjima(profil_list[6]),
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
                                asosiyprovydir.tahrilang(false);
                              },
                              child: Text(
                                asosiyprovydir.tarjima(profil_list[5]),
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
    ;
  }
}
