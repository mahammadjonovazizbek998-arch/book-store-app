
import 'package:bookstore_app/iu/ruyhatdan_otish/screen_register.dart';
import 'package:bookstore_app/iu/screens/screen_home.dart';
import 'package:bookstore_app/model/screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provaydir/till.dart';

class ScreenSingIn extends StatefulWidget {
  const ScreenSingIn({super.key});

  @override
  State<ScreenSingIn> createState() => _ScreenSingInState();
}

class _ScreenSingInState extends State<ScreenSingIn> {
  late TextEditingController usercontroller = TextEditingController();
  late TextEditingController passwodcontroller = TextEditingController();
  bool obscureText1 = true;
  String? errorEmyil;
  String? erorPaol;
  final formKey = GlobalKey<FormState>();
  bool obscureText = true;

  @override
  void initState() {
    usercontroller = TextEditingController();
    passwodcontroller = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    usercontroller.dispose();
    passwodcontroller.dispose();
    super.dispose();
    errorEmyil = null;
    erorPaol = null;
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Tillar>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(provider.Holat(3)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 40, top: 170),
                child: Text(provider.Holat(4), style: TextStyle(fontSize: 18)),
              ),
              Form(
                key: formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: usercontroller,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: provider.Holat(5),
                        errorText: errorEmyil,
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "${provider.Holat(5)}  ${provider.Holat(12)}";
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
                        labelText: provider.Holat(6),
                        errorText: erorPaol,
                        border: OutlineInputBorder(),
                      ),

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "${provider.Holat(6)} ${provider.Holat(14)}";
                        } else {
                          return null;
                        }
                      },
                    ),
                    SizedBox(height: 40),
                    SizedBox(
                      height: 55,
                      width: MediaQuery.of(context).size.width * 0.9,
                      child: ElevatedButton(
                        onPressed: () {
                          erorPaol = null;
                          errorEmyil = null;
                          if (formKey.currentState!.validate()) {
                            int index = Screen.indexWhere(
                              (qiymat) =>
                                  qiymat.Email == usercontroller.text ||
                                  qiymat.Username == usercontroller.text,
                            );
                            if (index != -1) {
                              if (Screen[index].Password ==
                                  passwodcontroller.text) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ScreenHome(),
                                  ),
                                );
                                provider.Ozargan_User(index);
                              } else {
                                setState(() {
                                  passwodcontroller.clear();
                                  erorPaol =
                                      "${provider.Holat(6)} ${provider.Holat(17)}";
                                });
                              }
                            } else {
                              setState(() {
                                usercontroller.clear();
                                passwodcontroller.clear();
                                errorEmyil =
                                    "${provider.Holat(5)} ${provider.Holat(17)}";
                              });
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          provider.Holat(7),
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(provider.Holat(8)),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ScreenRegister()),
                );
              },
              child: Text(
                provider.Holat(7),
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
