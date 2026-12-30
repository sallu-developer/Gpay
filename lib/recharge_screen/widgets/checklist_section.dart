import 'package:flutter/material.dart';

import '../home_colors.dart';
import '../home_models.dart';
import 'play_triangle_icon.dart';

/// "Your checklist" section with avatar rows and full-width outlined "View all" button.
class ChecklistSection extends StatelessWidget {
  const ChecklistSection({
    super.key,
    required this.items,
    required this.onAddNew,
    required this.onViewAll,
    required this.onItemTap,
  });

  final List<ChecklistItem> items;
  final VoidCallback onAddNew;
  final VoidCallback onViewAll;
  final ValueChanged<ChecklistItem> onItemTap;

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
                  'Your checklist (${items.length})',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: HomeColors.textPrimary,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
              InkWell(
                onTap: onAddNew,
                borderRadius: BorderRadius.circular(8),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  child: Text(
                    'Add new',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: HomeColors.primaryBlue,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (items.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text(
                'No matching checklist items found.',
                style: TextStyle(
                  fontSize: 13.5,
                  color: HomeColors.textSecondary,
                ),
              ),
            )
          else
            ...items.map(
              (item) => _ChecklistTile(
                item: item,
                onTap: () => onItemTap(item),
              ),
            ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: OutlinedButton(
              onPressed: onViewAll,
              style: OutlinedButton.styleFrom(
                foregroundColor: HomeColors.primaryBlue,
                side: const BorderSide(color: HomeColors.borderDark, width: 1),
                shape: const StadiumBorder(),
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: const Text('View all'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChecklistTile extends StatelessWidget {
  const _ChecklistTile({
    required this.item,
    required this.onTap,
  });

  final ChecklistItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ChecklistAvatar(item: item),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w500,
                      color: HomeColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: HomeColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    item.detail,
                    style: const TextStyle(
                      fontSize: 13,
                      color: HomeColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChecklistAvatar extends StatelessWidget {
  const _ChecklistAvatar({required this.item});

  final ChecklistItem item;

  @override
  Widget build(BuildContext context) {
    if (item.imageAsset != null) {
      return CircleAvatar(
        radius: 21,
        backgroundImage: AssetImage(item.imageAsset!),
      );
    }

    switch (item.avatarType) {
      case ChecklistAvatarType.contactPhoto:
        return SizedBox(
          width: 42,
          height: 42,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF5D4037), Color(0xFF211714)],
                  ),
                ),
                child: const Icon(
                  Icons.person,
                  size: 24,
                  color: Color(0xFFEBD3C5),
                ),
              ),
              Positioned(
                right: -1,
                bottom: -1,
                child: Container(
                  width: 17,
                  height: 17,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: HomeColors.borderLight, width: 1),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'a',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFFE40000),
                      height: 1,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );

      case ChecklistAvatarType.telecomBadge:
        return Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: HomeColors.borderLight, width: 1.1),
          ),
          alignment: Alignment.center,
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'a',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFFE40000),
                  height: 0.9,
                ),
              ),
              Text(
                'airtel',
                style: TextStyle(
                  fontSize: 7.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFE40000),
                  height: 1.0,
                ),
              ),
            ],
          ),
        );

      case ChecklistAvatarType.playBadge:
        return Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: HomeColors.borderLight, width: 1.1),
          ),
          alignment: Alignment.center,
          child: const PlayTriangleIcon(size: 22),
        );
    }
  }
}
