import 'package:bookstore_app/model/model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../provaydir/savat_provydir.dart';
import '../../../../provaydir/till.dart';
import '../../../../theme_data/app_theme.dart';
import '../til.dart';

class SavtaComponet extends StatelessWidget {
  final SavadP holat;

  const SavtaComponet({super.key, required this.holat});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<Tillar>();
    final pechsprovydir =context.watch<SavatProvydir>();
    final myTheme = Theme.of(context).extension<AppTheme>()!;
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 15),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        height: 200,
        child: Stack(
          children: [
            Card(
              color: myTheme.cardBackground,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 140,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: CachedNetworkImageProvider(holat.kitob.rasim),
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
                          provider.tarjima(holat.kitob.janri),
                          style: TextStyle(
                            fontSize: 16,
                            color: myTheme.priceDiscount,
                          ),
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
                          provider.tarjima(holat.kitob.mualif),
                          style: TextStyle(
                            fontSize: 16,
                            color: myTheme.priceDiscount,
                          ),
                        ),
                        SizedBox(height: 2),
                        RichText(
                          maxLines: 1,
                          text: TextSpan(
                            style: TextStyle(fontSize: 16),
                            children: [
                              TextSpan(
                                text: provider.tarjima(savatTil[6]),
                                style: TextStyle(color: myTheme.priceDiscount),
                              ),
                              TextSpan(
                                text: "${pechsprovydir.kitob(holat)}",
                                style: TextStyle(fontSize: 16,color: myTheme.chipSelected),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 2),
                        RichText(
                          maxLines: 1,
                          text: TextSpan(
                            style: TextStyle(fontSize: 16),
                            children: [
                              TextSpan(
                                text: provider.tarjima(savatTil[7]),
                                style: TextStyle(
                                  fontSize: 16,
                                  color: myTheme.priceDiscount,
                                ),
                              ),
                              TextSpan(
                                text:
                                    "${pechsprovydir.kitob(holat) * holat.son}",
                                style: TextStyle(fontSize: 16,color:myTheme.chipSelected ),
                              ),
                            ],
                          ),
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
                                  style: OutlinedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(13),
                                    ),
                                  ),
                                  child: Icon(Icons.exposure_minus_1),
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
                                  ),
                                  onPressed: () => pechsprovydir.plus(holat),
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
