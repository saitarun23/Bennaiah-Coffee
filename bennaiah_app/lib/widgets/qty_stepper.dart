import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../models/product.dart';
import '../state/cart_controller.dart';

class QtyStepper extends StatelessWidget {
  final Product product;
  final bool large;

  const QtyStepper({super.key, required this.product, this.large = false});

  @override
  Widget build(BuildContext context) {
    final cart = CartController.instance;
    final h = large ? 48.0 : 36.0;

    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) {
        final qty = cart.qtyOf(product.id);

        if (qty == 0) {
          if (!large) {
            return Material(
              color: AppColors.primary,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => cart.add(product),
                child: SizedBox(
                  width: h,
                  height: h,
                  child: const Icon(Icons.add, color: Colors.white, size: 20),
                ),
              ),
            );
          }
          return SizedBox(
            height: h,
            child: OutlinedButton(
              onPressed: () => cart.add(product),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary, width: 1.2),
                minimumSize: const Size(140, 48),
                padding: const EdgeInsets.symmetric(horizontal: 24),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: const Text('ADD',
                  style: TextStyle(fontWeight: FontWeight.w800)),
            ),
          );
        }

        Widget btn(IconData icon, VoidCallback onTap) => InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(h / 2),
              child: SizedBox(
                width: large ? 46 : 30,
                height: h,
                child: Icon(icon, size: large ? 20 : 16, color: Colors.white),
              ),
            );

        return Container(
          height: h,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(h / 2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              btn(Icons.remove, () => cart.remove(product)),
              Text(
                '$qty',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                ),
              ),
              btn(Icons.add, () => cart.add(product)),
            ],
          ),
        );
      },
    );
  }
}