import 'package:bookstore_app/model/model.dart';
import 'package:bookstore_app/ui/screens/profil/componet/yetkazib_Berildi.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../provaydir/till.dart';
import '../../../../theme_data/app_theme.dart';
import '../../compnet/cadt_componetta.dart';
import '../../compnet/koproq.dart';
import '../profil_list.dart';

class Kutubxona extends StatefulWidget {
  const Kutubxona({super.key});

  @override
  State<Kutubxona> createState() => _KutubxonaState();
}

class _KutubxonaState extends State<Kutubxona> {
  Future<void> _refreshIndicator(BuildContext contex) async {
    Provider.of<Tillar>(context).books();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<Tillar>(context, listen: false).books();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Tillar>(context);
    if (provider.isLibrary) {
      return const Center(child: CircularProgressIndicator());
    }

    return RefreshIndicator(
      onRefresh: () => _refreshIndicator(context),
      child: CustomScrollView(
        shrinkWrap: true,
        physics: const AlwaysScrollableScrollPhysics(),

        slivers: [
          SliverToBoxAdapter(
            child: Text(
              provider.tarjima(profilList[8]),
              style: TextStyle(fontSize: 20),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.only(left: 15, right: 15),
            sliver: SliverToBoxAdapter(
              child: SizedBox(
                height: 260,
                child: (provider.orderAccepted.isEmpty)
                    ? Center(child: Text("${provider.holatAniqlash(26)};"))
                    : ListView.builder(
                  itemCount: provider.orderAccepted.length,

                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {

                    return YetkazibBerildi(kutubxona: provider.orderAccepted[index],);
                  },
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Text(
              provider.tarjima(profilList[9]),
              style: TextStyle(fontSize: 20),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.only(left: 15, right: 15),
            sliver: SliverToBoxAdapter(
              child: SizedBox(
                height: 260,
                child: (provider.orderAccepted.isEmpty)
                    ? Center(child: Text("${provider.holatAniqlash(26)};"))
                    : ListView.builder(
                  itemCount: provider.orderAccepted.length,

                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {

                    return YetkazibBerildi(kutubxona: provider.orderAccepted[index],);
                  },
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Text(
              provider.tarjima(profilList[10]),
              style: TextStyle(fontSize: 20),
            ),
          ),
        ],
      ),
    );
  }
}
