
import 'package:bookstore_app/ui/screens/savat/til.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../provaydir/savat_provydir.dart';
import '../../../provaydir/till.dart';
import '../../../theme_data/app_theme.dart';
import 'componet/savta_componet.dart';

class Savat extends StatefulWidget {
  const Savat({super.key});

  @override
  State<Savat> createState() => _SavatState();
}

class _SavatState extends State<Savat> {
  @override
  Widget build(BuildContext context) {
    final pechsprovydir =context.watch<SavatProvydir>();
    final asosiytil =context.watch<Tillar>();
    final myTheme=Theme.of(context).extension<AppTheme>()!;
    return pechsprovydir.savat?Center(child: CircularProgressIndicator(),):
      Scaffold(
      appBar: AppBar(
        title: Text(
          asosiytil.tarjima(savatTil[0]),
          style: TextStyle(fontSize: 22),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height * 0.51,
            child: ListView.builder(
              itemCount: (pechsprovydir.svadP.isEmpty)
                  ? 1
                  : pechsprovydir.svadP.length,
              itemBuilder: (context, index) {
                if (pechsprovydir.svadP.isEmpty) {
                  return SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height * 0.51,
                    child:Center(child: Text(asosiytil.tarjima(savatTil[1])),),
                  );
                }else{
                  return SavtaComponet(holat: pechsprovydir.svadP[index],);
                }
              },
            ),
          ),
          Container(
            height: MediaQuery.of(context).size.height * 0.3,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              color: myTheme.containerBg,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              shape: BoxShape.rectangle,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    asosiytil.tarjima(savatTil[2]),
                    style: TextStyle(fontSize: 22),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 15, left: 20, right: 20),
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            " ${asosiytil.tarjima(savatTil[0])} :",
                            style: TextStyle(fontSize: 17),
                          ),
                          Text(
                            " ${pechsprovydir.kitonSoni()}",
                            style: TextStyle(fontSize: 17),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            " ${pechsprovydir.ummiySumma()} ",
                            style: TextStyle(fontSize: 17),
                          ),
                          Text(
                            " ${asosiytil.tarjima(savatTil[3])}",
                            style: TextStyle(fontSize: 17),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 10, left: 20, right: 20),
                  child: Divider(height: 10),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 15, left: 20, right: 20),
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        " ${asosiytil.tarjima(savatTil[4])} :",
                        style: TextStyle(fontSize: 19),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            " ${pechsprovydir.ummiySumma()}  ",
                            style: TextStyle(fontSize: 19),
                          ),
                          Text(
                            " ${asosiytil.tarjima(savatTil[3])}",
                            style: TextStyle(fontSize: 19),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 29, left: 20, right: 20),
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: 53,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () =>pechsprovydir.sotibOlish(),
                      child: Row(
                        mainAxisSize: .min,
                        children: [
                          Icon(Icons.credit_card, color:myTheme.toPay),
                          SizedBox(width: 5),
                          Text(
                            asosiytil.tarjima(savatTil[5]),
                            style: TextStyle(fontSize: 19, color: myTheme.toPay),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
