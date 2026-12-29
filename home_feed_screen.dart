import 'package:flutter/material.dart';
import '../data/mock_items.dart';
import '../models/feed_item.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../widgets/feed_card.dart';

class HomeFeedScreen extends StatefulWidget {
  final Set<String> favoriteIds;
  final ValueChanged<String> onToggleFavorite;
  final ValueChanged<FeedItem> onOpenItem;
  final bool isDark;
  final ValueChanged<bool> onToggleTheme;

  const HomeFeedScreen({
    super.key,
    required this.favoriteIds,
    required this.onToggleFavorite,
    required this.onOpenItem,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<HomeFeedScreen> createState() => _HomeFeedScreenState();
}

class _HomeFeedScreenState extends State<HomeFeedScreen> {
  String _selectedCategory = 'All';
  static const _categories = ['All', 'Layout', 'Theming', 'Motion'];

  @override
  Widget build(BuildContext context) {
    final hPad = Responsive.horizontalPadding(context);
    final filtered = _selectedCategory == 'All'
        ? mockFeedItems
        : mockFeedItems.where((e) => e.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover Components'),
        actions: [
          IconButton(
            tooltip: 'Toggle Light/Dark theme',
            onPressed: () => widget.onToggleTheme(!widget.isDark),
            icon: Icon(widget.isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: hPad, vertical: AppTokens.sm),
            child: Row(
              children: _categories.map((cat) {
                final selected = cat == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.only(right: AppTokens.sm),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final cols = Responsive.gridColumns(constraints.maxWidth);
                return GridView.builder(
                  padding: EdgeInsets.fromLTRB(hPad, AppTokens.sm, hPad, AppTokens.lg),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: cols,
                    mainAxisSpacing: AppTokens.md,
                    crossAxisSpacing: AppTokens.md,
                    mainAxisExtent: 186,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, i) {
                    final item = filtered[i];
                    return FeedCard(
                      item: item,
                      isFavorite: widget.favoriteIds.contains(item.id),
                      onToggleFavorite: () => widget.onToggleFavorite(item.id),
                      onTap: () => widget.onOpenItem(item),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
