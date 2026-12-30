import 'package:flutter/material.dart';

import '../home_colors.dart';
import '../home_models.dart';

/// "Bills & recharges" section with brand circles row + category shortcut circles row.
class BillsRechargesSection extends StatelessWidget {
  const BillsRechargesSection({
    super.key,
    required this.brands,
    required this.shortcuts,
    required this.onManageTap,
    required this.onBrandTap,
    required this.onShortcutTap,
  });

  final List<BrandBillItem> brands;
  final List<BillShortcutItem> shortcuts;
  final VoidCallback onManageTap;
  final ValueChanged<BrandBillItem> onBrandTap;
  final ValueChanged<BillShortcutItem> onShortcutTap;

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
                  'Bills & recharges',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: AppHomeColors.textPrimary,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
              InkWell(
                onTap: onManageTap,
                borderRadius: BorderRadius.circular(8),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Manage',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: AppHomeColors.primaryBlue,
                        ),
                      ),
                      SizedBox(width: 2),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: AppHomeColors.primaryBlue,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: brands
                .map(
                  (brand) => Expanded(
                    child: InkWell(
                      onTap: () => onBrandTap(brand),
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: Column(
                          children: [
                            _BrandCircle(item: brand),
                            const SizedBox(height: 7),
                            Text(
                              brand.name,
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w500,
                                color: AppHomeColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: shortcuts
                .map(
                  (shortcut) => Expanded(
                    child: InkWell(
                      onTap: () => onShortcutTap(shortcut),
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: Column(
                          children: [
                            Container(
                              width: 54,
                              height: 54,
                              decoration: const BoxDecoration(
                                color: AppHomeColors.softBlueBg,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Icon(
                                shortcut.icon,
                                size: 24,
                                color: const Color(0xFF041E49),
                              ),
                            ),
                            const SizedBox(height: 7),
                            Text(
                              shortcut.label,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              style: const TextStyle(
                                fontSize: 12,
                                height: 1.2,
                                fontWeight: FontWeight.w500,
                                color: AppHomeColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _BrandCircle extends StatelessWidget {
  const _BrandCircle({required this.item});

  final BrandBillItem item;

  @override
  Widget build(BuildContext context) {
    if (item.imageAsset != null) {
      return CircleAvatar(
        radius: 27,
        backgroundImage: AssetImage(item.imageAsset!),
      );
    }

    switch (item.brandKey) {
      case 'hbo':
        return Container(
          width: 54,
          height: 54,
          decoration: const BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Text(
            'HBO',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: -0.3,
            ),
          ),
        );

      case 'jio':
        return Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppHomeColors.borderLight, width: 1.1),
          ),
          alignment: Alignment.center,
          child: Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              color: Color(0xFFD9232A),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              'Jio',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        );

      case 'netflix':
        return Container(
          width: 54,
          height: 54,
          padding: const EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppHomeColors.borderLight, width: 1.1),
          ),
          alignment: Alignment.center,
          child: const FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              'NETFLIX',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w900,
                color: Color(0xFFE50914),
                letterSpacing: 0.2,
              ),
            ),
          ),
        );

      default:
        return Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppHomeColors.borderLight, width: 1.1),
          ),
          alignment: Alignment.center,
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'amazon',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF232F3E),
                  height: 0.9,
                  letterSpacing: -0.2,
                ),
              ),
              SizedBox(height: 1),
              Icon(
                Icons.trending_flat_rounded,
                size: 14,
                color: Color(0xFFFF9900),
              ),
            ],
          ),
        );
    }
  }
}
