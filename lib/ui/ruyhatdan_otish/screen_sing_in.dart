
import 'package:bookstore_app/ui/ruyhatdan_otish/screen_register.dart';
import 'package:bookstore_app/ui/screens/screen_home.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provaydir/till.dart';
import '../../theme_data/app_theme.dart';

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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<Tillar>().getUser();
    });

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
    final provider = context.watch<Tillar>();
    final myTheme=Theme.of(context).extension<AppTheme>()!;
    return provider.userBool?Center(child: CircularProgressIndicator(),):
      Scaffold(
      backgroundColor: myTheme.background,
      appBar: AppBar(
        backgroundColor:myTheme.background,
        title: Text(provider.holatAniqlash(3)),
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
                child: Text(provider.holatAniqlash(4), style: TextStyle(fontSize: 18)),
              ),
              Form(
                key: formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: usercontroller,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: provider.holatAniqlash(5),
                        errorText: errorEmyil,
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "${provider.holatAniqlash(5)}  ${provider.holatAniqlash(12)}";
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
                        labelText: provider.holatAniqlash(6),
                        errorText: erorPaol,
                        border: OutlineInputBorder(),
                      ),

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "${provider.holatAniqlash(6)} ${provider.holatAniqlash(14)}";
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
                            int index = provider.screen.indexWhere(
                              (qiymat) =>
                                  qiymat.email == usercontroller.text ||
                                  qiymat.username == usercontroller.text,
                            );
                            if (index != -1) {
                              if (provider.screen[index].password ==
                                  passwodcontroller.text) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ScreenHome(),
                                  ),
                                );
                                provider.ozarganUser(provider.screen[index].id!);
                              } else {
                                setState(() {
                                  passwodcontroller.clear();
                                  erorPaol =
                                      "${provider.holatAniqlash(6)} ${provider.holatAniqlash(17)}";
                                });
                              }
                            } else {
                              setState(() {
                                usercontroller.clear();
                                passwodcontroller.clear();
                                errorEmyil =
                                    "${provider.holatAniqlash(5)} ${provider.holatAniqlash(17)}";
                              });
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:myTheme.loginButton,
                          foregroundColor: myTheme.loginButtonText,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          provider.holatAniqlash(7),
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
        color: myTheme.background,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(provider.holatAniqlash(8)),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ScreenRegister()),
                );
              },
              child: Text(
                provider.holatAniqlash(7),
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
