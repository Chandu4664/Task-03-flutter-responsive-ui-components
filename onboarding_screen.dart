import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../widgets/custom_button.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onComplete;

  const OnboardingScreen({super.key, required this.onComplete});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _page = 0;

  static const _slides = [
    (
      icon: Icons.devices_rounded,
      title: 'Adaptive on Every Screen',
      body: 'Layouts scale fluidly across narrow phones, foldables, and tablets using MediaQuery and LayoutBuilder.',
    ),
    (
      icon: Icons.brightness_6_rounded,
      title: 'Light & Dark Tokens',
      body: 'Global color, spacing, and typography tokens keep every custom component balanced in any theme.',
    ),
    (
      icon: Icons.bolt_rounded,
      title: 'Tactile Micro-Interactions',
      body: 'Smooth page transitions, Hero badges, and press-scale buttons make navigation feel effortless.',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hPad = Responsive.horizontalPadding(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: hPad, vertical: AppTokens.lg),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: widget.onComplete,
                  child: const Text('Skip'),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  onPageChanged: (i) => setState(() => _page = i),
                  itemCount: _slides.length,
                  itemBuilder: (context, index) {
                    final slide = _slides[index];
                    return Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 460),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 112,
                              height: 112,
                              decoration: BoxDecoration(
                                color: scheme.primary.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(AppTokens.radiusLg),
                              ),
                              child: Icon(slide.icon, size: 54, color: scheme.primary),
                            ),
                            const SizedBox(height: AppTokens.xl),
                            Text(
                              slide.title,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                    fontSize: Responsive.scaleFont(context, 28),
                                  ),
                            ),
                            const SizedBox(height: AppTokens.md),
                            Text(
                              slide.body,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Theme.of(context).hintColor,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_slides.length, (i) {
                  final active = i == _page;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: active ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: active ? scheme.primary : scheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(AppTokens.radiusPill),
                    ),
                  );
                }),
              ),
              const SizedBox(height: AppTokens.lg),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: CustomButton(
                  label: _page == _slides.length - 1 ? 'Get Started' : 'Next',
                  icon: Icons.arrow_forward_rounded,
                  onPressed: () {
                    if (_page < _slides.length - 1) {
                      _controller.nextPage(
                        duration: const Duration(milliseconds: 280),
                        curve: Curves.easeOutCubic,
                      );
                    } else {
                      widget.onComplete();
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
