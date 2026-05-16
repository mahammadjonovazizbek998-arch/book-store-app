
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../model/listlar/kkitob.dart';
import '../../../../provaydir/till.dart';
import 'cadt_componetta.dart';

class Koproq extends StatelessWidget {
  final List kelyatganList;
  final String malumotMatni;

  const Koproq({super.key, required this.kelyatganList, required this.malumotMatni});

  @override
  Widget build(BuildContext context) {
    {
      final provider = Provider.of<Tillar>(context);
      return Scaffold(
        appBar: AppBar(
          title: Text(malumotMatni, style: TextStyle(fontSize: 24)),
        ),
        body:(kelyatganList.isEmpty)?Center(child: Text(
          "${provider.holatAniqlash(26)};",
          style: TextStyle(fontSize: 18),
        ),): GridView.builder(
          itemCount:kelyatganList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: (kelyatganList == yangiKitoblar)
                ? 0.65:0.75,
          ),
          itemBuilder: (context, index) {

            if (kelyatganList == yangiKitoblar) {
                return KutilgaKitobComponta(index: index);
              } else  {
                return YangiKitoblarCard(
                  holat: kelyatganList[index],
                );
              }
            }

        ),
      );
    }
  }
}
