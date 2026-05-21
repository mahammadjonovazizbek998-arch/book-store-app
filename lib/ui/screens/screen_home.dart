
import 'package:bookstore_app/ui/screens/savat/savat.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provaydir/savat_provydir.dart';
import '../../provaydir/till.dart';
import '../../theme_data/app_theme.dart';
import 'Asosiy/Asosiy.dart';
import 'Janrlar/Kategoriyalar.dart';
import 'profil/Profil.dart';


class ScreenHome extends StatefulWidget {
  const ScreenHome({super.key});

  @override
  State<ScreenHome> createState() => _ScreenHomeState();
}

class _ScreenHomeState extends State<ScreenHome> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<Tillar>().getFerbas();
    });
    super.initState();
  }
  List<Widget> pegs=[
    Asosiy(),
    Kategoriyalar(),
    Savat(),
    Profil()
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<Tillar>();
    final svatProvydir = context.watch<SavatProvydir>();
    final myTheme=Theme.of(context).extension<AppTheme>()!;
    return provider.isGEtFerbas?
        Center(child: CircularProgressIndicator(),):
      Scaffold(
      body: pegs[svatProvydir.selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        currentIndex: svatProvydir.selectedIndex,
        onTap: svatProvydir.botiNBArAlmashtir,
        selectedItemColor: myTheme.bottomNavSelected,
        unselectedItemColor:myTheme.bottomNavUnselected,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/img_2.png",
              width: 25,
              color: svatProvydir.selectedIndex == 0 ?  myTheme.bottomNavSelected:myTheme.bottomNavUnselected ,
            ),
            label: provider.holatAniqlash(18),
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/img_3.png",
              width: 25,
              color: svatProvydir.selectedIndex == 1 ? myTheme.bottomNavSelected:myTheme.bottomNavUnselected,
            ),
            label: provider.holatAniqlash(19),
          ),
          BottomNavigationBarItem(
            icon:SizedBox(width: 30,
              child: Stack(
                  children:[ Image.asset(width: 25,
                    "assets/img_4.png",
                    color: svatProvydir.selectedIndex == 2 ? myTheme.bottomNavSelected:myTheme.bottomNavUnselected,
                  ),
                    Positioned(bottom: 0,right: 0,
                      child: Container(width: 15,height: 16,decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),color: Colors.red,),
                        alignment: Alignment.center,
                        child: Text("${svatProvydir.svadP.length}",style: TextStyle(color: Colors.white,fontSize: 10),),),
                    )
                  ]
              ),
            ),
            label: provider.holatAniqlash(20),
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/img_5.png",
              width: 25,
              color: svatProvydir.selectedIndex == 3 ?myTheme.bottomNavSelected:myTheme.bottomNavUnselected,
            ),
            label: provider.holatAniqlash(21),
          ),
        ],
      ),
    );
  }
}

