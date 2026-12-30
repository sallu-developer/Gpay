import 'package:flutter/material.dart';

import '../home_colors.dart';
import '../home_models.dart';

/// Reusable 4-column circular avatar grid used for People and Businesses sections.
class AvatarGridSection extends StatelessWidget {
  const AvatarGridSection({
    super.key,
    required this.title,
    required this.items,
    required this.onItemTap,
    this.actionLabel,
    this.onActionTap,
  });

  final String title;
  final List<AvatarPersonItem> items;
  final ValueChanged<AvatarPersonItem> onItemTap;
  final String? actionLabel;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: AppHomeColors.textPrimary,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
              if (actionLabel != null)
                InkWell(
                  onTap: onActionTap,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          actionLabel!,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: AppHomeColors.primaryBlue,
                          ),
                        ),
                        const SizedBox(width: 2),
                        const Icon(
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
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 14,
              crossAxisSpacing: 8,
              childAspectRatio: 0.84,
            ),
            itemBuilder: (context, index) {
              final item = items[index];
              return InkWell(
                onTap: () => onItemTap(item),
                borderRadius: BorderRadius.circular(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    _buildCircle(item),
                    const SizedBox(height: 7),
                    Text(
                      item.name,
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
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCircle(AvatarPersonItem item) {
    if (item.imageAsset != null) {
      return CircleAvatar(
        radius: 27,
        backgroundImage: AssetImage(item.imageAsset!),
      );
    }

    if (item.isMore) {
      return Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: AppHomeColors.borderLight, width: 1.2),
        ),
        child: Icon(
          item.icon ?? Icons.keyboard_arrow_down_rounded,
          color: AppHomeColors.primaryBlue,
          size: 26,
        ),
      );
    }

    if (item.brandKey != null) {
      return _buildBrandBadge(item.brandKey!);
    }

    if (item.isPhotoPlaceholder) {
      final colors =
          item.photoColors ?? const [Color(0xFF607D8B), Color(0xFF37474F)];
      return Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: colors,
          ),
        ),
        child: const Icon(
          Icons.person,
          color: Color(0xFFEFEBE9),
          size: 30,
        ),
      );
    }

    return Container(
      width: 54,
      height: 54,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: item.bgColor ?? AppHomeColors.softBlueBg,
      ),
      alignment: Alignment.center,
      child: item.icon != null
          ? Icon(
              item.icon,
              size: 24,
              color: item.bgColor == const Color(0xFFE8F0FE)
                  ? const Color(0xFF041E49)
                  : Colors.white,
            )
          : Text(
              item.initial ?? '?',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
    );
  }

  Widget _buildBrandBadge(String brandKey) {
    switch (brandKey) {
      case 'zomato':
        return Container(
          width: 54,
          height: 54,
          padding: const EdgeInsets.symmetric(horizontal: 5),
          decoration: const BoxDecoration(
            color: Color(0xFFE23744),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              'zomato',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                fontStyle: FontStyle.italic,
                color: Colors.white,
                letterSpacing: -0.3,
              ),
            ),
          ),
        );

      case 'swiggy':
        return Container(
          width: 54,
          height: 54,
          decoration: const BoxDecoration(
            color: Color(0xFFFC8019),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.location_on_rounded,
            size: 30,
            color: Colors.white,
          ),
        );

      case 'flipkart':
        return Container(
          width: 54,
          height: 54,
          decoration: const BoxDecoration(
            color: Color(0xFF2874F0),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'f',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w900,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFFFFE500),
                  height: 0.95,
                ),
              ),
            ],
          ),
        );

      case 'bigbasket':
        return Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppHomeColors.borderLight, width: 1.1),
          ),
          alignment: Alignment.center,
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'b',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFFE53935),
                  height: 1,
                ),
              ),
              Text(
                'b',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF1F1F1F),
                  height: 1,
                ),
              ),
            ],
          ),
        );

      case 'myntra':
        return Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppHomeColors.borderLight, width: 1.1),
          ),
          alignment: Alignment.center,
          child: ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [
                Color(0xFFFF3F6C),
                Color(0xFFFF905A),
                Color(0xFFF1266F),
              ],
            ).createShader(bounds),
            child: const Text(
              'M',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ),
        );

      case 'uber':
        return Container(
          width: 54,
          height: 54,
          decoration: const BoxDecoration(
            color: Color(0xFF000000),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Text(
            'Uber',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              letterSpacing: -0.2,
            ),
          ),
        );

      case 'apollo':
      default:
        return Container(
          width: 54,
          height: 54,
          padding: const EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            color: const Color(0xFF02475B),
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF00B38E), width: 1.5),
          ),
          alignment: Alignment.center,
          child: const FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              'Apollo',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFFFFC107),
              ),
            ),
          ),
        );
    }
  }
}
