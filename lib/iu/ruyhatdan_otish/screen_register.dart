
import 'package:bookstore_app/iu/ruyhatdan_otish/screen_sing_in.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../model/model.dart';
import '../../model/screen.dart';
import '../../provaydir/till.dart';
import '../screens/Asosiy/Asosiy.dart';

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
    return Scaffold(backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white,
          title: Text(provider.Holat(9)), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 20, right: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 40, top: 100),
                child: Text(textAlign: TextAlign.center,
                  provider.Holat(10),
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
                        labelText: provider.Holat(11),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "${provider.Holat(11)} kiriting";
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
                        labelText: provider.Holat(12),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "${provider.Holat(12)} kiriting";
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
                        border: OutlineInputBorder(),
                      ),

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "${provider.Holat(6)} ${provider.Holat(1)}";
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
                        labelText: provider.Holat(14),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "${provider.Holat(14)} ${provider.Holat(13)}";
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
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                          if(passwodcontroller.text==cpasswordcontroller.text){
                            Model model = Model(
                              Username: usercontroller.text,
                              Email: emailcontroller.text,
                              Password: passwodcontroller.text,
                              Confirm_Password: cpasswordcontroller.text,
                            );
                            Screen.add(model);
                            provider.Ozargan_User(Screen.length-1);
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>Asosiy()));
                          }else{
                            emailcontroller.clear();
                            usercontroller.clear();
                            passwodcontroller.clear();
                            cpasswordcontroller.clear();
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
                        child: Text(provider.Holat(9), style: TextStyle(fontSize: 18)),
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
            Text(provider.Holat(15)),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ScreenSingIn()),
                );
              },
              child: Text(
                provider.Holat(16),
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
