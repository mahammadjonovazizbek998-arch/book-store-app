
import 'package:bookstore_app/ui/ruyhatdan_otish/screen_register.dart';
import 'package:bookstore_app/ui/ruyhatdan_otish/screen_sing_in.dart';
import 'package:bookstore_app/provaydir/till.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../ThemeData/app_theme.dart';

class ScreenSpalash extends StatefulWidget {
  const ScreenSpalash({super.key});

  @override
  State<ScreenSpalash> createState() => _ScreenSpalashState();
}

class _ScreenSpalashState extends State<ScreenSpalash>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> unIcon;
  late Animation<double> bgImage;
  late Animation<double> bgText;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 5),
    );
    unIcon = CurvedAnimation(
      parent: controller,
      curve: Interval(0.0, 0.3, curve: Curves.easeOut),
    );
    bgImage = CurvedAnimation(
      parent: controller,
      curve: Interval(0.3, 0.7, curve: Curves.easeOut),
    );
    bgText = CurvedAnimation(
      parent: controller,
      curve: Interval(0.7, 1.0, curve: Curves.bounceOut),
    );
    controller.forward(from: 0);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Tillar>(context,);
    final myTheme = Theme.of(context).extension<AppTheme>()!;
    return Scaffold(
      body: Stack(
        children: [
          AnimatedBuilder(
            animation: controller,
            builder: (context, _) {
              return Opacity(
                opacity: bgImage.value,
                child: SizedBox(child: Image.asset("assets/img.png")),
              );
            },
          ),
          AnimatedBuilder(
            animation: controller,
            builder: (context, _) {              return Opacity(
                opacity: unIcon.value,
                child: Center(
                  child:Container(
alignment: .center,
                    height: 200,
                    width: 200,
                    decoration: BoxDecoration(borderRadius:BorderRadius.circular(100),color: myTheme.onSurface ),
                    child: Row(mainAxisAlignment: .center,
                      children: [Image.asset("assets/iconka2.png",color: myTheme.iconColor,width: 50,),
                      SizedBox(width: 5,),
                      Image.asset("assets/iconka_!.png",color: myTheme.iconColor,width: 50,),],),
                  )
                ),
              );
            },
          ),
          AnimatedBuilder(
            animation: controller,
            builder: (context, _) {
              return Opacity(
                opacity: bgText.value,
                child: Padding(
                  padding: const EdgeInsets.only(right: 20, left: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16),
                        provider.holatAniqlash(0),
                      ),
                      SizedBox(height: 40),
                      SizedBox(
                        width: MediaQuery
                            .of(context)
                            .size
                            .width * 0.9,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(
                                builder: (context) => ScreenSingIn()));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: myTheme.loginButton,
                            foregroundColor: myTheme.loginButtonText,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(10),
                            ),
                          ),
                          child: Text(
                            provider.holatAniqlash(1),
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 15, bottom: 30),
                        child: SizedBox(
                          width: MediaQuery
                              .of(context)
                              .size
                              .width * 0.9,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(
                                  builder: (context) => ScreenRegister()));
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: myTheme.registerButton,
                              foregroundColor: myTheme.onRegisterButton,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(10),
                              ),
                            ),
                            child: Text(
                              provider.holatAniqlash(2),
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
