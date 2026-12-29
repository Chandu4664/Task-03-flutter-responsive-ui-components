import 'package:flutter/material.dart';
import '../models/feed_item.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../widgets/custom_button.dart';

class ItemDetailsScreen extends StatefulWidget {
  final FeedItem item;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  const ItemDetailsScreen({
    super.key,
    required this.item,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  State<ItemDetailsScreen> createState() => _ItemDetailsScreenState();
}

class _ItemDetailsScreenState extends State<ItemDetailsScreen> {
  bool _bookmarked = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final hPad = Responsive.horizontalPadding(context);

    final heroPanel = Hero(
      tag: 'icon-${item.id}',
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          color: item.accentColor.withOpacity(0.14),
          borderRadius: BorderRadius.circular(AppTokens.radiusLg),
        ),
        child: Center(
          child: Icon(item.icon, size: 76, color: item.accentColor),
        ),
      ),
    );

    final bodyPanel = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Chip(
          label: Text(item.category),
          backgroundColor: item.accentColor.withOpacity(0.12),
          side: BorderSide.none,
        ),
        const SizedBox(height: AppTokens.sm),
        Text(item.title, style: Theme.of(context).textTheme.displaySmall),
        const SizedBox(height: AppTokens.sm),
        Row(
          children: [
            const Icon(Icons.star_rounded, size: 18, color: AppTokens.accent),
            const SizedBox(width: 4),
            Text('${item.rating} rating'),
            const SizedBox(width: AppTokens.md),
            const Icon(Icons.schedule_rounded, size: 17),
            const SizedBox(width: 4),
            Text('${item.readTime} read'),
          ],
        ),
        const SizedBox(height: AppTokens.lg),
        Text(item.summary, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppTokens.sm),
        Text(item.details, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: AppTokens.xl),
        CustomButton(
          label: _bookmarked ? 'Saved to Collection' : 'Save Pattern',
          icon: _bookmarked ? Icons.check_rounded : Icons.bookmark_add_rounded,
          onPressed: () {
            setState(() => _bookmarked = !_bookmarked);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(_bookmarked ? 'Pattern saved locally.' : 'Removed from collection.'),
                duration: const Duration(seconds: 2),
              ),
            );
          },
        ),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pattern Details'),
        actions: [
          IconButton(
            onPressed: widget.onToggleFavorite,
            icon: Icon(
              widget.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: widget.isFavorite ? const Color(0xFFF43F5E) : null,
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 700;
          return SingleChildScrollView(
            padding: EdgeInsets.all(hPad),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 5, child: heroPanel),
                      const SizedBox(width: AppTokens.xl),
                      Expanded(flex: 6, child: bodyPanel),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      heroPanel,
                      const SizedBox(height: AppTokens.lg),
                      bodyPanel,
                    ],
                  ),
          );
        },
      ),
    );
  }
}
