import 'package:flutter/material.dart';
import 'package:projects/core/style/app_styles.dart';
import 'package:projects/home_screen/massage_model.dart';

class MassagesWidget extends StatelessWidget{
  final MassageModel model;
  const MassagesWidget({super.key,required this.model}) ;
    // TODO: implement MassagesWidget

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Row(
      mainAxisAlignment: model.isSender? MainAxisAlignment.end : MainAxisAlignment.start,
    children: [
      Container(
        decoration: BoxDecoration(
          color: model.isSender?  Colors.grey :Colors.green
        ),
        child:Column(
          crossAxisAlignment: model.isSender
              ?CrossAxisAlignment.end
              :CrossAxisAlignment.start,
        children: [
          if(model.massage!=null)
            Text(model.massage!,style : AppStyles.fount16MidWhite,),
          if(model.image != null && model.massage != null)
            SizedBox(height: 8,),
          if(model.image!=null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(model.image!),
            )
        ],
        ) ,
      )
    ],
    );
  }
}