import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../data/dummy_data.dart';
// import '../../widgets/app_image.dart';
import '../../widgets/logo_mark.dart';
import '../../widgets/category_tile.dart';
import '../../widgets/hero_carousel.dart';
import '../../widgets/product_card.dart';
import '../../widgets/section_header.dart';
import '../category/category_screen.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onSeeAll;
  const HomeScreen({super.key, required this.onSeeAll});

  void _openShop(BuildContext context,
      {String? categoryId, bool autofocus = false}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryScreen(
          initialCategoryId: categoryId,
          showBack: true,
          autofocus: autofocus,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final best = products.where((p) => p.bestSeller).toList();
    final inSeason = products.where((p) => p.isNew).toList();

      return SafeArea(
      top: false,
      child: CustomScrollView(
        slivers: [
               // ---------- Header (white) ----------
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.fromLTRB(
                20,
                MediaQuery.of(context).padding.top + 14,
                20,
                20,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.ink.withValues(alpha: 0.06),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Logo, name, notification
                  Row(
                    children: [
                      const LogoMark(size: 56),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Bennaiah',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                    color: AppColors.primary,
                                    letterSpacing: 1,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Container(
                                  width: 14,
                                  height: 1.5,
                                  color: AppColors.gold,
                                ),
                                const SizedBox(width: 6),
                                const Flexible(
                                  child: Text(
                                    'FINEST PROCESSED FOODS',
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: AppColors.olive,
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Stack(
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.border),
                            ),
                            child: const Icon(
                              Icons.notifications_none,
                              color: AppColors.textDark,
                              size: 23,
                            ),
                          ),
                          Positioned(
                            top: 11,
                            right: 12,
                            child: Container(
                              width: 9,
                              height: 9,
                              decoration: BoxDecoration(
                                color: AppColors.terracotta,
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: Colors.white, width: 1.5),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Search bar inside the header
                  GestureDetector(
                    onTap: () => _openShop(context, autofocus: true),
                    child: Container(
                      height: 54,
                      padding: const EdgeInsets.only(left: 16, right: 8),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search, color: AppColors.primary),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text(
                              'Search milk, fruits, vegetables...',
                              style: TextStyle(color: AppColors.textMuted),
                            ),
                          ),
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.tune,
                                color: Colors.white, size: 18),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Space between header and hero
          const SliverToBoxAdapter(child: SizedBox(height: 22)),          // ---------- Hero ----------
          SliverToBoxAdapter(
            child: HeroCarousel(
              onShop: (id) => _openShop(context, categoryId: id),
            ),
          ),

          // ---------- Categories ----------
          SliverToBoxAdapter(
            child: SectionHeader(
              eyebrow: 'From our farm',
              title: 'Shop by category',
              actionLabel: 'See all',
              onAction: onSeeAll,
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, i) => CategoryTile(
                  category: categories[i],
                  onTap: () =>
                      _openShop(context, categoryId: categories[i].id),
                ),
                childCount: categories.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 1.05,
              ),
            ),
          ),

          // ---------- Promise band ----------
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 26, 20, 0),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  color: AppColors.forest,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _Promise(Icons.eco_outlined, '100%\nNatural'),
                    _Promise(Icons.agriculture_outlined, 'Farm\nfresh'),
                    _Promise(Icons.verified_outlined, 'Quality\nassured'),
                    _Promise(Icons.local_shipping_outlined, 'Doorstep\ndelivery'),
                  ],
                ),
              ),
            ),
          ),

          // ---------- In season ----------
          SliverToBoxAdapter(
            child: SectionHeader(
              eyebrow: 'Hand picked',
              title: 'In season now',
              actionLabel: 'View all',
              onAction: onSeeAll,
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 272,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: inSeason.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, i) => SizedBox(
                  width: 172,
                  child: ProductCard(product: inSeason[i]),
                ),
              ),
            ),
          ),

          // ---------- Best sellers ----------
          const SliverToBoxAdapter(
            child: SectionHeader(
              eyebrow: 'Loved by families',
              title: 'Best sellers',
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, i) => ProductCard(product: best[i]),
                childCount: best.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.66,
              ),
            ),
          ),

          // ---------- Footer note ----------
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 34, 20, 36),
              child: Column(
                children: [
                  Container(width: 36, height: 2, color: AppColors.gold),
                  const SizedBox(height: 14),
                  Text(
                    'Pure. Traditional. Bennaiah.',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontSize: 16,
                          color: AppColors.textMuted,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Promise extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Promise(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.goldLight, size: 26),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            height: 1.3,
          ),
        ),
      ],
    );
  }
}