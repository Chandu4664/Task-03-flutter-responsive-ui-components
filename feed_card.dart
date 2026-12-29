import 'package:flutter/material.dart';
import '../models/feed_item.dart';
import '../theme/app_theme.dart';

/// Reusable adaptive card featuring a Hero badge and animated favorite toggle.
class FeedCard extends StatelessWidget {
  final FeedItem item;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final VoidCallback onTap;

  const FeedCard({
    super.key,
    required this.item,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Hero(
                    tag: 'icon-${item.id}',
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: item.accentColor.withOpacity(0.14),
                        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                      ),
                      child: Icon(item.icon, color: item.accentColor),
                    ),
                  ),
                  const SizedBox(width: AppTokens.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.category.toUpperCase(),
                          style: textTheme.bodySmall?.copyWith(
                            color: item.accentColor,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.6,
                          ),
                        ),
                        Text(
                          item.title,
                          style: textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: onToggleFavorite,
                    icon: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
                      child: Icon(
                        isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        key: ValueKey(isFavorite),
                        color: isFavorite ? Colors.roseAccent : Theme.of(context).hintColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.sm),
              Text(
                item.summary,
                style: textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const Spacer(),
              const SizedBox(height: AppTokens.sm),
              Row(
                children: [
                  const Icon(Icons.star_rounded, size: 16, color: AppTokens.accent),
                  const SizedBox(width: 4),
                  Text('${item.rating}', style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(width: AppTokens.md),
                  Icon(Icons.schedule_rounded, size: 15, color: Theme.of(context).hintColor),
                  const SizedBox(width: 4),
                  Text(item.readTime, style: textTheme.bodySmall),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

extension _RoseAccent on Colors {
  static const Color roseAccent = Color(0xFFF43F5E);
}
