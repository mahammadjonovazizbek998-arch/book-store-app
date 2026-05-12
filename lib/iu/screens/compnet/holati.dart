import 'package:bookstore_app/iu/screens/Asosiy/provydir/provaydir.dart';
import 'package:bookstore_app/model/model.dart';
import 'package:bookstore_app/model/listlar/tillar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../provaydir/savat_provydir.dart';
import '../../../../provaydir/till.dart';

class HolatiKitob extends StatelessWidget {
  Kitob model;

  HolatiKitob({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Tillar>(context);
    final svat_p = Provider.of<Savat_provydir>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(provider.tarjima(model.Janri)),
        actions: [
          IconButton(
            onPressed: () {
              svat_p.BotiNBArAlmashtir(2);
            },
            icon: SizedBox(
              width: 30,
              child: Stack(
                children: [
                  Image.asset(
                    width: 25,
                    "assets/img_4.png",
                    color: Colors.black,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 15,
                      height: 16,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.red,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "${svat_p.Svad_p.length}",
                        style: TextStyle(color: Colors.white, fontSize: 10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10),
        child: Column(crossAxisAlignment: .start,
          children: [
            Row(mainAxisAlignment: .center,
              children: [
                Text(
                  textAlign: TextAlign.center,
                  provider.tarjima(model.nomi),
                  style: TextStyle(fontSize: 22),
                ),
              ],
            ),
            Row(
              children: [
                Container(
                  margin: EdgeInsets.only(right: 15),
                  width: 130,
                  height: 200,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(model.rasim),
                      fit: BoxFit.fill,
                    ),
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "${provider.tarjima(tillar[31])} : ",
                          maxLines: 1,
                          style: TextStyle(color: Colors.black54, fontSize: 16),
                        ),
                        SizedBox(
                          width: 150,
                          child: Text(overflow: TextOverflow.ellipsis,
                            provider.tarjima(model.Mualif),
                            style: TextStyle(fontSize: 18),
                            maxLines: 1,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "${provider.tarjima(tillar[32])} : ",
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(width: 150,
                          child: Text(overflow: TextOverflow.ellipsis,

                            provider.tarjima(model.Janri),
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "${provider.tarjima(tillar[33])} : ",
                          style: TextStyle(color: Colors.black54, fontSize: 16),
                        ),
                        Text(
                          textAlign: TextAlign.center,
                          "${model.global_reyting}/5",
                          style: TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "${provider.tarjima(tillar[34])} : ",
                          style: TextStyle(color: Colors.black54, fontSize: 16),
                        ),
                        Text(
                          textAlign: TextAlign.center,
                          (model.chegirma == null)
                              ? "${model.narhi}"
                              : "${model.narhi * (1 - (model.chegirma! / 100))}",
                          style: TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    SizedBox(
                      width: 210,
                      height: 45,
                      child: OutlinedButton(
                        onPressed: () {
                          svat_p.Add(model);
                        },
                        child: (svat_p.holat(model))
                            ? Text(provider.tarjima(tillar[36]))
                            : Text(provider.tarjima(tillar[35])),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: (svat_p.holat(model))
                              ? Colors.red
                              : Colors.white,
                          foregroundColor: (svat_p.holat(model))
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Text(provider.tarjima(tillar[37]), style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
