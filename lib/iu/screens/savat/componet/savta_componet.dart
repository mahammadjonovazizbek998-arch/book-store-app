import 'package:bookstore_app/model/model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../provaydir/savat_provydir.dart';
import '../../../../provaydir/till.dart';
import '../til.dart';

class SavtaComponet extends StatelessWidget {
  Savad_p holat;

  SavtaComponet({super.key, required this.holat});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Tillar>(context);
    final pechsprovydir = Provider.of<Savat_provydir>(context);
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 15),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        height: 200,
        child: Stack(
          children: [
            Card(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 140,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(holat.kitob.rasim),
                        fit: BoxFit.fill,
                      ),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomLeft: Radius.circular(12),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          provider.tarjima(holat.kitob.Janri),
                          style: TextStyle(fontSize: 16, color: Colors.black54),
                        ),
                        Text(
                          maxLines: 1,
                          provider.tarjima(holat.kitob.nomi),
                          style: TextStyle(
                            fontSize: 20,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          provider.tarjima(holat.kitob.Mualif),
                          style: TextStyle(fontSize: 16, color: Colors.black54),
                        ), SizedBox(height: 2,),
                        Row(
                          mainAxisSize: .min,
                          children: [
                            Text(
                              provider.tarjima(savat_til[6]),
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.black54,
                              ),
                            ),
                            Text(
                             "${pechsprovydir.kitob(holat)}",
                              style: TextStyle(
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 2,),
                        Row(
                          mainAxisSize: .min,
                          children: [
                            Text(
                              provider.tarjima(savat_til[7]),
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.black54,
                              ),
                            ),
                            Text(
                              "${pechsprovydir.kitob(holat)*holat.son}",
                              style: TextStyle(
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          mainAxisSize: .min,
                          children: [
                            SizedBox(
                              height: 35,

                              child: Center(
                                child: OutlinedButton(
                                  onPressed: () => pechsprovydir.minus(holat),
                                  child: Icon(Icons.exposure_minus_1),
                                  style: OutlinedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(13),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 35,
                              width: 45,
                              child: Center(
                                child: Text(
                                  "${holat.son}",
                                  style: TextStyle(fontSize: 18),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 35,
                              child: Center(
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(13),
                                    ),
                                  ),onPressed: ()=>
                                    pechsprovydir.add(holat),
                                  child: Icon(Icons.plus_one),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: IconButton(
                onPressed: () {
                  pechsprovydir.cler(holat);
                },
                icon: Icon(Icons.clear),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
