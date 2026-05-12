import 'package:bookstore_app/iu/screens/savat/til.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../provaydir/savat_provydir.dart';
import '../../../provaydir/till.dart';
import 'componet/savta_componet.dart';

class Savat extends StatefulWidget {
  const Savat({super.key});

  @override
  State<Savat> createState() => _SavatState();
}

class _SavatState extends State<Savat> {
  @override
  Widget build(BuildContext context) {
    final pechsprovydir = Provider.of<Savat_provydir>(context);
    final asosiytil = Provider.of<Tillar>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          asosiytil.tarjima(savat_til[0]),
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
              itemCount: (pechsprovydir.Svad_p.isEmpty)
                  ? 1
                  : pechsprovydir.Svad_p.length,
              itemBuilder: (context, index) {
                if (pechsprovydir.Svad_p.isEmpty) {
                  return SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height * 0.51,
                    child:Center(child: Text(asosiytil.tarjima(savat_til[1])),),
                  );
                }else{
                  return SavtaComponet(holat: pechsprovydir.Svad_p[index],);
                }
              },
            ),
          ),
          Container(
            height: MediaQuery.of(context).size.height * 0.3,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              shape: BoxShape.rectangle,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    asosiytil.tarjima(savat_til[2]),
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
                            " ${asosiytil.tarjima(savat_til[0])} :",
                            style: TextStyle(fontSize: 17),
                          ),
                          Text(
                            " ${pechsprovydir.kiton_soni()}",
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
                            " ${asosiytil.tarjima(savat_til[3])}",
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
                        " ${asosiytil.tarjima(savat_til[4])} :",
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
                            " ${asosiytil.tarjima(savat_til[3])}",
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
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: .min,
                        children: [
                          Icon(Icons.credit_card, color: Colors.black),
                          SizedBox(width: 5),
                          Text(
                            asosiytil.tarjima(savat_til[5]),
                            style: TextStyle(fontSize: 19, color: Colors.black),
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
