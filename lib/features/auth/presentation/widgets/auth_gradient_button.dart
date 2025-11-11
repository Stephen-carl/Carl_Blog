import 'package:carl_blog/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';

class AuthGradientButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;
  const AuthGradientButton({
    super.key, 
    required this.onPressed, 
    required this.label
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          AppPallete.gradient1,
          AppPallete.gradient2,
          ],
          // then add where to begin and end
          begin: Alignment.bottomLeft,
          end: Alignment.topRight
        ),
        borderRadius: BorderRadius.circular(12)
      ),
      child: ElevatedButton(
        // i can pass the function i want.
        // the styling can come from the theme
        style: ElevatedButton.styleFrom(
          // to make the button transparent and the gradient can show
          backgroundColor: Colors.transparent,
          // to completely remove the button color or shadow
          shadowColor: Colors.transparent,
          elevation: 0,
          fixedSize: Size(395, 55)
        ),
        onPressed: onPressed,
        child: Text(
          label,
          style: TextStyle(
            // color: AppPallete.whiteColor,
            fontSize: 17,
            fontWeight: FontWeight.w600
          )
        ),
      ),
    );
  }
}