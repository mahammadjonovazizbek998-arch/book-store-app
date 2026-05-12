import 'package:bookstore_app/iu/screens/Janrlar/porvydir/provydir.dart';
import 'package:bookstore_app/iu/screens/Janrlar/porvydir/tillar_listi.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../provaydir/till.dart';
import '../compnet/cadt_componetta.dart';
import '../compnet/koproq.dart';

class Kategoriyalar extends StatefulWidget {
  const Kategoriyalar({super.key});

  @override
  State<Kategoriyalar> createState() => _KategoriyalarState();
}

class _KategoriyalarState extends State<Kategoriyalar> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Tillar>(context);

    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => JanrlarProvydir())],
      builder: (context, child) {
        final pechsprovydir = Provider.of<JanrlarProvydir>(context);
        final asosiytil = Provider.of<Tillar>(context);
        return Scaffold(
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  floating: true,
                  title: SizedBox(
                    height: 45,
                    child: TextField(
                      controller: controller,
                      onChanged: (value) {
                        pechsprovydir.qidiruv_funsiya(controller);
                      },
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.black12,
                        contentPadding: const EdgeInsets.symmetric(vertical: 0),
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        labelText: provider.tarjima(Janrlar[1]),
                      ),
                    ),
                  ),
                  actions: [
                    OutlinedButton(
                      onPressed: () {
                        showModalBottomSheet(
                          isDismissible: false,
                          context: context,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                          ),
                          backgroundColor: Colors.white,
                          builder: (context) {
                            return StatefulBuilder(
                              builder:
                                  (
                                    BuildContext context,
                                    StateSetter setModalState,
                                  ) {
                                    return Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              IconButton(
                                                onPressed: () {
                                                  Navigator.pop(context);
                                                },
                                                icon: const Icon(
                                                  Icons.arrow_back,
                                                ),
                                              ),
                                              Text(
                                                asosiytil.tarjima(Janrlar[2]),
                                                style: const TextStyle(
                                                  fontSize: 18,
                                                ),
                                              ),
                                              Text(
                                                asosiytil.tarjima(Janrlar[3]),
                                                style: const TextStyle(
                                                  fontSize: 15,
                                                  color: Colors.black54,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 5),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                asosiytil.tarjima(Janrlar[4]),
                                                style: const TextStyle(
                                                  fontSize: 15,
                                                  color: Colors.black87,
                                                ),
                                              ),
                                              Text(
                                                "${pechsprovydir.currentRange.start.round()} ${asosiytil.tarjima(Janrlar[5])} - ${pechsprovydir.currentRange.end.round()} ${asosiytil.tarjima(Janrlar[5])}",
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 5),
                                          RangeSlider(
                                            values: pechsprovydir.currentRange,
                                            min: 0,
                                            max: 1000000,
                                            divisions: 5000,
                                            labels: RangeLabels(
                                              pechsprovydir.currentRange.start
                                                  .round()
                                                  .toString(),
                                              pechsprovydir.currentRange.end
                                                  .round()
                                                  .toString(),
                                            ),
                                            onChanged: (RangeValues values) {
                                              setModalState(() {
                                                pechsprovydir.rsholat(values);
                                              });
                                            },
                                            activeColor: Colors.black,
                                            inactiveColor: Colors.black54,
                                          ),
                                          SizedBox(
                                            width:
                                                MediaQuery.of(
                                                  context,
                                                ).size.width *
                                                0.9,
                                            height: 50,
                                            child: OutlinedButton(style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                                              onPressed: (){
                                               pechsprovydir.filtrlash();
                                               Navigator.push(context, MaterialPageRoute(builder: (context)=>Koproq(kelyatgan_list: pechsprovydir.qidiruv_list, malumotMatni:  "${pechsprovydir.currentRange.start.round()} ${asosiytil.tarjima(Janrlar[5])} - ${pechsprovydir.currentRange.end.round()} ${asosiytil.tarjima(Janrlar[5])}",)));
                                              },
                                              child: Text(
                                                asosiytil.tarjima(Janrlar[6]),
                                                style: const TextStyle(
                                                  fontSize: 15,
                                                  color: Colors.black87,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 10),
                                        ],
                                      ),
                                    );
                                  },
                            );
                          },
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.black12,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Image.asset("assets/img_6.png", width: 25),
                    ),
                    const SizedBox(width: 5),
                  ],
                ),

                // 2. Sarlavha
                SliverPadding(
                  padding: const EdgeInsets.all(15),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      provider.tarjima(Janrlar[0]),
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  sliver: (pechsprovydir.holat(controller))
                      ? SliverGrid.builder(
                          itemCount: kitobJanrlari.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 1.5,
                              ),
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                pechsprovydir.Holat_funsiya(
                                  kitobJanrlari[index],
                                );
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ChangeNotifierProvider.value(
                                          value: pechsprovydir,
                                          child: Koproq(
                                            kelyatgan_list:
                                                pechsprovydir.Janlar_list,
                                            malumotMatni: provider.tarjima(
                                              kitobJanrlari[index],
                                            ),
                                          ),
                                        ),
                                  ),
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(12),
                                  image: const DecorationImage(
                                    image: AssetImage(
                                      "assets/kitoblar/img_20.png",
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Container(
                                  width: double.infinity,
                                  height: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: Colors.black.withOpacity(0.3),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    provider.tarjima(kitobJanrlari[index]),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            );
                          },
                        )
                      : (pechsprovydir.qidiruv_list.isEmpty)
                      ? SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 300),
                            child: Center(
                              child: Text(
                                provider.Holat(26),
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ),
                        )
                      : SliverGrid.builder(
                          itemCount: pechsprovydir.qidiruv_list.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                                childAspectRatio: 0.65,
                              ),
                          itemBuilder: (context, index) {
                            return Yangi_Kitoblar_Card(
                              holat: pechsprovydir.qidiruv_list[index],
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
