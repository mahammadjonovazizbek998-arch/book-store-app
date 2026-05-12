import 'package:bookstore_app/iu/screens/profil/profil_list.dart';
import 'package:bookstore_app/provaydir/till.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'componet/cadir bol.dart';

class Profil extends StatefulWidget {
  const Profil({super.key});

  @override
  State<Profil> createState() => _ProfilState();
}

class _ProfilState extends State<Profil> {

  final List<String> cities = [
    'UZB',
    'ING',
    'RU',
  ];
  @override
  Widget build(BuildContext context) {
    final asosiyprovydir = Provider.of<Tillar>(context);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text(
          asosiyprovydir.tarjima(profil_list[0]),
          style: TextStyle(fontSize: 22),
        ),
        actions: [
          DropdownButton<String>(
            value: asosiyprovydir.selectedCity,
            icon: const Icon(Icons.arrow_drop_down),
            onChanged: (String? newValue) {
              setState(() {
                asosiyprovydir.selectedCity = newValue!;
                asosiyprovydir.Ozgaragn_till(newValue);
              });
            },
            items: cities.map<DropdownMenuItem<String>>((String city) {
              return DropdownMenuItem<String>(
                value: city,
                child: Text(city),
              );
            }).toList(),
          ),
          SizedBox(width: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: asosiyprovydir.rechim
                  ? Colors.white10
                  : Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: () => asosiyprovydir.kun_tun_y(!asosiyprovydir.rechim),
            child: (asosiyprovydir.rechim)
                ? Icon(Icons.bedtime, color: Colors.black)
                : Icon(Icons.wb_sunny, color: Colors.white),
          ),
          SizedBox(width: 5),
        ],
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: EdgeInsets.only(left: 15, right: 15, top: 20),
            sliver: SliverToBoxAdapter(
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.45,
                      child: OutlinedButton(
                        onPressed: () => asosiyprovydir.chip_holathoat(0),
                        child: Text(
                          asosiyprovydir.tarjima(profil_list[1]),
                          style: TextStyle(
                            color: (asosiyprovydir.chip_holat == 0)
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: (asosiyprovydir.chip_holat == 0)
                              ? Colors.black
                              : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    SizedBox(width: MediaQuery.of(context).size.width * 0.42,
                      child: OutlinedButton(
                        onPressed: () => asosiyprovydir.chip_holathoat(1),
                        child: Text(
                          asosiyprovydir.tarjima(profil_list[2]),
                          style: TextStyle(
                            color: (asosiyprovydir.chip_holat == 1)
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: (asosiyprovydir.chip_holat == 1)
                              ? Colors.black
                              : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),


                  ],
                ),
              ),
            ),
          ),
          if (asosiyprovydir.chip_holat == 0)
            SliverPadding(
              padding: EdgeInsets.only(left: 15, right: 15, top: 25),
              sliver: SliverToBoxAdapter(child: MeningKomponentim()),
            ),

        ],
      ),
    );
  }
}
