import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ThemeToggleTile extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onChanged;

  const ThemeToggleTile({
    super.key,
    required this.isDark,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: SwitchListTile.adaptive(
        contentPadding: const EdgeInsets.symmetric(horizontal: AppTokens.md, vertical: 4),
        secondary: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: Icon(
            isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
            key: ValueKey(isDark),
            color: scheme.primary,
          ),
        ),
        title: const Text('Dark Mode'),
        subtitle: Text(isDark ? 'Using dark semantic tokens' : 'Using light semantic tokens'),
        value: isDark,
        onChanged: onChanged,
      ),
    );
  }
}
