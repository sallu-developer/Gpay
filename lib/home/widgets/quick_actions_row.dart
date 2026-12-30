import 'package:flutter/material.dart';

import '../home_colors.dart';
import '../home_models.dart';

/// 4 top quick-action tiles + horizontal feature pill strip.
class QuickActionsSection extends StatelessWidget {
  const QuickActionsSection({
    super.key,
    required this.actions,
    required this.chips,
    required this.onActionTap,
    required this.onChipTap,
  });

  final List<QuickActionItem> actions;
  final List<MiniFeatureChip> chips;
  final ValueChanged<QuickActionItem> onActionTap;
  final ValueChanged<MiniFeatureChip> onChipTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: actions
                .map(
                  (action) => Expanded(
                    child: InkWell(
                      onTap: () => onActionTap(action),
                      borderRadius: BorderRadius.circular(14),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: AppHomeColors.quickActionBg,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              alignment: Alignment.center,
                              child: Icon(
                                action.icon,
                                size: 25,
                                color: const Color(0xFF041E49),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              action.label,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              style: const TextStyle(
                                fontSize: 12.5,
                                height: 1.22,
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
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 54,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: chips.length,
            separatorBuilder: (context, index) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final chip = chips[index];
              return Material(
                color: Colors.white,
                shape: StadiumBorder(
                  side: BorderSide(color: AppHomeColors.borderLight, width: 1),
                ),
                child: InkWell(
                  onTap: () => onChipTap(chip),
                  customBorder: const StadiumBorder(),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 6, 18, 6),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: chip.iconBg,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            chip.icon,
                            size: 19,
                            color: chip.iconColor,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              chip.title,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppHomeColors.textPrimary,
                                height: 1.15,
                              ),
                            ),
                            Text(
                              chip.subtitle,
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: AppHomeColors.textSecondary,
                                height: 1.15,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
