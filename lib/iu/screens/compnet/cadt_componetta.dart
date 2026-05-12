import 'package:bookstore_app/iu/screens/Asosiy/provydir/provaydir.dart';
import 'package:bookstore_app/model/listlar/kkitob.dart';
import 'package:bookstore_app/model/model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../provaydir/till.dart';

import 'holati.dart';

class CadtComponetta extends StatelessWidget {
  int index;

  CadtComponetta({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final asosiyProv = Provider.of<Asosiy_Provaydir>(context);
    final prov = Provider.of<Tillar>(context);
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HolatiKitob(model: asosiyProv.Eng_Yaxshi_Takliflart[index]),
          ),
        );
      },
      child: Card(
        child: Row(
          children: [
            Container(
              width: MediaQuery.of(context).size.width * 0.35,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    asosiyProv.Eng_Yaxshi_Takliflart[index].rasim,
                  ),
                  fit: BoxFit.fill,
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomLeft: Radius.circular(12),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        prov.tarjima(
                          asosiyProv.Eng_Yaxshi_Takliflart[index].Janri,
                        ),
                        style: TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                      Text(
                        prov.tarjima(
                          asosiyProv.Eng_Yaxshi_Takliflart[index].nomi,
                        ),
                        style: TextStyle(fontSize: 20),
                      ),
                      Text(
                        prov.tarjima(
                          asosiyProv.Eng_Yaxshi_Takliflart[index].Mualif,
                        ),
                        style: TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                    ],
                  ),
                  (asosiyProv.Eng_Yaxshi_Takliflart[index].chegirma != null)
                      ? Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${asosiyProv.Eng_Yaxshi_Takliflart[index].narhi * (1 - (asosiyProv.Eng_Yaxshi_Takliflart[index].chegirma! / 100))}"
                                      .toString(),
                                  style: TextStyle(
                                    fontSize: 18,
                                  ),
                                ),
                                Text(
                                  "${asosiyProv.Eng_Yaxshi_Takliflart[index].narhi}",

                                  style: TextStyle(fontSize: 14,decoration: TextDecoration.lineThrough,
                                    color: Colors.black54,),
                                ),

                              ],
                            ),
                            SizedBox(width: 60),
                            Container(
                              alignment: Alignment.center,
                              width: 60,
                              height: 30,
                              child: Text(
                                "${asosiyProv.Eng_Yaxshi_Takliflart[index].chegirma}%",
                                style: TextStyle(fontSize: 18),
                              ),
                              decoration: BoxDecoration(
                                color: Colors.redAccent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ],
                        )
                      : Text(
                          asosiyProv.Eng_Yaxshi_Takliflart[index].narhi
                              .toString(),
                          style: TextStyle(fontSize: 18),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Yangi_Kitoblar_Card extends StatelessWidget {
  Kitob holat;

  Yangi_Kitoblar_Card({super.key, required this.holat});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Tillar>(context);
    return SizedBox(
      width: 180,
      height: 260,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HolatiKitob(model: holat),
            ),
          );
        },
        child: Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 140,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(holat.rasim),
                    fit: BoxFit.fill,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      provider.tarjima(holat.Janri),
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                    Text(maxLines: 1,
                      provider.tarjima(holat.nomi),
                      style: TextStyle(fontSize: 20,overflow: TextOverflow.ellipsis),
                    ),
                    Text(
                      provider.tarjima(holat.Mualif),
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class KutilgaK_componta extends StatelessWidget {
  int index;

  KutilgaK_componta({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final asosiyProv = Provider.of<Asosiy_Provaydir>(context);
    final provider = Provider.of<Tillar>(context);
    return SizedBox(
      width: 180,
      height: 310,
      child: GestureDetector(
        onTap: () {},
        child: Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 140,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(yangiKitoblar[index].rasim),
                    fit: BoxFit.fill,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      provider.tarjima(yangiKitoblar[index].Janir),
                      maxLines: 1,
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                    Text(
                      provider.tarjima(yangiKitoblar[index].nomi),
                      maxLines: 1,
                      style: TextStyle(fontSize: 20),
                    ),
                    Text(
                      provider.tarjima(yangiKitoblar[index].Mualif),
                      maxLines: 1,
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 15),
                    child: Container(
                      width: 140,
                      height: 40,
                      alignment: Alignment.center,
                      child: Text(asosiyProv.qolganVaqtniHisobla(index)),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
