import 'package:flutter/material.dart';

import '../home_colors.dart';
import '../home_models.dart';

/// "Suggestions for you" circular brand row + centered "Bharat Connect" footer.
class SuggestionsSection extends StatelessWidget {
  const SuggestionsSection({
    super.key,
    required this.items,
    required this.onSuggestionTap,
  });

  final List<SuggestionItem> items;
  final ValueChanged<SuggestionItem> onSuggestionTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Suggestions for you',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: HomeColors.textPrimary,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: items
                .map(
                  (item) => Expanded(
                    child: _SuggestionTile(
                      item: item,
                      onTap: () => onSuggestionTap(item),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 36),
          const Center(child: _BharatConnectMark()),
        ],
      ),
    );
  }
}

class _SuggestionTile extends StatelessWidget {
  const _SuggestionTile({
    required this.item,
    required this.onTap,
  });

  final SuggestionItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildBrandAvatar(item),
            const SizedBox(height: 8),
            Text(
              item.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                height: 1.2,
                fontWeight: FontWeight.w500,
                color: HomeColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBrandAvatar(SuggestionItem item) {
    if (item.imageAsset != null) {
      return CircleAvatar(
        radius: 28,
        backgroundImage: AssetImage(item.imageAsset!),
      );
    }

    switch (item.brandStyle) {
      case SuggestionBrandStyle.streamingGradient:
        return Container(
          width: 56,
          height: 56,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF0072FF),
                Color(0xFF8E2DE2),
                Color(0xFFE91E63),
              ],
            ),
          ),
          alignment: Alignment.center,
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.auto_awesome, color: Colors.white, size: 22),
              Text(
                'Hotstar',
                style: TextStyle(
                  fontSize: 8.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.0,
                ),
              ),
            ],
          ),
        );

      case SuggestionBrandStyle.telecomRed:
        return Container(
          width: 56,
          height: 56,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFFEE2737),
          ),
          alignment: Alignment.center,
          child: const Text(
            'VI',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: -1,
            ),
          ),
        );

      case SuggestionBrandStyle.videoBadge:
        return Container(
          width: 56,
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(color: HomeColors.borderLight, width: 1.2),
          ),
          alignment: Alignment.center,
          child: const FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.play_circle_fill_rounded,
                  size: 16,
                  color: Color(0xFFFF0000),
                ),
                SizedBox(width: 2),
                Text(
                  'Prem',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: HomeColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        );

      case SuggestionBrandStyle.bankOrange:
        return Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(color: HomeColors.borderLight, width: 1.2),
          ),
          alignment: Alignment.center,
          child: Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFF37021), Color(0xFFB31E23)],
              ),
            ),
            alignment: Alignment.center,
            child: const Text(
              'i',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w900,
                fontStyle: FontStyle.italic,
                color: Colors.white,
                height: 1.0,
              ),
            ),
          ),
        );
    }
  }
}

class _BharatConnectMark extends StatelessWidget {
  const _BharatConnectMark();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.swap_horiz_rounded,
          size: 20,
          color: HomeColors.textPrimary,
        ),
        const SizedBox(width: 4),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bharat',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: HomeColors.textPrimary,
                height: 0.95,
              ),
            ),
            Text(
              'Connect',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: HomeColors.textSecondary,
                height: 1.0,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
