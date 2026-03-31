import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:laundry_app/app/theme/app_theme.dart';
import 'package:laundry_app/features/showcase/presentation/widgets/laundry_pages.dart';
import 'package:laundry_app/shared/presentation/widgets/frosted_panel.dart';

class LaundryShowcaseScreen extends StatefulWidget {
  const LaundryShowcaseScreen({super.key});

  @override
  State<LaundryShowcaseScreen> createState() => _LaundryShowcaseScreenState();
}

class _LaundryShowcaseScreenState extends State<LaundryShowcaseScreen>
    with SingleTickerProviderStateMixin {
  static const _tabs = [
    _ShowcaseTab('Route', Icons.alt_route_rounded),
    _ShowcaseTab('Care', Icons.checkroom_rounded),
    _ShowcaseTab('Track', Icons.local_shipping_outlined),
  ];

  static const _summaries = [
    _ShowcaseSummaryData(
      eyebrow: 'Live route intelligence',
      title: 'Pickup route synchronized in real time',
      subtitle:
          'Drivers, stops, and garment count stay visible before your bag even leaves the door.',
      metric: '12 min',
      supportingMetric: '3 stops',
      accent: LaundryColors.warning,
      icon: Icons.route_rounded,
      tags: ['Driver assigned', 'Eco cycle', 'RFID ready'],
    ),
    _ShowcaseSummaryData(
      eyebrow: 'Premium care flow',
      title: 'A softer, editorial booking experience',
      subtitle:
          'Service selection, garment care, and concierge trust cues are designed to feel calm and premium.',
      metric: '24h',
      supportingMetric: 'Insured',
      accent: LaundryColors.accent,
      icon: Icons.auto_awesome_rounded,
      tags: ['Express available', 'Stain AI', 'White-glove'],
    ),
    _ShowcaseSummaryData(
      eyebrow: 'Delivery transparency',
      title: 'Tracking that feels operationally true',
      subtitle:
          'Timeline events, ETA updates, and quality milestones read like a live service surface instead of a receipt.',
      metric: '83%',
      supportingMetric: 'On route',
      accent: LaundryColors.success,
      icon: Icons.local_shipping_outlined,
      tags: ['QC cleared', 'Courier visible', 'ETA refreshed'],
    ),
  ];

  late final PageController _pageController;
  late final AnimationController _floatController;
  int _currentIndex = 1;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  void _animateToPage(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: AnimatedBuilder(
        animation: _floatController,
        builder: (context, _) {
          final floatOffset =
              math.sin(_floatController.value * math.pi * 2) * 10;
          final pages = [
            RouteSnapshotPage(floatOffset: floatOffset),
            CareHeroPage(floatOffset: floatOffset),
            DeliveryStatusPage(floatOffset: floatOffset),
          ];
          final currentSummary = _summaries[_currentIndex];

          return Stack(
            children: [
              const _BackdropDecor(),
              SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth >= 1120;
                    final isShort = !isWide && constraints.maxHeight < 780;

                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isWide ? 30 : 18,
                        vertical: isWide ? 22 : (isShort ? 12 : 14),
                      ),
                      child: Column(
                        children: [
                          _ShowcaseHeader(isWide: isWide),
                          SizedBox(height: isWide ? 22 : (isShort ? 12 : 16)),
                          if (isWide)
                            Expanded(
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 360,
                                    child: _DesktopNarrative(
                                      currentSummary: currentSummary,
                                      currentIndex: _currentIndex,
                                      tabs: _tabs,
                                      onSelect: _animateToPage,
                                    ),
                                  ),
                                  const SizedBox(width: 22),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        FrostedPanel(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 20,
                                            vertical: 18,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            30,
                                          ),
                                          backgroundColor: Colors.white
                                              .withValues(alpha: 0.28),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'Innovating the way you care for clothes',
                                                      style: textTheme
                                                          .headlineLarge
                                                          ?.copyWith(
                                                            fontSize: 34,
                                                          ),
                                                    ),
                                                    const SizedBox(height: 6),
                                                    Text(
                                                      'Three connected moments: route, care, and delivery confidence.',
                                                      style: textTheme.bodyLarge
                                                          ?.copyWith(
                                                            color: LaundryColors
                                                                .slate
                                                                .withValues(
                                                                  alpha: 0.78,
                                                                ),
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(width: 18),
                                              const _QuickMetricsStrip(),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 22),
                                        Expanded(
                                          child: Row(
                                            children: [
                                              for (
                                                var index = 0;
                                                index < pages.length;
                                                index++
                                              )
                                                Expanded(
                                                  child: _DesktopPhoneStage(
                                                    elevate: index == 1,
                                                    child: pages[index],
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            Expanded(
                              child: Column(
                                children: [
                                  AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 320),
                                    switchInCurve: Curves.easeOutCubic,
                                    switchOutCurve: Curves.easeInCubic,
                                    child: _ShowcaseSummaryRail(
                                      key: ValueKey(currentSummary.title),
                                      summary: currentSummary,
                                    ),
                                  ),
                                  SizedBox(height: isShort ? 10 : 14),
                                  _PageDots(
                                    count: pages.length,
                                    currentIndex: _currentIndex,
                                  ),
                                  SizedBox(height: isShort ? 8 : 12),
                                  Expanded(
                                    child: PageView.builder(
                                      controller: _pageController,
                                      physics: const BouncingScrollPhysics(),
                                      onPageChanged: (index) {
                                        setState(() => _currentIndex = index);
                                      },
                                      itemCount: pages.length,
                                      itemBuilder: (context, index) {
                                        return AnimatedScale(
                                          duration: const Duration(
                                            milliseconds: 240,
                                          ),
                                          scale: index == _currentIndex
                                              ? 1
                                              : 0.975,
                                          child: AnimatedPadding(
                                            duration: const Duration(
                                              milliseconds: 260,
                                            ),
                                            curve: Curves.easeOut,
                                            padding: EdgeInsets.only(
                                              top: index == _currentIndex
                                                  ? 0
                                                  : (isShort ? 8 : 10),
                                              bottom: index == _currentIndex
                                                  ? (isShort ? 6 : 10)
                                                  : (isShort ? 12 : 18),
                                            ),
                                            child: pages[index],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  _BottomDock(
                                    tabs: _tabs,
                                    currentIndex: _currentIndex,
                                    onSelect: _animateToPage,
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ShowcaseHeader extends StatelessWidget {
  const _ShowcaseHeader({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = !isWide && constraints.maxWidth < 420;

        return Row(
          children: [
            Flexible(
              child: FrostedPanel(
                padding: EdgeInsets.symmetric(
                  horizontal: compact ? 12 : 14,
                  vertical: compact ? 10 : 12,
                ),
                borderRadius: BorderRadius.circular(24),
                backgroundColor: Colors.white.withValues(alpha: 0.36),
                child: Row(
                  children: [
                    Container(
                      width: compact ? 34 : 36,
                      height: compact ? 34 : 36,
                      decoration: const BoxDecoration(
                        color: LaundryColors.ink,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.checkroom_rounded,
                        size: compact ? 17 : 18,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: compact ? 10 : 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Clean You',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.labelLarge,
                          ),
                          Text(
                            isWide
                                ? 'Spring pickup collection'
                                : (compact
                                      ? 'Garment care'
                                      : 'Premium garment care'),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.labelMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            if (isWide) ...[
              FrostedPanel(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                borderRadius: BorderRadius.circular(22),
                backgroundColor: Colors.white.withValues(alpha: 0.28),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.location_on_outlined, size: 16),
                    const SizedBox(width: 8),
                    Text('Brooklyn service grid', style: textTheme.labelMedium),
                  ],
                ),
              ),
              const Spacer(),
            ] else
              const Spacer(),
            FrostedPanel(
              padding: EdgeInsets.symmetric(
                horizontal: compact ? 8 : 10,
                vertical: compact ? 8 : 10,
              ),
              borderRadius: BorderRadius.circular(22),
              backgroundColor: Colors.white.withValues(alpha: 0.32),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const _HeaderIcon(icon: Icons.notifications_none_rounded),
                  SizedBox(width: compact ? 6 : 8),
                  const _HeaderAvatar(initials: 'JD'),
                  if (!compact) ...[
                    const SizedBox(width: 8),
                    const _HeaderAvatar(initials: 'AR'),
                  ],
                  if (isWide) ...[
                    const SizedBox(width: 10),
                    Text('Crew online', style: textTheme.labelMedium),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DesktopNarrative extends StatelessWidget {
  const _DesktopNarrative({
    required this.currentSummary,
    required this.currentIndex,
    required this.tabs,
    required this.onSelect,
  });

  final _ShowcaseSummaryData currentSummary;
  final int currentIndex;
  final List<_ShowcaseTab> tabs;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Laundry app UI refined around trust, motion, and garment visibility.',
          style: textTheme.displayLarge?.copyWith(fontSize: 44),
        ),
        const SizedBox(height: 12),
        Text(
          'The shell now behaves more like a premium product surface: live context above, focused interaction in the middle, and deliberate navigation below.',
          style: textTheme.bodyLarge?.copyWith(
            color: LaundryColors.slate.withValues(alpha: 0.76),
          ),
        ),
        const SizedBox(height: 20),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 320),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: _ShowcaseSummaryRail(
            key: ValueKey(currentSummary.title),
            summary: currentSummary,
          ),
        ),
        const SizedBox(height: 18),
        const _QuickMetricsStrip(),
        const SizedBox(height: 18),
        FrostedPanel(
          padding: const EdgeInsets.all(8),
          borderRadius: BorderRadius.circular(30),
          backgroundColor: Colors.white.withValues(alpha: 0.24),
          child: Column(
            children: [
              for (var index = 0; index < tabs.length; index++)
                Padding(
                  padding: EdgeInsets.only(
                    bottom: index == tabs.length - 1 ? 0 : 8,
                  ),
                  child: _DesktopSelectorTile(
                    tab: tabs[index],
                    active: index == currentIndex,
                    onTap: () => onSelect(index),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ShowcaseSummaryRail extends StatelessWidget {
  const _ShowcaseSummaryRail({super.key, required this.summary});

  final _ShowcaseSummaryData summary;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 500;

        return FrostedPanel(
          padding: EdgeInsets.all(compact ? 14 : 18),
          borderRadius: BorderRadius.circular(compact ? 26 : 30),
          backgroundColor: Colors.white.withValues(alpha: 0.3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: compact ? 36 : 40,
                    height: compact ? 36 : 40,
                    decoration: BoxDecoration(
                      color: summary.accent.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      summary.icon,
                      color: summary.accent,
                      size: compact ? 16 : 18,
                    ),
                  ),
                  SizedBox(width: compact ? 8 : 10),
                  Expanded(
                    child: Text(
                      summary.eyebrow,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelLarge?.copyWith(
                        color: LaundryColors.ink.withValues(alpha: 0.8),
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: compact ? 8 : 10,
                      vertical: compact ? 6 : 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.42),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      summary.metric,
                      style: textTheme.labelLarge?.copyWith(
                        color: summary.accent,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: compact ? 10 : 14),
              Text(
                summary.title,
                maxLines: compact ? 2 : 3,
                overflow: TextOverflow.ellipsis,
                style: compact
                    ? textTheme.titleLarge?.copyWith(fontSize: 24, height: 1.05)
                    : textTheme.headlineMedium,
              ),
              SizedBox(height: compact ? 6 : 8),
              Text(
                summary.subtitle,
                maxLines: compact ? 2 : 3,
                overflow: TextOverflow.ellipsis,
                style: (compact ? textTheme.bodyMedium : textTheme.bodyLarge)
                    ?.copyWith(
                      color: LaundryColors.slate.withValues(alpha: 0.78),
                    ),
              ),
              SizedBox(height: compact ? 12 : 14),
              if (compact)
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _MetricChip(
                        label: 'Status',
                        value: summary.supportingMetric,
                        accent: summary.accent,
                      ),
                      const SizedBox(width: 8),
                      for (final tag in summary.tags) ...[
                        _KeywordChip(text: tag, accent: summary.accent),
                        const SizedBox(width: 8),
                      ],
                    ],
                  ),
                )
              else
                Row(
                  children: [
                    _MetricChip(
                      label: 'Status',
                      value: summary.supportingMetric,
                      accent: summary.accent,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final tag in summary.tags)
                            _KeywordChip(text: tag, accent: summary.accent),
                        ],
                      ),
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}

class _QuickMetricsStrip extends StatelessWidget {
  const _QuickMetricsStrip();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: _MiniMetricCard(
            title: 'On-time',
            value: '98.2%',
            accent: LaundryColors.success,
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _MiniMetricCard(
            title: 'Express',
            value: '24h',
            accent: LaundryColors.warning,
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _MiniMetricCard(
            title: 'RFID',
            value: 'Live',
            accent: LaundryColors.accent,
          ),
        ),
      ],
    );
  }
}

class _BottomDock extends StatelessWidget {
  const _BottomDock({
    required this.tabs,
    required this.currentIndex,
    required this.onSelect,
  });

  final List<_ShowcaseTab> tabs;
  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 420;

        return FrostedPanel(
          padding: EdgeInsets.all(compact ? 4 : 6),
          borderRadius: BorderRadius.circular(34),
          backgroundColor: Colors.white.withValues(alpha: 0.4),
          child: Row(
            children: [
              for (var index = 0; index < tabs.length; index++)
                Expanded(
                  child: GestureDetector(
                    onTap: () => onSelect(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutCubic,
                      padding: EdgeInsets.symmetric(
                        horizontal: compact ? 8 : 10,
                        vertical: compact ? 12 : 14,
                      ),
                      decoration: BoxDecoration(
                        color: index == currentIndex
                            ? LaundryColors.ink
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            tabs[index].icon,
                            size: compact ? 17 : 18,
                            color: index == currentIndex
                                ? Colors.white
                                : LaundryColors.slate,
                          ),
                          SizedBox(width: compact ? 6 : 8),
                          Text(
                            tabs[index].label,
                            style: textTheme.labelLarge?.copyWith(
                              color: index == currentIndex
                                  ? Colors.white
                                  : LaundryColors.slate,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({required this.count, required this.currentIndex});

  final int count;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var index = 0; index < count; index++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: index == currentIndex ? 26 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: index == currentIndex
                  ? LaundryColors.ink
                  : Colors.white.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(999),
            ),
          ),
      ],
    );
  }
}

class _HeaderAvatar extends StatelessWidget {
  const _HeaderAvatar({required this.initials});

  final String initials;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.72),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 1.2),
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: Theme.of(
          context,
        ).textTheme.labelMedium?.copyWith(color: LaundryColors.ink),
      ),
    );
  }
}

class _HeaderIcon extends StatelessWidget {
  const _HeaderIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: 17),
    );
  }
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({
    required this.label,
    required this.value,
    required this.accent,
  });

  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: textTheme.labelMedium),
          const SizedBox(height: 2),
          Text(value, style: textTheme.labelLarge?.copyWith(color: accent)),
        ],
      ),
    );
  }
}

class _KeywordChip extends StatelessWidget {
  const _KeywordChip({required this.text, required this.accent});

  final String text;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.34),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: 0.12)),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: LaundryColors.ink.withValues(alpha: 0.74),
        ),
      ),
    );
  }
}

class _MiniMetricCard extends StatelessWidget {
  const _MiniMetricCard({
    required this.title,
    required this.value,
    required this.accent,
  });

  final String title;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return FrostedPanel(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      borderRadius: BorderRadius.circular(22),
      backgroundColor: Colors.white.withValues(alpha: 0.26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: textTheme.labelMedium),
          const SizedBox(height: 4),
          Text(
            value,
            style: textTheme.titleMedium?.copyWith(color: accent, fontSize: 18),
          ),
        ],
      ),
    );
  }
}

class _DesktopSelectorTile extends StatelessWidget {
  const _DesktopSelectorTile({
    required this.tab,
    required this.active,
    required this.onTap,
  });

  final _ShowcaseTab tab;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: active
              ? LaundryColors.ink
              : Colors.white.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Icon(
              tab.icon,
              size: 18,
              color: active ? Colors.white : LaundryColors.ink,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                tab.label,
                style: textTheme.labelLarge?.copyWith(
                  color: active ? Colors.white : LaundryColors.ink,
                ),
              ),
            ),
            Icon(
              Icons.arrow_outward_rounded,
              size: 16,
              color: active ? Colors.white : LaundryColors.slate,
            ),
          ],
        ),
      ),
    );
  }
}

class _BackdropDecor extends StatelessWidget {
  const _BackdropDecor();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFD4DDE4), Color(0xFFE9EEF2), Color(0xFFD3DEE5)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: -40,
            top: -80,
            child: _BlurOrb(
              size: 320,
              color: LaundryColors.accentSoft.withValues(alpha: 0.9),
            ),
          ),
          Positioned(
            right: -100,
            top: 90,
            child: _BlurOrb(
              size: 260,
              color: Colors.white.withValues(alpha: 0.55),
            ),
          ),
          Positioned(
            left: 60,
            bottom: -120,
            child: _BlurOrb(
              size: 300,
              color: LaundryColors.warning.withValues(alpha: 0.11),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white.withValues(alpha: 0.1),
                      Colors.transparent,
                      LaundryColors.ink.withValues(alpha: 0.06),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BlurOrb extends StatelessWidget {
  const _BlurOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
      ),
    );
  }
}

class _DesktopPhoneStage extends StatelessWidget {
  const _DesktopPhoneStage({required this.child, required this.elevate});

  final Widget child;
  final bool elevate;

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, elevate ? -10 : 22),
      child: Transform.scale(
        scale: elevate ? 1.06 : 0.95,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 320),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(42),
              color: Colors.white.withValues(alpha: 0.2),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.42),
                width: 1.3,
              ),
              boxShadow: const [
                BoxShadow(
                  color: LaundryColors.shadow,
                  blurRadius: 34,
                  offset: Offset(0, 28),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(34),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white.withValues(alpha: 0.22),
                      Colors.white.withValues(alpha: 0.08),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 10,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          width: 96,
                          height: 10,
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.28),
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(18, 24, 18, 18),
                      child: child,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ShowcaseTab {
  const _ShowcaseTab(this.label, this.icon);

  final String label;
  final IconData icon;
}

class _ShowcaseSummaryData {
  const _ShowcaseSummaryData({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.metric,
    required this.supportingMetric,
    required this.accent,
    required this.icon,
    required this.tags,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final String metric;
  final String supportingMetric;
  final Color accent;
  final IconData icon;
  final List<String> tags;
}
