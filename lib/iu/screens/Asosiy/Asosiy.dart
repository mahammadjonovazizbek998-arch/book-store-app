import 'package:bookstore_app/iu/screens/Asosiy/provydir/provaydir.dart';
import 'package:bookstore_app/provaydir/savat_provydir.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../model/listlar/kkitob.dart';
import '../../../model/listlar/tillar.dart';
import '../../../provaydir/till.dart';
import '../savat/Savat.dart';
import '../compnet/cadt_componetta.dart';
import '../compnet/koproq.dart';


class Asosiy extends StatefulWidget {
  const Asosiy({super.key});

  @override
  State<Asosiy> createState() => _AsosiyState();
}

class _AsosiyState extends State<Asosiy> {
  late PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => Asosiy_Provaydir())],
      builder: (context, child) {
        final asosiyProv = Provider.of<Asosiy_Provaydir>(context);
        final provider = Provider.of<Tillar>(context);
        final svat_p = Provider.of<Savat_provydir>(context);
        return Scaffold(
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  title: Text(
                    provider.Holat(23),
                    style: TextStyle(fontSize: 24),
                  ),
                  centerTitle: true,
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
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                //Eng Yaxshi Taklif
                SliverPadding(
                  padding: EdgeInsets.only(left: 15, right: 15, bottom: 10),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      provider.Holat(22),
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ),
                //card
                SliverPadding(
                  padding: EdgeInsets.only(left: 15, right: 15),
                  sliver: SliverToBoxAdapter(
                    child: SizedBox(
                      height: 140,
                      child: PageView.builder(
                        controller: pageController,
                        itemCount: asosiyProv.Eng_Yaxshi_Takliflart.length,
                        itemBuilder: (context, index) {
                          return CadtComponetta(index: index);
                        },
                      ),
                    ),
                  ),
                ),
                //card ni ....
                SliverPadding(
                  padding: EdgeInsets.only(left: 15, right: 15, top: 7),
                  sliver: SliverToBoxAdapter(
                    child: SizedBox(
                      height: 20,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SmoothPageIndicator(
                            controller: pageController,
                            count: asosiyProv.Eng_Yaxshi_Takliflart.length,
                            effect: const ExpandingDotsEffect(
                              dotHeight: 8,
                              dotWidth: 8,
                              activeDotColor: Colors.blue,
                              dotColor: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.only(left: 15, right: 15),
                  sliver: SliverToBoxAdapter(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          provider.Holat(28),
                          style: TextStyle(fontSize: 20),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    Koproq(
                                      kelyatgan_list: asosiyProv.Top_kitoblar,
                                      malumotMatni: provider.Holat(28),
                                    ),
                              ),
                            );
                          },
                          child: Text(
                            provider.Holat(25),
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.only(left: 15, right: 15),
                  sliver: SliverToBoxAdapter(
                    child: SizedBox(
                      height: 40,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          ActionChip(
                            label: Text(
                              provider.Holat(29),
                              style: TextStyle(
                                color: (asosiyProv.chip_holat == 0)
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            backgroundColor: (asosiyProv.chip_holat == 0)
                                ? Colors.black
                                : Colors.white,
                            onPressed: () => asosiyProv.chipniAlmashtir(0),
                          ),
                          SizedBox(width: 5),
                          ActionChip(
                            label: Text(
                              provider.Holat(30),
                              style: TextStyle(
                                color: (asosiyProv.chip_holat == 1)
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            backgroundColor: (asosiyProv.chip_holat == 1)
                                ? Colors.black
                                : Colors.white,
                            onPressed: () => asosiyProv.chipniAlmashtir(1),
                          ),
                          SizedBox(width: 5),
                          ActionChip(
                            label: Text(
                              provider.Holat(30),
                              style: TextStyle(
                                color: (asosiyProv.chip_holat == 2)
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            backgroundColor: (asosiyProv.chip_holat == 2)
                                ? Colors.black
                                : Colors.white,
                            onPressed: () => asosiyProv.chipniAlmashtir(2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.only(left: 15, right: 15),
                  sliver: SliverToBoxAdapter(
                    child: SizedBox(
                      height: 260,
                      child: (asosiyProv.Top_kitoblar.isEmpty)
                          ? Center(child: Text("${provider.Holat(26)};"))
                          : ListView.builder(
                              itemCount: asosiyProv.yangiKitoblaruzunlig(
                                asosiyProv.Top_kitoblar,
                              ),
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return Yangi_Kitoblar_Card(
                                  holat: asosiyProv.Top_kitoblar[index],
                                );
                              },
                            ),
                    ),
                  ),
                ),

                SliverPadding(
                  padding: EdgeInsets.only(left: 15, right: 15),
                  sliver: SliverToBoxAdapter(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          provider.Holat(24),
                          style: TextStyle(fontSize: 20),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Koproq(
                                      kelyatgan_list:
                                      asosiyProv.Yangi_Kitoblar,
                                      malumotMatni: provider.Holat(24),
                                    ),
                              ),
                            );
                          },
                          child: Text(
                            provider.Holat(25),
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.only(left: 15, right: 15),
                  sliver: SliverToBoxAdapter(
                    child: SizedBox(
                      height: 260,
                      child: (asosiyProv.Yangi_Kitoblar.isEmpty)
                          ? Center(child: Text("${provider.Holat(26)};"))
                          : ListView.builder(
                              itemCount: asosiyProv.yangiKitoblaruzunlig(
                                asosiyProv.Yangi_Kitoblar,
                              ),
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return Yangi_Kitoblar_Card(
                                  holat: asosiyProv.Yangi_Kitoblar[index],
                                );
                              },
                            ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.only(left: 15, right: 15),
                  sliver: SliverToBoxAdapter(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          provider.Holat(27),
                          style: TextStyle(fontSize: 20),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ChangeNotifierProvider.value(
                                      value: asosiyProv,
                                      child: Koproq(
                                        kelyatgan_list: yangiKitoblar,
                                        malumotMatni: provider.Holat(27),
                                      ),
                                    ),
                              ),
                            );
                          },
                          child: Text(
                            provider.Holat(25),
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.only(left: 15, right: 15),
                  sliver: SliverToBoxAdapter(
                    child: SizedBox(
                      height: 310,
                      child: (yangiKitoblar.isEmpty)
                          ? Center(child: Text(provider.Holat(26)))
                          : ListView.builder(
                              itemCount: asosiyProv.yangiKitoblaruzunlig(
                                yangiKitoblar,
                              ),
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return KutilgaK_componta(index: index);
                              },
                            ),
                    ),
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
