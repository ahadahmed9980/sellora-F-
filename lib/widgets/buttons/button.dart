import 'package:flutter/material.dart';
import 'package:sellora/utils/theme/app_theme.dart';

Widget customButton(
  BuildContext context,
  String title,
  VoidCallback ontap, [
  bool isLoading = false,
]) {
  return ElevatedButton(
    onPressed: isLoading ? null : ontap,
    child: isLoading
        ? const SizedBox(
            height: 22,
            width: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: AppTypography.button.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: AppTheme.spacingSM),
              const Icon(
                Icons.arrow_forward_rounded,
                color: Colors.white,
                size: 20,
              ),
            ],
          ),
  );
}
