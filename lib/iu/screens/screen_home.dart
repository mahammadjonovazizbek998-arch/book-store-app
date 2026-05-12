import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provaydir/savat_provydir.dart';
import '../../provaydir/till.dart';
import 'Asosiy/Asosiy.dart';
import 'Janrlar/Kategoriyalar.dart';
import 'profil/Profil.dart';
import 'savat/Savat.dart';

class ScreenHome extends StatefulWidget {
  const ScreenHome({super.key});

  @override
  State<ScreenHome> createState() => _ScreenHomeState();
}

class _ScreenHomeState extends State<ScreenHome> {
  List<Widget> pegs=[
    Asosiy(),
    Kategoriyalar(),
    Savat(),
    Profil()
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Tillar>(context);
    final svat_p=Provider.of<Savat_provydir>(context);
    return Scaffold(
      body: pegs[svat_p.selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        currentIndex: svat_p.selectedIndex,
        onTap: svat_p.BotiNBArAlmashtir,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/img_2.png",
              width: 25,
              color: svat_p.selectedIndex == 0 ? Colors.black : Colors.black54,
            ),
            label: provider.Holat(18),
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/img_3.png",
              width: 25,
              color: svat_p.selectedIndex == 1 ? Colors.black : Colors.black54,
            ),
            label: provider.Holat(19),
          ),
          BottomNavigationBarItem(
            icon:SizedBox(width: 30,
              child: Stack(
                  children:[ Image.asset(width: 25,
                    "assets/img_4.png",
                    color: svat_p.selectedIndex == 2 ? Colors.black : Colors.black54,
                  ),
                    Positioned(bottom: 0,right: 0,
                      child: Container(width: 15,height: 16,decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),color: Colors.red,),
                        alignment: Alignment.center,
                        child: Text("${svat_p.Svad_p.length}",style: TextStyle(color: Colors.white,fontSize: 10),),),
                    )
                  ]
              ),
            ),
            label: provider.Holat(20),
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/img_5.png",
              width: 25,
              color: svat_p.selectedIndex == 3 ? Colors.black : Colors.black54,
            ),
            label: provider.Holat(21),
          ),
        ],
      ),
    );
  }
}
