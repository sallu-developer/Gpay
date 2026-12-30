import 'package:flutter/material.dart';

import '../profile_colors.dart';
import '../profile_models.dart';

/// Vertical list of profile actions (cards, QR code, Autopay, UPI Circle, Settings, etc.).
class ProfileMenuList extends StatelessWidget {
  const ProfileMenuList({
    super.key,
    required this.items,
    required this.onItemTap,
  });

  final List<ProfileMenuItem> items;
  final ValueChanged<ProfileMenuItem> onItemTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items
          .map(
            (item) => InkWell(
              onTap: () => onItemTap(item),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                child: Row(
                  crossAxisAlignment: item.subtitle != null
                      ? CrossAxisAlignment.start
                      : CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        top: item.subtitle != null ? 2 : 0,
                      ),
                      child: Icon(
                        item.icon,
                        size: 24,
                        color: ProfileColors.primaryBlue,
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w500,
                              color: ProfileColors.textPrimary,
                            ),
                          ),
                          if (item.subtitle != null) ...[
                            const SizedBox(height: 3),
                            Text(
                              item.subtitle!,
                              style: const TextStyle(
                                fontSize: 13.5,
                                color: ProfileColors.textSecondary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (item.trailingText != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        item.trailingText!,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: ProfileColors.primaryBlue,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
