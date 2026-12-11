import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:sellora/controller/newSale.controller.dart';
import 'package:sellora/utils/theme/app_theme.dart';
import 'package:sellora/widgets/appbar.dart';

class Checkout extends StatelessWidget {
  final String amount;
  final controller = Get.find<Newsalecontroller>();

  Checkout({super.key, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceBackground,
      appBar: buildAppBar(
        context,
        'Payment & Checkout',
        "${controller.cartItems.length} items in cart",
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: AppTheme.screenPadding,
          scrollDirection: Axis.vertical,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [const SizedBox(height: AppTheme.spacingSM)],
          ),
        ),
      ),
    );
  }
}
