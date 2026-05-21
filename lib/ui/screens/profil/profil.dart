import 'package:bookstore_app/ui/screens/profil/profil_list.dart';
import 'package:bookstore_app/provaydir/till.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../theme_data/app_theme.dart';
import 'componet/cadir_bol.dart';
import 'componet/kutubXona.dart';

class Profil extends StatefulWidget {
  const Profil({super.key});

  @override
  State<Profil> createState() => _ProfilState();
}

class _ProfilState extends State<Profil> {
  final List<String> cities = ['UZB', 'ING', 'RU'];

  @override
  Widget build(BuildContext context) {
    final asosiyprovydir = context.watch<Tillar>();
    final myTheme=Theme.of(context).extension<AppTheme>()!;
    return asosiyprovydir.userBool?Center(child: CircularProgressIndicator(),):
      Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text(
          asosiyprovydir.tarjima(profilList[0]),
          style: TextStyle(fontSize: 22),
        ),
        actions: [
          DropdownButton<String>(
            value: asosiyprovydir.selectedCity,
            icon: const Icon(Icons.arrow_drop_down),
            onChanged: (String? newValue) {
              setState(() {
                asosiyprovydir.selectedCity = newValue!;
                asosiyprovydir.ozgaragnTill(newValue);
              });
            },
            items: cities.map<DropdownMenuItem<String>>((String city) {
              return DropdownMenuItem<String>(value: city, child: Text(city));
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
            onPressed: () => asosiyprovydir.kunTunY(!asosiyprovydir.rechim),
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
                        onPressed: () => asosiyprovydir.chipHolatOzgartir(0),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: (asosiyprovydir.chipHolat == 0)
                              ? myTheme.selected
                              : myTheme.unselected,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          asosiyprovydir.tarjima(profilList[1]),
                          style: TextStyle(
                            color: (asosiyprovydir.chipHolat == 0)
                                ? myTheme.selectedText
                                : myTheme.unselectedText,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.42,
                      child: OutlinedButton(
                        onPressed: () => asosiyprovydir.chipHolatOzgartir(1),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: (asosiyprovydir.chipHolat == 1)
                              ? myTheme.selected
                              : myTheme.unselected,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          asosiyprovydir.tarjima(profilList[2]),
                          style: TextStyle(
                            color: (asosiyprovydir.chipHolat == 1)
                                ? myTheme.selectedText
                                : myTheme.unselectedText,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (asosiyprovydir.chipHolat == 0)
            SliverPadding(
              padding: EdgeInsets.only(left: 15, right: 15, top: 25),
              sliver: SliverToBoxAdapter(child: MeningKomponentim()),
            ),
          if (asosiyprovydir.chipHolat == 1)
            SliverPadding(
              padding: EdgeInsets.only(left: 15, right: 15, top: 25),
              sliver: SliverToBoxAdapter(child: Kutubxona(),),
            ),
        ],
      ),
    );
  }
}
