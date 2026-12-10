import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:sellora/controller/newSale.controller.dart';
import 'package:sellora/utils/theme/app_theme.dart';
import 'package:sellora/widgets/appbar.dart';
import 'package:sellora/widgets/horizontalList_cate.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:sellora/widgets/searchBar.dart';

class Newsale extends StatelessWidget {
  Newsale({super.key});
  final controller = Get.find<Newsalecontroller>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceBackground,
      appBar: buildAppBar(context, 'New Sale', "Create new sale"),
      body: SafeArea(
        child: Container(
          padding: AppTheme.screenPadding,
          child: Column(
            children: [
              const SizedBox(height: AppTheme.spacingSM),

              // custom search bar
              CustomSearchbar(
                hinttext: "Search products or SKU...",
                controller: controller.searchController,
              ),

              const SizedBox(height: AppTheme.spacingLG),
              Obx(() {
                final selectedIdx = controller.selectedIndex.value;
                return SizedBox(
                  height: 44,
                  child: ListView.separated(
                    physics: const ClampingScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final isSelected = selectedIdx == index;
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          controller.selectedIndex.value = index;
                        },
                        child: BuildHorizontalList(
                          title: controller.setupCategories[index].title,
                          count: controller.setupCategories[index].count,
                          isSelected: isSelected,
                        ),
                      );
                    },
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 8),
                    itemCount: controller.setupCategories.length,
                  ),
                );
              }),
              const SizedBox(height: AppTheme.spacingLG),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Products", style: AppTheme.bodyLarge),
                  const Spacer(),
                  Text(
                    "Sorted by name",
                    style: AppTheme.bodyMedium.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              //products section
              Expanded(
                child: SingleChildScrollView(
                  physics: const ScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: AppTheme.spacingLG),
                      Obx(() {
                        // trigger rebuild when the cart changes
                        controller.cartItems.length;

                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const ClampingScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10.0,
                                mainAxisSpacing: 10.0,
                                childAspectRatio: 0.72,
                              ),
                          itemCount: controller.products.length,
                          itemBuilder: (context, index) {
                            final productDetail = controller.products[index];
                            final qty = controller.getQuantityBySku(
                              productDetail.sku,
                            );
                            return build_product_item(
                              productDetail.category,
                              productDetail.price.toString(),
                              productDetail.stockCount.toString(),
                              productDetail.name,
                              qty,
                              () => controller.addtoCart(productDetail),
                              () => controller.decreaseQuantity(productDetail),
                            );
                          },
                        );
                      }),
                    ],
                  ),
                ),
              ),
              //next page cart one
              const SizedBox(height: AppTheme.spacingLG),

              Obx(() {
                final hasItems = controller.cartItems.isNotEmpty;

                return LayoutBuilder(
                  builder: (context, constraints) {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          // Main animated white container
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 450),
                            curve: Curves.easeInOutCubic,
                            height: 54,
                            width: hasItems ? constraints.maxWidth : 64,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusXL,
                              ),
                              border: Border.all(
                                color: AppColors.border,
                                width: AppDimensions.borderWidth,
                              ),
                              boxShadow: AppTheme.cardShadow,
                            ),

                            child: Row(
                              children: [
                                // Shopping bag icon - always visible
                                Container(
                                  height: 40,
                                  width: 40,
                                  decoration: BoxDecoration(
                                    color: AppColors.ambientHaloRing,
                                    borderRadius: BorderRadius.circular(100),
                                    border: Border.all(
                                      color: AppColors.ambientHaloRing,
                                      width: AppDimensions.borderWidth,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.shopping_bag_outlined,
                                    color: AppColors.primary,
                                  ),
                                ),

                                // Animated content
                                Expanded(
                                  child: ClipRect(
                                    child: AnimatedSwitcher(
                                      duration: const Duration(
                                        milliseconds: 350,
                                      ),
                                      switchInCurve: Curves.easeOutCubic,
                                      switchOutCurve: Curves.easeInCubic,

                                      transitionBuilder: (child, animation) {
                                        return FadeTransition(
                                          opacity: animation,
                                          child: SlideTransition(
                                            position: Tween<Offset>(
                                              begin: const Offset(0.15, 0),
                                              end: Offset.zero,
                                            ).animate(animation),
                                            child: child,
                                          ),
                                        );
                                      },

                                      child: hasItems
                                          ? Row(
                                              key: const ValueKey(
                                                'cart-content',
                                              ),
                                              children: [
                                                const SizedBox(
                                                  width: AppTheme.spacingSM,
                                                ),

                                                // Price and items
                                                Expanded(
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "Rs.${controller.totalPrice}",
                                                        maxLines: 1,
                                                        softWrap: false,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: AppTheme.h2,
                                                      ),
                                                      Text(
                                                        "${controller.cartItems.length} items in cart",
                                                        maxLines: 1,
                                                        softWrap: false,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style:
                                                            AppTheme.bodyMedium,
                                                      ),
                                                    ],
                                                  ),
                                                ),

                                                const SizedBox(width: 6),

                                                // Checkout button
                                                Container(
                                                  height: 38,
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 10,
                                                      ),
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.primary,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          AppDimensions
                                                              .radiusXL,
                                                        ),
                                                    border: Border.all(
                                                      color: AppColors.border,
                                                      width: AppDimensions
                                                          .borderWidth,
                                                    ),
                                                    boxShadow:
                                                        AppTheme.cardShadow,
                                                  ),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Text(
                                                        "Checkout",
                                                        maxLines: 1,
                                                        softWrap: false,
                                                        style: AppTheme.h2
                                                            .copyWith(
                                                              color: AppColors
                                                                  .textOnPrimary,
                                                            ),
                                                      ),
                                                      const SizedBox(width: 5),
                                                      Icon(
                                                        Icons.arrow_forward,
                                                        color: AppColors
                                                            .textOnPrimary,
                                                        size: 20,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            )
                                          : const SizedBox(
                                              key: ValueKey('empty-cart'),
                                            ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Cart count badge
                          if (hasItems)
                            Positioned(
                              left: 38,
                              top: 3,
                              child:
                                  Container(
                                        alignment: Alignment.center,
                                        height: 17,
                                        width: 17,
                                        decoration: BoxDecoration(
                                          color: AppColors.primary,
                                          borderRadius: BorderRadius.circular(
                                            AppDimensions.radiusXL,
                                          ),
                                          border: Border.all(
                                            color: AppColors.border,
                                            width: AppDimensions.borderWidth,
                                          ),
                                          boxShadow: AppTheme.cardShadow,
                                        ),
                                        child: Text(
                                          controller.cartItems.length
                                              .toString(),
                                          style: AppTheme.navLabel.copyWith(
                                            color: AppColors.textOnPrimary,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      )
                                      .animate()
                                      .fadeIn(duration: 250.ms)
                                      .scale(
                                        begin: const Offset(0.5, 0.5),
                                        end: const Offset(1, 1),
                                        duration: 300.ms,
                                        curve: Curves.easeOutBack,
                                      ),
                            ),
                        ],
                      ),
                    );
                  },
                );
              }),

              const SizedBox(height: AppTheme.spacingLG),
            ],
          ),
        ),
      ),
    );
  }
}

Widget build_product_item(
  String category,
  String price,
  String stock,
  String title,
  int quantity,
  VoidCallback onAdd,
  VoidCallback onDecrease,
) {
  final controller = Get.find<Newsalecontroller>();
  final bool isOutOfStock = (int.tryParse(stock) ?? 0) <= 0;
  final bool isInCart = quantity > 0;
  return Container(
    padding: AppTheme.cardPadding,
    decoration: BoxDecoration(
      color: AppColors.cardSurface,
      borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
      border: Border.all(
        color: AppColors.border,
        width: AppDimensions.borderWidth,
      ),
      boxShadow: AppTheme.cardShadow,
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        //stack
        Stack(
          children: [
            Container(
              alignment: Alignment.center,
              color: AppColors.grey,
              width: double.infinity,
              child: Image.network(
                "https://t4.ftcdn.net/jpg/17/56/46/65/360_F_1756466505_lKBSuhez5K9F0Z5i2luH59Vi9hufRfJF.jpg",
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.broken_image,
                    color: AppColors.primary,
                    size: 40,
                  );
                },
              ),
            ),
            Positioned(
              top: 0,
              left: 00,
              child: Container(
                alignment: Alignment.centerLeft,
                // height: 30,
                padding: EdgeInsets.only(
                  left: 10.0,
                  right: 10.0,
                  top: 5,
                  bottom: 5,
                ),
                decoration: BoxDecoration(
                  color: isOutOfStock
                      ? AppColors.cardRedIcon
                      : AppColors.cardGreenIcon,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
                ),
                //stock
                child: Text(
                  "${stock} in stock",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.badge.copyWith(
                    fontWeight: FontWeight.w900,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),
          ],
        ),
        //
        Text(
          // category.toUpperCase(),
          category,
          overflow: TextOverflow.ellipsis,
          style: AppTheme.bodySmall.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: AppTheme.spacingXS),
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTheme.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: AppTheme.spacingXS),
        Text(
          "Rs. ${price}",
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: AppTheme.h1.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: AppTheme.spacingLG),
        //button
        if (isOutOfStock)
          //outofstock
          Container(
            height: 40,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.surfaceBackground,
              borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
              border: Border.all(
                color: AppColors.border,
                width: AppDimensions.borderWidth,
              ),
            ),
            child: Text(
              "Unavailable",
              style: AppTheme.bodyMedium.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          )
        else if (!isInCart)
          Container(
            height: 40,
            width: double.infinity,
            padding: AppTheme.screenPadding,
            decoration: BoxDecoration(
              color: AppColors.ambientOrb,
              borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
              border: Border.all(
                color: AppColors.border,
                width: AppDimensions.borderWidth,
              ),
              boxShadow: AppTheme.cardShadow,
            ),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                onAdd();
                print(controller.cartItems.map((e) => e.toMap()).toList());
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_outlined, color: AppColors.primary),
                  SizedBox(width: 5),
                  Text(
                    "Add",
                    style: AppTheme.bodyLarge.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          Container(
            height: 40,
            width: double.infinity,
            padding: AppTheme.screenPadding,
            decoration: BoxDecoration(
              color: AppColors.ambientOrb,
              borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
              border: Border.all(
                color: AppColors.border,
                width: AppDimensions.borderWidth,
              ),
              boxShadow: AppTheme.cardShadow,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: onDecrease,
                  child: Container(
                    height: 28,
                    width: 28,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Icon(Icons.remove),
                  ),
                ),
                //quantity
                Text(
                  "$quantity",
                  style: AppTheme.bodyLarge.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                GestureDetector(
                  onTap: onAdd,
                  child: Container(
                    height: 28,
                    width: 28,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Icon(Icons.add, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}
