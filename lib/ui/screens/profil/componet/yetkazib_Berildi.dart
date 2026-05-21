import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../model/model.dart';
import '../../../../provaydir/till.dart';
import '../../../../theme_data/app_theme.dart';

class YetkazibBerildi extends StatelessWidget {
  final Kutubxona kutubxona;
  const YetkazibBerildi({super.key, required this.kutubxona,});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<Tillar>();
    final myTheme=Theme.of(context).extension<AppTheme>()!;
    final holat = provider.kitoblar.firstWhere(
          (e) => e.id ==kutubxona.bookId,
    );
    return SizedBox(
      width: 180,
      height: 260,
      child: GestureDetector(
       onDoubleTap: (){
         provider.tekshrish(kutubxona);
       },
        child: Card(color: myTheme.cardBackground,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 140,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: CachedNetworkImageProvider(holat.rasim),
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