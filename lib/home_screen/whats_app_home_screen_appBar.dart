import 'package:flutter/material.dart';
import 'package:projects/core/assets/app_assets.dart';
import 'package:projects/core/colors/app_colors.dart';

class WhatsAppHomeScreenAppbar extends StatelessWidget implements PreferredSizeWidget{
  const WhatsAppHomeScreenAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return AppBar(
      backgroundColor: AppColors.green,
      leading: Icon(Icons.arrow_back_ios, color: Colors.white),

      title: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundImage: AssetImage(AppAssets.userImage),
          ),
          SizedBox(width: 8),
          Text(
            'Amr Amin',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color:AppColors.white
            ),
          ),
        ],
      ),
      actions: [
        Icon(Icons.call_outlined, color: AppColors.white),
        SizedBox(width: 12),
        Icon(Icons.video_call_outlined, color: AppColors.white),
        SizedBox(width: 12),
        Icon(Icons.more_vert, color: AppColors.white),
      ],
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size(100, 64);

}