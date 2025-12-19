import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:projects/core/colors/app_colors.dart';
import 'package:projects/core/style/app_styles.dart';

class InputFieldWadget extends StatelessWidget {
  const InputFieldWadget({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              style: AppStyles.fount16MidWhite,
              cursorColor: AppColors.green,
              decoration: InputDecoration(
                hintText: "Type a Massage ...",
                hintStyle: AppStyles.fount14BoldWhite,
                prefixIcon: Icon(
                  Icons.camera_alt_outlined,
                  color: AppColors.white,
                ),
                suffixIcon: Icon(Icons.send_rounded, color: AppColors.white),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: BorderSide(color: AppColors.green, width: 1),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: BorderSide(color: AppColors.green, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: BorderSide(color: AppColors.green, width: 1),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: BorderSide(color: AppColors.green, width: 1),
                ),
              ),
            ),
          ),
          SizedBox(width: 8,),
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: AppColors.green,
              foregroundColor: AppColors.white,
              padding: EdgeInsets.all(16)
            ),
              onPressed:(){}, icon: Icon(Icons.mic)
          ),
        ],
      ),
    );
  }
}
