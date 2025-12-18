import 'package:flutter/material.dart';
import 'package:projects/core/assets/app_assets.dart';
import 'package:projects/home_screen/massage_model.dart';
import 'package:projects/home_screen/massages_widget.dart';
import 'package:projects/home_screen/whats_app_home_screen_appBar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.transparent,
      appBar: WhatsAppHomeScreenAppbar(),
      body: Container(
          decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(AppAssets.backgroundImage),fit: BoxFit.cover)
          ),
        child: Column(
          children: [
            MassagesWidget(model: MassageModel(massage: 'hello'))
          ],
        ),
      ),

    );
  }
}
