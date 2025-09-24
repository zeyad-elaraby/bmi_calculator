import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/app_colors.dart';

class IncrementDecrementButton extends StatelessWidget {
  const IncrementDecrementButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });
  final IconData icon;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: 40,
      height: 40,
      decoration: ShapeDecoration(
        shadows: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        color: Colors.white,
        shape: OvalBorder(),
      ),
      child: IconButton(
        icon: Icon(icon, color: AppColors.color9D6F1F),
        onPressed: onPressed,
      ),
    );
  }
}
