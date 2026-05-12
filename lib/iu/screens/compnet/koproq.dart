import 'package:bookstore_app/iu/screens/Asosiy/provydir/provaydir.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../model/listlar/kkitob.dart';
import '../../../../provaydir/till.dart';
import 'cadt_componetta.dart';

class Koproq extends StatelessWidget {
  List kelyatgan_list;
  String malumotMatni;

  Koproq({super.key, required this.kelyatgan_list, required this.malumotMatni});

  @override
  Widget build(BuildContext context) {
    {
      final provider = Provider.of<Tillar>(context);
      return Scaffold(
        appBar: AppBar(
          title: Text(malumotMatni, style: TextStyle(fontSize: 24)),
        ),
        body: GridView.builder(
          itemCount: (kelyatgan_list.isEmpty) ? 1 : kelyatgan_list.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: (kelyatgan_list.isEmpty) ? 1 : 2,
            childAspectRatio: (kelyatgan_list == yangiKitoblar)
                ? 0.65:0.75,
          ),
          itemBuilder: (context, index) {
            if (kelyatgan_list.isNotEmpty) {
            if (kelyatgan_list == yangiKitoblar) {
                return KutilgaK_componta(index: index);
              } else  {
                return Yangi_Kitoblar_Card(
                  holat: kelyatgan_list[index],
                );
              }
            } else {
              return Column(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 2 - 100,
                  ),
                  Text(
                    "${provider.Holat(26)};",
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              );
            }
          },
        ),
      );
    }
  }
}
