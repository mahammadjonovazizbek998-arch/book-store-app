
import 'package:bookstore_app/ThemeData/app_theme.dart';
import 'package:bookstore_app/model/listlar/kkitob.dart';
import 'package:bookstore_app/model/model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../provaydir/till.dart';
import '../asosiy/provydir/provaydir.dart';
import 'holati.dart';

class CadtComponetta extends StatelessWidget {
  final int index;

  const CadtComponetta({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final asosiyProv = Provider.of<AsosiyProvaydir>(context,);
    final prov = Provider.of<Tillar>(context);
    final myTheme=Theme.of(context).extension<AppTheme>()!;
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                HolatiKitob(model: asosiyProv.engYaxshiTakliflart[index]),
          ),
        );
      },
      child: Card(color: myTheme.cardBackground,
        child: Row(
          children: [
            Container(
              width: MediaQuery.of(context).size.width * 0.35,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    asosiyProv.engYaxshiTakliflart[index].rasim,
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
                          asosiyProv.engYaxshiTakliflart[index].janri,
                        ),
                        style: TextStyle(fontSize: 16, color:myTheme.priceDiscount),
                      ),
                      Text(
                        prov.tarjima(
                          asosiyProv.engYaxshiTakliflart[index].nomi,
                        ),
                        style: TextStyle(fontSize: 20),
                      ),
                      Text(
                        prov.tarjima(
                          asosiyProv.engYaxshiTakliflart[index].mualif,
                        ),
                        style: TextStyle(fontSize: 16, color:myTheme.priceDiscount),
                      ),
                    ],
                  ),
                  (asosiyProv.engYaxshiTakliflart[index].chegirma != null)
                      ? Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${asosiyProv.engYaxshiTakliflart[index].narhi * (1 - (asosiyProv.engYaxshiTakliflart[index].chegirma! / 100))}"
                                      .toString(),
                                  style: TextStyle(fontSize: 18),
                                ),
                                Text(
                                  "${asosiyProv.engYaxshiTakliflart[index].narhi}",

                                  style: TextStyle(
                                    fontSize: 14,
                                    decoration: TextDecoration.lineThrough,
                                    color: myTheme.priceDiscount,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 60),
                            Container(
                              alignment: Alignment.center,
                              width: 60,
                              height: 30,
                              decoration: BoxDecoration(
                                color: Colors.redAccent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                "${asosiyProv.engYaxshiTakliflart[index].chegirma}%",
                                style: TextStyle(fontSize: 18),
                              ),
                            ),
                          ],
                        )
                      : Text(
                          asosiyProv.engYaxshiTakliflart[index].narhi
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

class YangiKitoblarCard extends StatelessWidget {
  final Kitob holat;

  const YangiKitoblarCard({super.key, required this.holat});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Tillar>(context);
    final myTheme=Theme.of(context).extension<AppTheme>()!;
    return SizedBox(
      width: 180,
      height: 260,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => HolatiKitob(model: holat)),
          );
        },
        child: Card(color: myTheme.cardBackground,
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
                      provider.tarjima(holat.janri),
                      style: TextStyle(fontSize: 16, color: myTheme.priceDiscount),
                    ),
                    Text(
                      maxLines: 1,
                      provider.tarjima(holat.nomi),
                      style: TextStyle(
                        fontSize: 20,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      provider.tarjima(holat.mualif),
                      style: TextStyle(fontSize: 16, color: myTheme.priceDiscount),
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

class KutilgaKitobComponta extends StatelessWidget {
 final int index;

   const KutilgaKitobComponta({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final asosiyProv = Provider.of<AsosiyProvaydir>(context,);
    final provider = Provider.of<Tillar>(context);
    final myTheme=Theme.of(context).extension<AppTheme>()!;
    return SizedBox(
      width: 180,
      child: GestureDetector(
        onTap: () {},
        child: Card(color: myTheme.cardBackground,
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
                      provider.tarjima(yangiKitoblar[index].janir),
                      maxLines: 1,
                      style: TextStyle(fontSize: 16, color: myTheme.priceDiscount),
                    ),
                    Text(
                      provider.tarjima(yangiKitoblar[index].nomi),
                      maxLines: 1,
                      style: TextStyle(fontSize: 20),
                    ),
                    Text(
                      provider.tarjima(yangiKitoblar[index].mualif),
                      maxLines: 1,
                      style: TextStyle(fontSize: 16, color:myTheme.priceDiscount),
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
                      decoration: BoxDecoration(
                        color: myTheme.buttonColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(asosiyProv.qolganVaqtniHisobla(index)),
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
