import 'package:flutter/material.dart';
import 'package:projects/core/assets/app_assets.dart';
import 'package:projects/home_screen/input_field_wadget.dart';
import 'package:projects/home_screen/massage_model.dart';
import 'package:projects/home_screen/massages_widget.dart';
import 'package:projects/home_screen/whats_app_home_screen_appBar.dart';

class HomeScreen extends StatefulWidget {
   const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
List<MassageModel>massages =[
  MassageModel(massage: 'Hallo'),
  MassageModel(massage: 'Hallo',isSender: true),
  MassageModel(massage: 'Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It’s like the universe loves to surprise us when we least expect it!'),
  MassageModel(image: AppAssets.routeImage),
  MassageModel(massage: 'what a great content to learn flutter',isSender: true),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.transparent,
      appBar: WhatsAppHomeScreenAppbar(),
      body: Container(
          decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(AppAssets.backgroundImage),fit: BoxFit.cover,opacity: .2)
          ),
        child: Column(
          children: [
            SizedBox(height: 8,),
            Expanded(child: ListView.separated(itemBuilder: (context, index) => MassagesWidget(model: massages[index]) , separatorBuilder: (context, index) => SizedBox(height: 16,), itemCount: massages.length)),
            InputFieldWadget(),
          ],
        ),
      ),

    );
  }
}
