import 'package:bookstore_app/model/model.dart';
import 'package:bookstore_app/model/listlar/tillar.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../provaydir/savat_provydir.dart';
import '../../../../provaydir/till.dart';
import '../../../theme_data/app_theme.dart';
import '../screen_home.dart';

class HolatiKitob extends StatelessWidget {
  final Kitob model;

  const HolatiKitob({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<Tillar>();
    final svatP = context.watch<SavatProvydir>();
    final myTheme = Theme.of(context).extension<AppTheme>()!;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(provider.tarjima(model.janri)),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const ScreenHome()), (route)=>false);
              svatP.botiNBArAlmashtir(2);
            },
            icon: SizedBox(
              width: 30,
              child: Stack(
                children: [
                  Image.asset(
                    width: 25,
                    "assets/img_4.png",
                    color: myTheme.bottomNavSelected,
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
                        "${svatP.svadP.length}",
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
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              mainAxisAlignment: .center,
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
                      image: CachedNetworkImageProvider(model.rasim),
                      fit: BoxFit.fill,
                    ),
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    SizedBox(width: 200,
                      child: RichText(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "${provider.tarjima(tillar[31])} : ",
                              style: TextStyle(
                                color: myTheme.priceDiscount,
                                fontSize: 16,
                              ),
                            ),
                            TextSpan(
                              text: provider.tarjima(model.mualif),
                              style: TextStyle(
                                fontSize: 18,
                                color: myTheme.onSurface,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 200,
                      child: RichText(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "${provider.tarjima(tillar[32])} : ",
                              style: TextStyle(
                                color: myTheme.priceDiscount,
                                fontSize: 16,
                              ),
                            ),
                            TextSpan(
                              text: provider.tarjima(model.janri),
                              style: TextStyle(
                                fontSize: 18,
                                color: myTheme.onSurface,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    RichText(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "${provider.tarjima(tillar[33])} : ",
                            style: TextStyle(
                              color: myTheme.priceDiscount,
                              fontSize: 16,
                            ),
                          ),
                          TextSpan(
                            text: "${model.globalReyting}/5",
                            style: TextStyle(fontSize: 18,
                                color: myTheme.onSurface,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    RichText(maxLines: 1, overflow: TextOverflow.ellipsis,
                        text: TextSpan(
                            children: [
                              TextSpan(text: "${provider.tarjima(
                                  tillar[34])} : ",
                                style: TextStyle(
                                  color: myTheme.priceDiscount,
                                  fontSize: 16,
                                ),),
                              TextSpan(text: (model.chegirma == null)
                                  ? "${model.narhi}"
                                  : "${model.narhi *
                                  (1 - (model.chegirma! / 100))}",style: TextStyle(fontSize: 18,
                                  color: myTheme.onSurface,
                                  fontWeight: FontWeight.bold),)
                            ]
                        )),
                    SizedBox(height: 20),
                    SizedBox(
                      width: 210,
                      height: 45,
                      child: OutlinedButton(
                        onPressed: () {
                          svatP.add(model);
                        },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: (svatP.holat(model))
                              ? myTheme.buttonColor
                              : Colors.white,
                          foregroundColor: (svatP.holat(model))
                              ?Colors.black
                              : Colors.black,
                        ),
                        child: (svatP.holat(model))
                            ? Text(provider.tarjima(tillar[36]))
                            : Text(provider.tarjima(tillar[35])),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Text(
                provider.tarjima(tillar[37]),
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
