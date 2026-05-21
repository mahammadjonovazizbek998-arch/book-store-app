
import 'package:bookstore_app/ui/ruyhatdan_otish/screen_sing_in.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../model/model.dart';
import '../../provaydir/till.dart';
import '../../theme_data/app_theme.dart';
import '../screens/screen_home.dart';

class ScreenRegister extends StatefulWidget {
  const ScreenRegister({super.key});

  @override
  State<ScreenRegister> createState() => _ScreenRegisterState();
}

class _ScreenRegisterState extends State<ScreenRegister> {
  bool obscureText = true;
  bool obscureText1 = true;
  final formKey = GlobalKey<FormState>();
  late TextEditingController usercontroller = TextEditingController();
  late TextEditingController emailcontroller = TextEditingController();
  late TextEditingController passwodcontroller = TextEditingController();
  late TextEditingController cpasswordcontroller = TextEditingController();

  @override
  void initState() {
    usercontroller = TextEditingController();
    emailcontroller = TextEditingController();
    passwodcontroller = TextEditingController();
    cpasswordcontroller = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    usercontroller.dispose();
    emailcontroller.dispose();
    passwodcontroller.dispose();
    cpasswordcontroller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Tillar>(context);
    final myTheme = Theme.of(context).extension<AppTheme>()!;
    return SafeArea(
      child: provider.isLoading
          ? Center(child: CircularProgressIndicator())
          : Scaffold(
              backgroundColor: myTheme.background,
              appBar: AppBar(
                backgroundColor: myTheme.background,
                title: Text(provider.holatAniqlash(9)),
                centerTitle: true,
              ),
              body: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(left: 20, right: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 40, top: 100),
                        child: Text(
                          textAlign: TextAlign.center,
                          provider.holatAniqlash(10),
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                      Form(
                        key: formKey,
                        child: Column(
                          children: [
                            TextFormField(
                              controller: usercontroller,
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                labelText: provider.holatAniqlash(11),
                                border: OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "${provider.holatAniqlash(11)} kiriting";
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
                                labelText: provider.holatAniqlash(12),
                                border: OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "${provider.holatAniqlash(12)} kiriting";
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
                                border: OutlineInputBorder(),
                              ),
      
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "${provider.holatAniqlash(6)} ${provider.holatAniqlash(1)}";
                                } else {
                                  return null;
                                }
                              },
                            ),
                            SizedBox(height: 25),
                            TextFormField(
                              controller: cpasswordcontroller,
                              obscureText: obscureText1,
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      obscureText1 = !obscureText1;
                                    });
                                  },
                                  icon: Icon(
                                    (obscureText1)
                                        ? Icons.remove_red_eye
                                        : Icons.visibility_off,
                                  ),
                                ),
                                labelText: provider.holatAniqlash(14),
                                border: OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "${provider.holatAniqlash(14)} ${provider.holatAniqlash(13)}";
                                } else {
                                  return null;
                                }
                              },
                            ),
                            SizedBox(height: 30),
                            SizedBox(
                              height: 55,
                              width: MediaQuery.of(context).size.width * 0.9,
                              child: ElevatedButton(
                                onPressed: () async {
                                  if (formKey.currentState!.validate()) {
                                    if (passwodcontroller.text ==
                                        cpasswordcontroller.text) {
                                      final tillarProvider = context.read<Tillar>();

                                      Model model = Model(
                                        username: usercontroller.text,
                                        email: emailcontroller.text,
                                        password: passwodcontroller.text,
                                        confirmPassword: cpasswordcontroller.text, id: '',
                                      );
                                      try {
                                        await tillarProvider.addUser(model,);
                                        if (!mounted) return;
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ScreenHome())
                                        );
                                      } catch (r) {
                                        if (!mounted) return;
                                        await showDialog(
                                          context: context,
                                          builder: (context) => AlertDialog(
                                            title: const Text(
                                              "Xatolik yuz berdi",
                                            ),
                                            content: const Text(
                                              "Malumot uzatishda xatolik yuz berdi iltmos tamoqni tekshring",
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () {
                                                  Navigator.pop(context);
                                                },
                                                child: const Text("OK"),
                                              ),
                                            ],
                                          ),
                                        );
                                      }finally{
                                        if(mounted){
                                          tillarProvider .isLoadingOzgatir(
                                            false);}
                                      }
                                    } else {
                                      emailcontroller.clear();
                                      usercontroller.clear();
                                      passwodcontroller.clear();
                                      cpasswordcontroller.clear();
                                    }
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: myTheme.loginButton,
                                  foregroundColor: myTheme.loginButtonText,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: Text(
                                  provider.holatAniqlash(9),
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
                    Text(provider.holatAniqlash(15)),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ScreenSingIn()),
                        );
                      },
                      child: Text(
                        provider.holatAniqlash(16),
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
