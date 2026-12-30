import 'package:flutter/material.dart';

import '../home_colors.dart';
import '../home_models.dart';
import 'play_triangle_icon.dart';

/// "Payment categories" header + 3x3 rounded tile grid.
class PaymentCategoriesGrid extends StatelessWidget {
  const PaymentCategoriesGrid({
    super.key,
    required this.categories,
    required this.onViewAll,
    required this.onCategoryTap,
  });

  final List<PaymentCategoryItem> categories;
  final VoidCallback onViewAll;
  final ValueChanged<PaymentCategoryItem> onCategoryTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Payment categories',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: HomeColors.textPrimary,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
              InkWell(
                onTap: onViewAll,
                borderRadius: BorderRadius.circular(8),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View all',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: HomeColors.primaryBlue,
                        ),
                      ),
                      SizedBox(width: 2),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: HomeColors.primaryBlue,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (categories.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text(
                'No matching categories found.',
                style: TextStyle(
                  fontSize: 13.5,
                  color: HomeColors.textSecondary,
                ),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.02,
              ),
              itemBuilder: (context, index) {
                final category = categories[index];
                return _CategoryTile(
                  item: category,
                  onTap: () => onCategoryTap(category),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.item,
    required this.onTap,
  });

  final PaymentCategoryItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: HomeColors.surfaceTint,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (item.usePlayTriangle)
                const PlayTriangleIcon(size: 26)
              else
                Icon(
                  item.icon,
                  size: 26,
                  color: HomeColors.primaryBlue,
                ),
              const SizedBox(height: 10),
              Text(
                item.label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12.5,
                  height: 1.25,
                  fontWeight: FontWeight.w500,
                  color: HomeColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
