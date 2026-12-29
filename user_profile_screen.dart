import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../widgets/theme_toggle_tile.dart';

class UserProfileScreen extends StatelessWidget {
  final int savedCount;
  final bool isDark;
  final ValueChanged<bool> onToggleTheme;

  const UserProfileScreen({
    super.key,
    required this.savedCount,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    final hPad = Responsive.horizontalPadding(context);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('User Profile')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: EdgeInsets.all(hPad),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppTokens.lg),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: scheme.primary.withOpacity(0.15),
                        child: Text(
                          'AM',
                          style: TextStyle(
                            color: scheme.primary,
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppTokens.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Aarav Mehta', style: Theme.of(context).textTheme.headlineSmall),
                            Text('Mobile UI Engineer • Bengaluru', style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppTokens.md),
              LayoutBuilder(
                builder: (context, constraints) {
                  final stats = [
                    ('Saved', '$savedCount'),
                    ('Screens', '4'),
                    ('Themes', '2'),
                  ];
                  return Row(
                    children: stats.map((s) {
                      return Expanded(
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: AppTokens.md),
                            child: Column(
                              children: [
                                Text(s.$2, style: Theme.of(context).textTheme.headlineSmall),
                                Text(s.$1, style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
              const SizedBox(height: AppTokens.lg),
              Text('Appearance', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppTokens.sm),
              ThemeToggleTile(isDark: isDark, onChanged: onToggleTheme),
              const SizedBox(height: AppTokens.md),
              Card(
                child: Column(
                  children: const [
                    ListTile(
                      leading: Icon(Icons.layers_rounded),
                      title: Text('Adaptive Breakpoints'),
                      subtitle: Text('Compact <600 • Medium 600–839 • Expanded 840+'),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.animation_rounded),
                      title: Text('Motion Profile'),
                      subtitle: Text('Fade-slide routes & tactile press scaling'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
