

import 'package:bookstore_app/ui/screens/asosiy/provydir/provaydir.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../provaydir/savat_provydir.dart';
import '../../../provaydir/till.dart';
import '../../../theme_data/app_theme.dart';
import '../compnet/cadt_componetta.dart';
import '../compnet/koproq.dart';

class Asosiy extends StatefulWidget {
  const Asosiy({super.key});

  @override
  State<Asosiy> createState() => _AsosiyState();
}

class _AsosiyState extends State<Asosiy> {
  late PageController pageController = PageController();
Future<void>_rri(BuildContext context)async{
  Provider.of<Tillar>(context).getFerbas();
}
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
    ChangeNotifierProxyProvider<Tillar ,AsosiyProvaydir>(create: (_)=>AsosiyProvaydir(), update: (context,tillar,asosiyProv){
        return asosiyProv!..updateTillar(tillar);
        })
      ],
      builder: (context, child) {
        final asosiyProv = context.watch<AsosiyProvaydir>();
        final provider = context.watch<Tillar>();
        final svatP = context.watch<SavatProvydir>();
        final myTheme=Theme.of(context).extension<AppTheme>()!;
        return Scaffold(
          body: RefreshIndicator(
            onRefresh: () =>_rri(context),
            child: SafeArea(
              child: CustomScrollView(
                slivers: [
                  SliverAppBar(
                    title: Text(
                      provider.holatAniqlash(23),
                      style: TextStyle(fontSize: 24),
                    ),
                    centerTitle: true,
                    actions: [
                      IconButton(
                        onPressed: () {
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
                        provider.holatAniqlash(22),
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
                          itemCount: asosiyProv.engYaxshiTakliflart.length,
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
                              count: asosiyProv.engYaxshiTakliflart.length,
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
                            provider.holatAniqlash(28),
                            style: TextStyle(fontSize: 20),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Koproq(
                                        kelyatganList: asosiyProv.topKitoblar,
                                        malumotMatni: provider.holatAniqlash(28),
                                      ),
                                ),
                              );
                            },
                            child: Text(
                              provider.holatAniqlash(25),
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
                                provider.holatAniqlash(29),
                                style: TextStyle(
                                  color: (asosiyProv.chipHolat == 0)
                                      ? myTheme.chipTextSelected
                                      : myTheme.chipTextUnselected,
                                ),
                              ),
                              backgroundColor: (asosiyProv.chipHolat == 0)
                                  ? myTheme.chipSelected
                                  : myTheme.chipUnselected,
                              onPressed: () => asosiyProv.chipniAlmashtir(0),
                            ),
                            SizedBox(width: 5),
                            ActionChip(
                              label: Text(
                                provider.holatAniqlash(30),
                                style: TextStyle(
                                  color: (asosiyProv.chipHolat == 1)
                                      ? myTheme.chipTextSelected
                                      : myTheme.chipTextUnselected,
                                ),
                              ),
                              backgroundColor: (asosiyProv.chipHolat == 1)
                                  ? myTheme.chipSelected
                                  : myTheme.chipUnselected,
                              onPressed: () => asosiyProv.chipniAlmashtir(1),
                            ),
                            SizedBox(width: 5),
                            ActionChip(
                              label: Text(
                                provider.holatAniqlash(30),
                                style: TextStyle(
                                  color: (asosiyProv.chipHolat == 2)
                                      ? myTheme.chipTextSelected
                                      : myTheme.chipTextUnselected,
                                ),
                              ),
                              backgroundColor: (asosiyProv.chipHolat == 2)
                                  ? myTheme.chipSelected
                                  : myTheme.chipUnselected,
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
                        child: (asosiyProv.topKitoblar.isEmpty)
                            ? Center(child: Text("${provider.holatAniqlash(26)};"))
                            : ListView.builder(
                                itemCount: asosiyProv.yangiKitoblarUzunlig(
                                  asosiyProv.topKitoblar,
                                ),
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  return YangiKitoblarCard(
                                    holat: asosiyProv.topKitoblar[index],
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
                            provider.holatAniqlash(24),
                            style: TextStyle(fontSize: 20),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Koproq(
                                        kelyatganList:
                                        asosiyProv.yangiKitoblar,
                                        malumotMatni: provider.holatAniqlash(24),
                                      ),
                                ),
                              );
                            },
                            child: Text(
                              provider.holatAniqlash(25),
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
                        child: (asosiyProv.yangiKitoblar.isEmpty)
                            ? Center(child: Text("${provider.holatAniqlash(26)};"))
                            : ListView.builder(
                                itemCount: asosiyProv.yangiKitoblarUzunlig(
                                  asosiyProv.yangiKitoblar,
                                ),
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  return YangiKitoblarCard(
                                    holat: asosiyProv.yangiKitoblar[index],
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
                            provider.holatAniqlash(27),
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
                                          kelyatganList:provider.yangiKitoblar,
                                          malumotMatni: provider.holatAniqlash(27),
                                        ),
                                      ),
                                ),
                              );
                            },
                            child: Text(
                              provider.holatAniqlash(25),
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
                        child: (provider.yangiKitoblar.isEmpty)
                            ? Center(child: Text(provider.holatAniqlash(26)))
                            : ListView.builder(
                                itemCount: asosiyProv.yangiKitoblarUzunlig(
                                  provider.yangiKitoblar,
                                ),
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  return KutilgaKitobComponta(index: index);
                                },
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
