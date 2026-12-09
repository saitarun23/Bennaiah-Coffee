import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../state/cart_controller.dart';

class CartBadge extends StatelessWidget {
  final bool filled;
  const CartBadge({super.key, this.filled = false});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: CartController.instance,
      builder: (context, _) {
        final count = CartController.instance.count;
        return Badge(
          isLabelVisible: count > 0,
          label: Text('$count'),
          backgroundColor: AppColors.terracotta,
          child: Icon(
            filled ? Icons.shopping_bag : Icons.shopping_bag_outlined,
            color: filled ? AppColors.primary : null,
          ),
        );
      },
    );
  }
}