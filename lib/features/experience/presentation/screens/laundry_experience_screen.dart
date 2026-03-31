import 'package:flutter/material.dart';
import 'package:laundry_app/app/theme/app_theme.dart';
import 'package:laundry_app/features/experience/data/laundry_mock_data.dart';
import 'package:laundry_app/features/experience/domain/models/laundry_models.dart';
import 'package:laundry_app/features/experience/presentation/controllers/laundry_experience_controller.dart';
import 'package:laundry_app/shared/presentation/widgets/glow_panel.dart';

class LaundryExperienceScreen extends StatefulWidget {
  const LaundryExperienceScreen({super.key});

  @override
  State<LaundryExperienceScreen> createState() =>
      _LaundryExperienceScreenState();
}

class _LaundryExperienceScreenState extends State<LaundryExperienceScreen>
    with SingleTickerProviderStateMixin {
  late final LaundryExperienceController _controller;
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _controller = LaundryExperienceController();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_controller, _pulseController]),
      builder: (context, _) {
        final pulseValue = Curves.easeInOut.transform(_pulseController.value);
        final state = _controller.state;

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 480),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: state.hasOnboarded
              ? _LaundryShell(
                  key: const ValueKey('laundry-shell'),
                  state: state,
                  controller: _controller,
                  pulseValue: pulseValue,
                )
              : _LaundryOnboarding(
                  key: const ValueKey('laundry-onboarding'),
                  pulseValue: pulseValue,
                  onContinue: _controller.completeOnboarding,
                ),
        );
      },
    );
  }
}

class _LaundryOnboarding extends StatelessWidget {
  const _LaundryOnboarding({
    super.key,
    required this.pulseValue,
    required this.onContinue,
  });

  final double pulseValue;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: _AtmosphereBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 540),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 12, 22, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    _TinyBadge(
                      icon: Icons.auto_awesome_rounded,
                      label: 'AI care system live',
                    ),
                    const SizedBox(height: 18),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(34),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            const DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Color(0xFF10150E),
                                    Color(0xFF070907),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              left: -40,
                              top: 40,
                              child: _GlowOrb(
                                size: 180,
                                color: LaundryColors.accent.withValues(
                                  alpha: 0.16,
                                ),
                              ),
                            ),
                            Positioned(
                              right: -50,
                              bottom: 90,
                              child: _GlowOrb(
                                size: 160,
                                color: LaundryColors.accent.withValues(
                                  alpha: 0.1,
                                ),
                              ),
                            ),
                            Positioned.fill(
                              child: Padding(
                                padding: const EdgeInsets.all(26),
                                child: Column(
                                  children: [
                                    Align(
                                      alignment: Alignment.topLeft,
                                      child: Text(
                                        '9:41',
                                        style: textTheme.labelLarge,
                                      ),
                                    ),
                                    const Spacer(),
                                    _WasherHeroArt(
                                      pulseValue: pulseValue,
                                      compact: false,
                                    ),
                                    const Spacer(),
                                    Text(
                                      'Take Care of\nLaundry Remotely',
                                      style: textTheme.displayMedium,
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      'Set cycles, pause or resume washes, and keep track of everything in one place.',
                                      style: textTheme.bodyLarge?.copyWith(
                                        color: LaundryColors.slate,
                                      ),
                                    ),
                                    const SizedBox(height: 22),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: FilledButton(
                                            onPressed: onContinue,
                                            child: const Text(
                                              'Manage Your Laundry',
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        _RoundIconButton(
                                          icon: Icons.arrow_forward_rounded,
                                          filled: true,
                                          onTap: onContinue,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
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

class _LaundryShell extends StatelessWidget {
  const _LaundryShell({
    super.key,
    required this.state,
    required this.controller,
    required this.pulseValue,
  });

  final LaundryExperienceState state;
  final LaundryExperienceController controller;
  final double pulseValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: _AtmosphereBackground(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 360),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      child: KeyedSubtree(
                        key: ValueKey(state.currentTab),
                        child: _TabViewport(
                          tab: state.currentTab,
                          state: state,
                          controller: controller,
                          pulseValue: pulseValue,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 10, 18, 6),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: _BottomNavigationBar(
                      state: state,
                      onSelected: controller.selectTab,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabViewport extends StatelessWidget {
  const _TabViewport({
    required this.tab,
    required this.state,
    required this.controller,
    required this.pulseValue,
  });

  final LaundryTab tab;
  final LaundryExperienceState state;
  final LaundryExperienceController controller;
  final double pulseValue;

  @override
  Widget build(BuildContext context) {
    switch (tab) {
      case LaundryTab.home:
        return _HomeTab(
          state: state,
          controller: controller,
          pulseValue: pulseValue,
        );
      case LaundryTab.orders:
        return _OrdersTab(state: state, controller: controller);
      case LaundryTab.explore:
        return _ExploreTab(state: state, controller: controller);
      case LaundryTab.intelligence:
        return _IntelligenceTab(state: state, controller: controller);
    }
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab({
    required this.state,
    required this.controller,
    required this.pulseValue,
  });

  final LaundryExperienceState state;
  final LaundryExperienceController controller;
  final double pulseValue;

  @override
  Widget build(BuildContext context) {
    final selectedSchedule =
        LaundryMockData.scheduleSlots[state.selectedScheduleIndex];
    final selectedService =
        LaundryMockData.services[state.selectedServiceIndex];
    final textTheme = Theme.of(context).textTheme;
    final recentActionLabel = switch (state.contactAction) {
      ContactAction.chat => 'Chat with Steven is ready in Messages.',
      ContactAction.call => 'Calling Steven from the driver line.',
      ContactAction.none when state.savedRecentOrder =>
        'This active order has been saved to favorites.',
      _ => null,
    };

    return _ScreenScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ScreenHeader(
            eyebrow: LaundryMockData.locationLabel,
            title: 'Welcome',
            onNotificationsTap: () =>
                controller.togglePanel(UtilityPanel.notifications),
            onMenuTap: () => controller.togglePanel(UtilityPanel.shortcuts),
            notificationsSelected:
                state.activePanel == UtilityPanel.notifications,
            menuSelected: state.activePanel == UtilityPanel.shortcuts,
          ),
          if (state.activePanel != UtilityPanel.none) ...[
            const SizedBox(height: 14),
            _HeaderUtilityPanel(state: state, controller: controller),
          ],
          const SizedBox(height: 22),
          _SectionHeader(
            title: 'Services',
            trailing: TextButton(
              onPressed: controller.toggleServiceCatalog,
              child: Text(state.showServiceCatalog ? 'Collapse' : 'See all'),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 118,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: LaundryMockData.services.length,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final service = LaundryMockData.services[index];
                return _ServiceCard(
                  service: service,
                  selected: index == state.selectedServiceIndex,
                  onTap: () => controller.selectService(index),
                );
              },
            ),
          ),
          if (state.showServiceCatalog) ...[
            const SizedBox(height: 14),
            _ServiceCatalogPanel(
              services: LaundryMockData.services,
              selectedServiceIndex: state.selectedServiceIndex,
              onSelect: controller.selectService,
              onExplore: () => controller.selectTab(LaundryTab.explore),
            ),
          ],
          const SizedBox(height: 22),
          GlowPanel(
            borderRadius: BorderRadius.circular(30),
            glowColor: LaundryColors.accent,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                LaundryColors.surfaceRaised,
                LaundryColors.surfaceBright.withValues(alpha: 0.9),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('Recent Laundry', style: textTheme.labelLarge),
                    const Spacer(),
                    const _TinyBadge(
                      icon: Icons.radar_rounded,
                      label: 'RFID live',
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text('PureSpin\nLaundry Care', style: textTheme.headlineLarge),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${selectedService.title} cycle active. Pickup ${selectedSchedule.pickup}, delivery ${selectedSchedule.delivery}.',
                        style: textTheme.bodyMedium,
                      ),
                    ),
                    _RoundIconButton(
                      icon: state.savedRecentOrder
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      selected: state.savedRecentOrder,
                      onTap: controller.toggleSavedRecentOrder,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: LaundryColors.accent,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Expanded(
                            child: _ProgressMarker(
                              title: 'Washing',
                              time: '05:30',
                              alignEnd: false,
                            ),
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                Text(
                                  'In 36m',
                                  style: textTheme.labelLarge?.copyWith(
                                    color: LaundryColors.graphite,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const _AccentProgressBar(value: 0.72),
                              ],
                            ),
                          ),
                          const Expanded(
                            child: _ProgressMarker(
                              title: 'Delivery',
                              time: '06:30',
                              alignEnd: true,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFF1C7A5), Color(0xFFD8A174)],
                        ),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'S',
                        style: textTheme.titleLarge?.copyWith(
                          color: LaundryColors.graphite,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Steven Cornvalius',
                            style: textTheme.titleMedium,
                          ),
                          Text('Laundry man', style: textTheme.bodyMedium),
                        ],
                      ),
                    ),
                    _RoundIconButton(
                      icon: Icons.chat_bubble_outline_rounded,
                      selected: state.contactAction == ContactAction.chat,
                      onTap: () =>
                          controller.selectContactAction(ContactAction.chat),
                    ),
                    const SizedBox(width: 10),
                    _RoundIconButton(
                      icon: Icons.call_outlined,
                      selected: state.contactAction == ContactAction.call,
                      onTap: () =>
                          controller.selectContactAction(ContactAction.call),
                    ),
                  ],
                ),
                if (recentActionLabel != null) ...[
                  const SizedBox(height: 14),
                  _InlineStatusMessage(
                    icon: state.contactAction == ContactAction.call
                        ? Icons.call_outlined
                        : state.contactAction == ContactAction.chat
                        ? Icons.chat_bubble_outline_rounded
                        : Icons.bookmark_rounded,
                    message: recentActionLabel,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 18),
          GlowPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(
                  title: 'Pickup & delivery',
                  trailing: Text('Round trip', style: textTheme.labelMedium),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (
                      var index = 0;
                      index < LaundryMockData.scheduleSlots.length;
                      index++
                    )
                      _ScheduleChip(
                        slot: LaundryMockData.scheduleSlots[index],
                        selected: index == state.selectedScheduleIndex,
                        onTap: () => controller.selectSchedule(index),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.03),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: LaundryColors.accent.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          selectedService.icon,
                          color: LaundryColors.accent,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Service type selection',
                              style: textTheme.labelMedium,
                            ),
                            Text(
                              '${selectedService.title} • ${selectedService.subtitle}',
                              style: textTheme.titleMedium,
                            ),
                          ],
                        ),
                      ),
                      Text(
                        selectedService.duration,
                        style: textTheme.labelLarge?.copyWith(
                          color: LaundryColors.accent,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          GlowPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(
                  title: 'Service controls',
                  trailing: const _TinyBadge(
                    icon: Icons.bolt_rounded,
                    label: 'Clean',
                  ),
                ),
                const SizedBox(height: 10),
                _ToggleTile(
                  title: 'Express service option',
                  description: 'Priority queue with 24 hour completion.',
                  value: state.expressEnabled,
                  onChanged: controller.toggleExpress,
                ),
                _ToggleTile(
                  title: 'Eco-friendly detergent option',
                  description: 'Low-impact formula with water-smart presets.',
                  value: state.ecoEnabled,
                  onChanged: controller.toggleEco,
                ),
                _ToggleTile(
                  title: 'Lost item insurance',
                  description: 'Protected order coverage and fast support.',
                  value: state.insuranceEnabled,
                  onChanged: controller.toggleInsurance,
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.03),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Special care instructions',
                        style: textTheme.labelMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        LaundryMockData.specialCareInstructions,
                        style: textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              _MiniInsightCard(
                title: 'RFID garments',
                value: '12 live',
                icon: Icons.sell_outlined,
              ),
              _MiniInsightCard(
                title: 'Inventory synced',
                value: '246 items',
                icon: Icons.inventory_2_outlined,
              ),
              _MiniInsightCard(
                title: 'Water smart',
                value: '410L saved',
                icon: Icons.water_drop_outlined,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OrdersTab extends StatelessWidget {
  const _OrdersTab({required this.state, required this.controller});

  final LaundryExperienceState state;
  final LaundryExperienceController controller;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final selectedPhoto =
        LaundryMockData.qualityPhotos[state.selectedQualityPhotoIndex];

    return _ScreenScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ScreenHeader(
            eyebrow: 'Live order workspace',
            title: 'Track order',
            onNotificationsTap: () =>
                controller.togglePanel(UtilityPanel.notifications),
            onMenuTap: () => controller.togglePanel(UtilityPanel.shortcuts),
            notificationsSelected:
                state.activePanel == UtilityPanel.notifications,
            menuSelected: state.activePanel == UtilityPanel.shortcuts,
          ),
          if (state.activePanel != UtilityPanel.none) ...[
            const SizedBox(height: 14),
            _HeaderUtilityPanel(state: state, controller: controller),
          ],
          const SizedBox(height: 18),
          GlowPanel(
            glowColor: LaundryColors.warning,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LayoutBuilder(
                  builder: (context, constraints) {
                    final compact = constraints.maxWidth < 380;

                    if (compact) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _TinyBadge(
                            icon: Icons.local_shipping_outlined,
                            label: 'Out for delivery',
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              '#ORD-PI4-001',
                              style: textTheme.labelLarge,
                            ),
                          ),
                        ],
                      );
                    }

                    return Row(
                      children: [
                        const _TinyBadge(
                          icon: Icons.local_shipping_outlined,
                          label: 'Out for delivery',
                        ),
                        const Spacer(),
                        Text('#ORD-PI4-001', style: textTheme.labelLarge),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 14),
                Text('Real-time order tracking', style: textTheme.labelMedium),
                const SizedBox(height: 4),
                Text(
                  'Courier visible • ETA 12 min',
                  style: textTheme.titleLarge,
                ),
                const SizedBox(height: 14),
                const _AccentProgressBar(value: 0.83),
                const SizedBox(height: 18),
                for (final event in LaundryMockData.orderTimeline)
                  _TimelineRow(event: event),
              ],
            ),
          ),
          const SizedBox(height: 18),
          GlowPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(
                  title: 'Quality inspection photos',
                  trailing: Text('3 uploaded', style: textTheme.labelMedium),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 214,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: LaundryMockData.qualityPhotos.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final photo = LaundryMockData.qualityPhotos[index];
                      return _QualityPhotoCard(
                        photo: photo,
                        selected: index == state.selectedQualityPhotoIndex,
                        onTap: () => controller.selectQualityPhoto(index),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 14),
                _InlineStatusMessage(
                  icon: selectedPhoto.icon,
                  message: '${selectedPhoto.label}: ${selectedPhoto.caption}',
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          GlowPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(
                  title: 'RFID garment tracking',
                  trailing: Text('12 garments', style: textTheme.labelMedium),
                ),
                const SizedBox(height: 14),
                for (final item in LaundryMockData.garments)
                  _GarmentRow(item: item),
              ],
            ),
          ),
          const SizedBox(height: 18),
          GlowPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pickup & delivery scheduling',
                  style: textTheme.labelMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  '${LaundryMockData.scheduleSlots[state.selectedScheduleIndex].label} • Pickup ${LaundryMockData.scheduleSlots[state.selectedScheduleIndex].pickup} • Delivery ${LaundryMockData.scheduleSlots[state.selectedScheduleIndex].delivery}',
                  style: textTheme.titleMedium,
                ),
                const SizedBox(height: 14),
                Text('Special care instructions', style: textTheme.labelMedium),
                const SizedBox(height: 6),
                Text(
                  LaundryMockData.specialCareInstructions,
                  style: textTheme.bodyLarge,
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _StateBadge(
                      label: state.expressEnabled
                          ? 'Express on'
                          : 'Express off',
                    ),
                    _StateBadge(
                      label: state.ecoEnabled
                          ? 'Eco detergent'
                          : 'Classic wash',
                    ),
                    _StateBadge(
                      label: state.insuranceEnabled
                          ? 'Insurance active'
                          : 'Insurance off',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ExploreTab extends StatelessWidget {
  const _ExploreTab({required this.state, required this.controller});

  final LaundryExperienceState state;
  final LaundryExperienceController controller;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final query = state.searchQuery.trim().toLowerCase();

    bool matchesQuery(MarketplaceVenue venue) {
      if (query.isEmpty) return true;

      final searchable = [
        venue.name,
        venue.address,
        venue.description,
        venue.eta,
        ...venue.tags,
      ].join(' ').toLowerCase();

      return searchable.contains(query);
    }

    bool matchesFilters(MarketplaceVenue venue) {
      final filters = state.activeExploreFilters;
      if (filters.isEmpty) return true;

      final tags = venue.tags.map((tag) => tag.toLowerCase()).toSet();
      for (final filter in filters) {
        switch (filter) {
          case ExploreFilter.pickup:
          case ExploreFilter.delivery:
            continue;
          case ExploreFilter.express:
            if (!tags.contains('express')) return false;
          case ExploreFilter.eco:
            if (!tags.contains('eco')) return false;
        }
      }
      return true;
    }

    final filteredVenues = LaundryMockData.venues
        .where((venue) => matchesFilters(venue) && matchesQuery(venue))
        .toList(growable: false);

    return _ScreenScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ScreenHeader(
            eyebrow: 'Search Laundry',
            title: 'Find a care hub',
            leadingBack: true,
            onBackTap: () => controller.selectTab(LaundryTab.home),
            onNotificationsTap: () =>
                controller.togglePanel(UtilityPanel.notifications),
            onMenuTap: () => controller.togglePanel(UtilityPanel.shortcuts),
            notificationsSelected:
                state.activePanel == UtilityPanel.notifications,
            menuSelected: state.activePanel == UtilityPanel.shortcuts,
          ),
          if (state.activePanel != UtilityPanel.none) ...[
            const SizedBox(height: 14),
            _HeaderUtilityPanel(state: state, controller: controller),
          ],
          const SizedBox(height: 18),
          _SearchField(
            hint: 'Search anything...',
            value: state.searchQuery,
            onChanged: controller.updateSearchQuery,
            onClear: () => controller.updateSearchQuery(''),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final filter in ExploreFilter.values)
                _FilterBadge(
                  label: switch (filter) {
                    ExploreFilter.pickup => 'Pickup',
                    ExploreFilter.delivery => 'Delivery',
                    ExploreFilter.express => 'Express',
                    ExploreFilter.eco => 'Eco',
                  },
                  selected: state.activeExploreFilters.contains(filter),
                  onTap: () => controller.toggleExploreFilter(filter),
                ),
            ],
          ),
          const SizedBox(height: 18),
          if (filteredVenues.isEmpty)
            GlowPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'No hubs match these filters',
                    style: textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    query.isEmpty
                        ? 'Clear your search filters to see all available pickup and delivery partners.'
                        : 'Try a different search or reset the active filters to see more pickup and delivery partners.',
                    style: textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 14),
                  OutlinedButton(
                    onPressed: controller.clearExploreFilters,
                    child: const Text('Reset filters'),
                  ),
                ],
              ),
            )
          else ...[
            _InlineStatusMessage(
              icon: Icons.travel_explore_rounded,
              message:
                  '${filteredVenues.length} hubs available for the selected options.',
            ),
            const SizedBox(height: 14),
            for (final venue in filteredVenues) ...[
              _VenueCard(
                venue: venue,
                selected:
                    LaundryMockData.venues[state.selectedVenueIndex].name ==
                    venue.name,
                onTap: () => controller.selectVenue(
                  LaundryMockData.venues.indexOf(venue),
                ),
              ),
              const SizedBox(height: 14),
            ],
          ],
          GlowPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(
                  title: 'Subscription plans',
                  trailing: Text('Flexible', style: textTheme.labelMedium),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 316,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: LaundryMockData.plans.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 12),
                    itemBuilder: (context, index) => _PlanCard(
                      plan: LaundryMockData.plans[index],
                      selected: index == state.selectedPlanIndex,
                      onTap: () => controller.selectPlan(index),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          GlowPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(
                  title: 'Corporate account management',
                  trailing: Switch(
                    value: state.corporateMode,
                    onChanged: controller.toggleCorporate,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Bulk order discounts, team billing, and centralized approvals for office wardrobes.',
                  style: textTheme.bodyLarge,
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: const [
                    _StateBadge(label: 'Bulk order discounts'),
                    _StateBadge(label: 'Account approvals'),
                    _StateBadge(label: 'Monthly reporting'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          GlowPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(
                  title: 'Mobile POS integration',
                  trailing: Text(
                    'Connected',
                    style: textTheme.labelLarge?.copyWith(
                      color: LaundryColors.accent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Counter checkout, app payments, and subscription settlements stay in sync across customer and corporate accounts.',
                  style: textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IntelligenceTab extends StatelessWidget {
  const _IntelligenceTab({required this.state, required this.controller});

  final LaundryExperienceState state;
  final LaundryExperienceController controller;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return _ScreenScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ScreenHeader(
            eyebrow: 'Advanced operations',
            title: 'Laundry intelligence',
            onNotificationsTap: () =>
                controller.togglePanel(UtilityPanel.notifications),
            onMenuTap: () => controller.togglePanel(UtilityPanel.shortcuts),
            notificationsSelected:
                state.activePanel == UtilityPanel.notifications,
            menuSelected: state.activePanel == UtilityPanel.shortcuts,
          ),
          if (state.activePanel != UtilityPanel.none) ...[
            const SizedBox(height: 14),
            _HeaderUtilityPanel(state: state, controller: controller),
          ],
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final metric in LaundryMockData.insightMetrics)
                _MetricCard(metric: metric),
            ],
          ),
          const SizedBox(height: 18),
          GlowPanel(
            glowColor: LaundryColors.accent,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(
                  title: 'AI stain detection',
                  trailing: Text(
                    '2 garments flagged',
                    style: textTheme.labelLarge?.copyWith(
                      color: LaundryColors.accent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Priority items are identified before wash, routed into the automated sorting system, and passed into QC analytics after treatment.',
                  style: textTheme.bodyLarge,
                ),
                const SizedBox(height: 16),
                const _QualityChart(),
              ],
            ),
          ),
          const SizedBox(height: 18),
          GlowPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(
                  title: 'Sustainable operations dashboard',
                  trailing: Text(
                    'Live',
                    style: textTheme.labelLarge?.copyWith(
                      color: LaundryColors.accent,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const _SustainabilityBar(
                  label: 'Water usage optimization',
                  value: 0.74,
                  trailing: '410L saved',
                ),
                const SizedBox(height: 12),
                const _SustainabilityBar(
                  label: 'Detergent efficiency',
                  value: 0.68,
                  trailing: '18% lower',
                ),
                const SizedBox(height: 12),
                const _SustainabilityBar(
                  label: 'Energy recovery',
                  value: 0.59,
                  trailing: 'Grid balanced',
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          for (final cluster in LaundryMockData.featureClusters) ...[
            GlowPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(cluster.title, style: textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(cluster.caption, style: textTheme.bodyMedium),
                  const SizedBox(height: 16),
                  for (final item in cluster.items)
                    _FeatureSignalRow(item: item),
                ],
              ),
            ),
            const SizedBox(height: 14),
          ],
        ],
      ),
    );
  }
}

class _ScreenScroll extends StatelessWidget {
  const _ScreenScroll({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
      child: child,
    );
  }
}

class _ScreenHeader extends StatelessWidget {
  const _ScreenHeader({
    required this.eyebrow,
    required this.title,
    this.leadingBack = false,
    this.onBackTap,
    this.onNotificationsTap,
    this.onMenuTap,
    this.notificationsSelected = false,
    this.menuSelected = false,
  });

  final String eyebrow;
  final String title;
  final bool leadingBack;
  final VoidCallback? onBackTap;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onMenuTap;
  final bool notificationsSelected;
  final bool menuSelected;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (leadingBack) ...[
          _RoundIconButton(icon: Icons.chevron_left_rounded, onTap: onBackTap),
          const SizedBox(width: 12),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 14,
                    color: LaundryColors.slate,
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      eyebrow,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelMedium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(title, style: textTheme.displayMedium),
            ],
          ),
        ),
        const SizedBox(width: 12),
        _RoundIconButton(
          icon: Icons.notifications_none_rounded,
          onTap: onNotificationsTap,
          selected: notificationsSelected,
        ),
        const SizedBox(width: 10),
        _RoundIconButton(
          icon: Icons.grid_view_rounded,
          onTap: onMenuTap,
          selected: menuSelected,
        ),
      ],
    );
  }
}

class _SearchField extends StatefulWidget {
  const _SearchField({
    required this.hint,
    this.value = '',
    this.onChanged,
    this.onClear,
  });

  final String hint;
  final String value;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;

  @override
  State<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<_SearchField> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
    _focusNode = FocusNode();
    _controller.addListener(_handleTextChanged);
  }

  @override
  void didUpdateWidget(covariant _SearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_focusNode.hasFocus) return;
    if (widget.value == _controller.text) return;

    _controller
      ..text = widget.value
      ..selection = TextSelection.collapsed(offset: widget.value.length);
  }

  @override
  void dispose() {
    _controller.removeListener(_handleTextChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _handleTextChanged() {
    if (!mounted) return;
    setState(() {});
  }

  void _clear() {
    _controller.clear();
    widget.onChanged?.call('');
    widget.onClear?.call();
    _focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final hasText = _controller.text.trim().isNotEmpty;
    final textTheme = Theme.of(context).textTheme;

    return GlowPanel(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      borderRadius: BorderRadius.circular(24),
      backgroundColor: Colors.white.withValues(alpha: 0.04),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, color: LaundryColors.slate),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              onChanged: widget.onChanged,
              cursorColor: LaundryColors.accent,
              style: textTheme.bodyMedium?.copyWith(color: LaundryColors.pearl),
              decoration: InputDecoration(
                isCollapsed: true,
                isDense: true,
                hintText: widget.hint,
                hintStyle: textTheme.bodyMedium,
                filled: false,
                fillColor: Colors.transparent,
                contentPadding: EdgeInsets.zero,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
              ),
            ),
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            child: hasText && widget.onClear != null
                ? GestureDetector(
                    key: const ValueKey('search-clear'),
                    onTap: _clear,
                    child: const Icon(
                      Icons.close_rounded,
                      color: LaundryColors.slate,
                    ),
                  )
                : const Icon(
                    Icons.tune_rounded,
                    key: ValueKey('search-filter'),
                    color: LaundryColors.slate,
                  ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        // ignore: use_null_aware_elements
        if (trailing case final trailing?) trailing,
      ],
    );
  }
}

class _HeaderUtilityPanel extends StatelessWidget {
  const _HeaderUtilityPanel({required this.state, required this.controller});

  final LaundryExperienceState state;
  final LaundryExperienceController controller;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    if (state.activePanel == UtilityPanel.none) {
      return const SizedBox.shrink();
    }

    if (state.activePanel == UtilityPanel.notifications) {
      return GlowPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionHeader(
              title: 'Live notifications',
              trailing: TextButton(
                onPressed: () => controller.selectTab(LaundryTab.orders),
                child: const Text('Open orders'),
              ),
            ),
            const SizedBox(height: 14),
            const _UtilityNotice(
              icon: Icons.local_shipping_outlined,
              title: 'Courier update',
              detail: 'Steven is 12 minutes away with RFID-verified drop-off.',
              badge: 'Now',
            ),
            const SizedBox(height: 10),
            const _UtilityNotice(
              icon: Icons.auto_awesome_rounded,
              title: 'AI stain review',
              detail: 'Two collars were routed into manual rescue treatment.',
              badge: 'QC',
            ),
            const SizedBox(height: 10),
            const _UtilityNotice(
              icon: Icons.water_drop_outlined,
              title: 'Eco cycle optimized',
              detail: 'Water-smart program saved 18 liters on this order.',
              badge: 'Eco',
            ),
            const SizedBox(height: 14),
            Text(
              'Everything above is synced across customer, operations, and delivery views.',
              style: textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    return GlowPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(
            title: 'Quick actions',
            trailing: TextButton(
              onPressed: () => controller.selectTab(LaundryTab.home),
              child: const Text('Go home'),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _QuickActionChip(
                icon: Icons.home_rounded,
                label: 'Home',
                selected: state.currentTab == LaundryTab.home,
                onTap: () => controller.selectTab(LaundryTab.home),
              ),
              _QuickActionChip(
                icon: Icons.receipt_long_outlined,
                label: 'Orders',
                selected: state.currentTab == LaundryTab.orders,
                onTap: () => controller.selectTab(LaundryTab.orders),
              ),
              _QuickActionChip(
                icon: Icons.search_rounded,
                label: 'Search',
                selected: state.currentTab == LaundryTab.explore,
                onTap: () => controller.selectTab(LaundryTab.explore),
              ),
              _QuickActionChip(
                icon: Icons.auto_graph_rounded,
                label: 'Intel',
                selected: state.currentTab == LaundryTab.intelligence,
                onTap: () => controller.selectTab(LaundryTab.intelligence),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _UtilityNotice extends StatelessWidget {
  const _UtilityNotice({
    required this.icon,
    required this.title,
    required this.detail,
    required this.badge,
  });

  final IconData icon;
  final String title;
  final String detail;
  final String badge;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: LaundryColors.accent.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: Icon(icon, color: LaundryColors.accent, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(detail, style: textTheme.bodyMedium),
              ],
            ),
          ),
          const SizedBox(width: 10),
          _StateBadge(label: badge),
        ],
      ),
    );
  }
}

class _QuickActionChip extends StatelessWidget {
  const _QuickActionChip({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: selected
              ? LaundryColors.accent.withValues(alpha: 0.16)
              : Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? LaundryColors.accent.withValues(alpha: 0.36)
                : Colors.white.withValues(alpha: 0.06),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: selected ? LaundryColors.accent : LaundryColors.slate,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: textTheme.labelLarge?.copyWith(
                color: selected ? LaundryColors.pearl : LaundryColors.slate,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceCatalogPanel extends StatelessWidget {
  const _ServiceCatalogPanel({
    required this.services,
    required this.selectedServiceIndex,
    required this.onSelect,
    required this.onExplore,
  });

  final List<LaundryService> services;
  final int selectedServiceIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GlowPanel(
      padding: const EdgeInsets.all(16),
      borderRadius: BorderRadius.circular(26),
      backgroundColor: Colors.white.withValues(alpha: 0.035),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Service catalog', style: textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(
            'Choose a cycle profile or jump into nearby laundry hubs.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 14),
          for (var index = 0; index < services.length; index++) ...[
            _ServiceCatalogRow(
              service: services[index],
              selected: index == selectedServiceIndex,
              onTap: () => onSelect(index),
            ),
            if (index != services.length - 1) const SizedBox(height: 10),
          ],
          const SizedBox(height: 14),
          OutlinedButton(
            onPressed: onExplore,
            child: const Text('Search nearby hubs'),
          ),
        ],
      ),
    );
  }
}

class _ServiceCatalogRow extends StatelessWidget {
  const _ServiceCatalogRow({
    required this.service,
    required this.selected,
    required this.onTap,
  });

  final LaundryService service;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected
              ? LaundryColors.accent.withValues(alpha: 0.12)
              : Colors.white.withValues(alpha: 0.02),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected
                ? LaundryColors.accent.withValues(alpha: 0.34)
                : Colors.white.withValues(alpha: 0.06),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: selected
                    ? LaundryColors.accent
                    : Colors.white.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: Icon(
                service.icon,
                color: selected ? LaundryColors.graphite : LaundryColors.ink,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(service.title, style: textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(service.subtitle, style: textTheme.bodyMedium),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(
              service.duration,
              style: textTheme.labelLarge?.copyWith(
                color: selected ? LaundryColors.accent : LaundryColors.slate,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InlineStatusMessage extends StatelessWidget {
  const _InlineStatusMessage({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: LaundryColors.accent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: LaundryColors.accent.withValues(alpha: 0.18)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: LaundryColors.accent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: LaundryColors.pearl),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterBadge extends StatelessWidget {
  const _FilterBadge({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected
              ? LaundryColors.accent.withValues(alpha: 0.14)
              : Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? LaundryColors.accent.withValues(alpha: 0.36)
                : Colors.white.withValues(alpha: 0.06),
          ),
        ),
        child: Text(
          label,
          style: textTheme.labelMedium?.copyWith(
            color: selected ? LaundryColors.pearl : LaundryColors.slate,
          ),
        ),
      ),
    );
  }
}

class _BottomNavigationBar extends StatelessWidget {
  const _BottomNavigationBar({required this.state, required this.onSelected});

  final LaundryExperienceState state;
  final ValueChanged<LaundryTab> onSelected;

  @override
  Widget build(BuildContext context) {
    const tabs = [
      (LaundryTab.home, 'Home', Icons.home_rounded),
      (LaundryTab.orders, 'Orders', Icons.receipt_long_outlined),
      (LaundryTab.explore, 'Search', Icons.search_rounded),
      (LaundryTab.intelligence, 'Intel', Icons.auto_graph_rounded),
    ];

    return GlowPanel(
      padding: const EdgeInsets.all(6),
      borderRadius: BorderRadius.circular(28),
      backgroundColor: LaundryColors.surface,
      child: Row(
        children: [
          for (final tab in tabs)
            Expanded(
              child: _BottomTabButton(
                label: tab.$2,
                icon: tab.$3,
                selected: state.currentTab == tab.$1,
                onTap: () => onSelected(tab.$1),
              ),
            ),
        ],
      ),
    );
  }
}

class _BottomTabButton extends StatelessWidget {
  const _BottomTabButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          color: selected ? LaundryColors.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: selected ? LaundryColors.graphite : LaundryColors.slate,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: textTheme.labelLarge?.copyWith(
                  color: selected
                      ? LaundryColors.graphite
                      : LaundryColors.slate,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({
    required this.icon,
    this.onTap,
    this.filled = false,
    this.selected = false,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final bool filled;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final isHighlighted = filled || selected;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: isHighlighted
              ? LaundryColors.accent
              : Colors.white.withValues(alpha: 0.06),
          shape: BoxShape.circle,
          border: Border.all(
            color: isHighlighted
                ? LaundryColors.accent.withValues(alpha: 0.4)
                : Colors.white.withValues(alpha: 0.08),
          ),
          boxShadow: [
            if (selected)
              BoxShadow(
                color: LaundryColors.accent.withValues(alpha: 0.18),
                blurRadius: 22,
                spreadRadius: -4,
                offset: const Offset(0, 10),
              ),
          ],
        ),
        alignment: Alignment.center,
        child: Icon(
          icon,
          size: 20,
          color: isHighlighted ? LaundryColors.graphite : LaundryColors.ink,
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({
    required this.service,
    required this.selected,
    required this.onTap,
  });

  final LaundryService service;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: 136,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected
              ? LaundryColors.accent.withValues(alpha: 0.14)
              : Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected
                ? LaundryColors.accent.withValues(alpha: 0.4)
                : Colors.white.withValues(alpha: 0.06),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: selected
                    ? LaundryColors.accent
                    : Colors.white.withValues(alpha: 0.06),
                shape: BoxShape.circle,
              ),
              child: Icon(
                service.icon,
                color: selected ? LaundryColors.graphite : LaundryColors.ink,
              ),
            ),
            Text(
              service.duration,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelMedium?.copyWith(
                color: selected ? LaundryColors.pearl : LaundryColors.slate,
              ),
            ),
            Text(
              service.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _TinyBadge extends StatelessWidget {
  const _TinyBadge({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: LaundryColors.accent),
          const SizedBox(width: 8),
          Text(label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}

class _ScheduleChip extends StatelessWidget {
  const _ScheduleChip({
    required this.slot,
    required this.selected,
    required this.onTap,
  });

  final ScheduleSlot slot;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: selected
              ? LaundryColors.accent.withValues(alpha: 0.12)
              : Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected
                ? LaundryColors.accent.withValues(alpha: 0.3)
                : Colors.white.withValues(alpha: 0.05),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(slot.label, style: textTheme.labelLarge),
            const SizedBox(height: 6),
            Text(
              '${slot.pickup} → ${slot.delivery}',
              style: textTheme.bodyMedium?.copyWith(
                color: selected ? LaundryColors.pearl : LaundryColors.slate,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToggleTile extends StatelessWidget {
  const _ToggleTile({
    required this.title,
    required this.description,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String description;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(description, style: textTheme.bodyMedium),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Switch(value: value, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}

class _MiniInsightCard extends StatelessWidget {
  const _MiniInsightCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: GlowPanel(
        padding: const EdgeInsets.all(14),
        borderRadius: BorderRadius.circular(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: LaundryColors.accent, size: 18),
            const SizedBox(height: 12),
            Text(title, style: Theme.of(context).textTheme.labelMedium),
            const SizedBox(height: 4),
            Text(value, style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}

class _ProgressMarker extends StatelessWidget {
  const _ProgressMarker({
    required this.title,
    required this.time,
    required this.alignEnd,
  });

  final String title;
  final String time;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    final textAlign = alignEnd ? TextAlign.end : TextAlign.start;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(
          title,
          textAlign: textAlign,
          style: textTheme.labelLarge?.copyWith(color: LaundryColors.graphite),
        ),
        const SizedBox(height: 2),
        Text(
          time,
          textAlign: textAlign,
          style: textTheme.labelMedium?.copyWith(
            color: LaundryColors.graphite.withValues(alpha: 0.72),
          ),
        ),
      ],
    );
  }
}

class _AccentProgressBar extends StatelessWidget {
  const _AccentProgressBar({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: SizedBox(
        height: 8,
        child: Stack(
          children: [
            Container(color: LaundryColors.graphite.withValues(alpha: 0.18)),
            FractionallySizedBox(
              widthFactor: value,
              child: Container(color: LaundryColors.graphite),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.event});

  final OrderTimelineEvent event;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: event.isComplete
                      ? LaundryColors.accent
                      : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: event.isComplete
                        ? LaundryColors.accent
                        : Colors.white.withValues(alpha: 0.2),
                  ),
                ),
              ),
              Container(
                width: 1.5,
                height: 46,
                margin: const EdgeInsets.only(top: 6),
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(event.title, style: textTheme.titleMedium),
                    ),
                    Text(event.time, style: textTheme.labelMedium),
                  ],
                ),
                const SizedBox(height: 4),
                Text(event.detail, style: textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QualityPhotoCard extends StatelessWidget {
  const _QualityPhotoCard({
    required this.photo,
    required this.selected,
    required this.onTap,
  });

  final QualityPhoto photo;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        scale: selected ? 1 : 0.985,
        child: SizedBox(
          width: 164,
          child: GlowPanel(
            padding: const EdgeInsets.all(0),
            borderRadius: BorderRadius.circular(24),
            backgroundColor: selected
                ? LaundryColors.accent.withValues(alpha: 0.08)
                : null,
            borderColor: selected
                ? LaundryColors.accent.withValues(alpha: 0.32)
                : null,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 118,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(photo.imageAsset, fit: BoxFit.cover),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.08),
                                Colors.black.withValues(alpha: 0.36),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 12,
                          bottom: 12,
                          child: Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: selected
                                  ? LaundryColors.accent
                                  : Colors.black.withValues(alpha: 0.42),
                              border: Border.all(
                                color: selected
                                    ? LaundryColors.accent.withValues(
                                        alpha: 0.36,
                                      )
                                    : Colors.white.withValues(alpha: 0.14),
                              ),
                            ),
                            child: Icon(
                              photo.icon,
                              color: selected
                                  ? LaundryColors.graphite
                                  : LaundryColors.pearl,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        photo.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        photo.caption,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GarmentRow extends StatelessWidget {
  const _GarmentRow({required this.item});

  final GarmentItem item;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: LaundryColors.accent.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.sell_outlined,
              color: LaundryColors.accent,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(
                  '${item.rfid} • ${item.treatment}',
                  style: textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            item.status,
            style: textTheme.labelLarge?.copyWith(color: LaundryColors.accent),
          ),
        ],
      ),
    );
  }
}

class _StateBadge extends StatelessWidget {
  const _StateBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label, style: Theme.of(context).textTheme.labelMedium),
    );
  }
}

class _VenueCard extends StatelessWidget {
  const _VenueCard({
    required this.venue,
    required this.selected,
    required this.onTap,
  });

  final MarketplaceVenue venue;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: GlowPanel(
        borderRadius: BorderRadius.circular(28),
        borderColor: selected
            ? LaundryColors.accent.withValues(alpha: 0.32)
            : Colors.white.withValues(alpha: 0.06),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: AspectRatio(
                aspectRatio: 1.65,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(venue.imageAsset, fit: BoxFit.cover),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.06),
                            Colors.black.withValues(alpha: 0.44),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                const Icon(
                  Icons.star_rounded,
                  size: 18,
                  color: LaundryColors.accent,
                ),
                const SizedBox(width: 6),
                Text(
                  venue.rating.toStringAsFixed(1),
                  style: textTheme.labelLarge?.copyWith(
                    color: LaundryColors.accent,
                  ),
                ),
                const Spacer(),
                Icon(
                  selected
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: selected ? LaundryColors.accent : LaundryColors.slate,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: LaundryColors.slate,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(venue.address, style: textTheme.bodyMedium),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(venue.name, style: textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(venue.description, style: textTheme.bodyLarge),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final tag in venue.tags) _StateBadge(label: tag),
                _StateBadge(label: venue.eta),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.plan,
    required this.selected,
    required this.onTap,
  });

  final SubscriptionPlan plan;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: 220,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected
              ? LaundryColors.accent.withValues(alpha: 0.12)
              : Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected
                ? LaundryColors.accent.withValues(alpha: 0.32)
                : Colors.white.withValues(alpha: 0.06),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (plan.isRecommended)
              const Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: _TinyBadge(
                  icon: Icons.workspace_premium_rounded,
                  label: 'Recommended',
                ),
              ),
            Text(plan.name, style: textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(
              plan.price,
              style: textTheme.headlineLarge?.copyWith(
                color: LaundryColors.accent,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              plan.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 10),
            for (final benefit in plan.benefits)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 4),
                      child: Icon(
                        Icons.check_circle_rounded,
                        size: 14,
                        color: LaundryColors.accent,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        benefit,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.metric});

  final InsightMetric metric;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: 160,
      child: GlowPanel(
        padding: const EdgeInsets.all(16),
        borderRadius: BorderRadius.circular(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(metric.icon, color: LaundryColors.accent, size: 18),
            const SizedBox(height: 12),
            Text(metric.label, style: textTheme.labelMedium),
            const SizedBox(height: 6),
            Text(metric.value, style: textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(metric.detail, style: textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

class _FeatureSignalRow extends StatelessWidget {
  const _FeatureSignalRow({required this.item});

  final FeatureSignal item;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: LaundryColors.accent.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Icon(item.icon, size: 18, color: LaundryColors.accent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title, style: textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(item.detail, style: textTheme.bodyMedium),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            item.metric,
            style: textTheme.labelLarge?.copyWith(color: LaundryColors.accent),
          ),
        ],
      ),
    );
  }
}

class _SustainabilityBar extends StatelessWidget {
  const _SustainabilityBar({
    required this.label,
    required this.value,
    required this.trailing,
  });

  final String label;
  final double value;
  final String trailing;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: textTheme.titleMedium)),
            Text(
              trailing,
              style: textTheme.labelLarge?.copyWith(
                color: LaundryColors.accent,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            height: 8,
            child: Stack(
              children: [
                Container(color: Colors.white.withValues(alpha: 0.06)),
                FractionallySizedBox(
                  widthFactor: value,
                  child: Container(color: LaundryColors.accent),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _QualityChart extends StatelessWidget {
  const _QualityChart();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    const bars = [0.36, 0.52, 0.74, 0.64, 0.82, 0.92];
    const labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (var index = 0; index < bars.length; index++)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 110 * bars[index],
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          LaundryColors.accent,
                          LaundryColors.accent.withValues(alpha: 0.24),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(labels[index], style: textTheme.labelMedium),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _AtmosphereBackground extends StatelessWidget {
  const _AtmosphereBackground({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [LaundryColors.backgroundTop, LaundryColors.background],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: -80,
            top: -40,
            child: _GlowOrb(
              size: 240,
              color: LaundryColors.accent.withValues(alpha: 0.12),
            ),
          ),
          Positioned(
            right: -100,
            top: 180,
            child: _GlowOrb(
              size: 280,
              color: LaundryColors.accent.withValues(alpha: 0.08),
            ),
          ),
          Positioned(
            left: 120,
            bottom: -120,
            child: _GlowOrb(
              size: 260,
              color: LaundryColors.accent.withValues(alpha: 0.06),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: color,
              blurRadius: size * 0.5,
              spreadRadius: size * 0.08,
            ),
          ],
        ),
      ),
    );
  }
}

class _WasherHeroArt extends StatelessWidget {
  const _WasherHeroArt({required this.pulseValue, required this.compact});

  final double pulseValue;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final width = compact ? 224.0 : 286.0;
    final height = compact ? 246.0 : 320.0;
    final radius = compact ? 28.0 : 34.0;

    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            bottom: compact ? 18 : 24,
            child: Container(
              width: compact ? 188 : 224,
              height: compact ? 88 : 104,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: LaundryColors.accent.withValues(alpha: 0.18),
                    blurRadius: 42 + (pulseValue * 12),
                    spreadRadius: 3 + (pulseValue * 4),
                  ),
                ],
              ),
            ),
          ),
          Transform.translate(
            offset: Offset(0, pulseValue * 4),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(radius),
                border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.38),
                    blurRadius: 32,
                    offset: const Offset(0, 28),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(radius),
                child: SizedBox(
                  width: width,
                  height: height,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/images/washing_machine_hero.jpg',
                        fit: BoxFit.cover,
                        alignment: Alignment.center,
                      ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.12),
                              Colors.black.withValues(alpha: 0),
                              Colors.black.withValues(alpha: 0.2),
                              Colors.black.withValues(alpha: 0.52),
                            ],
                            stops: const [0, 0.22, 0.62, 1],
                          ),
                        ),
                      ),
                      Positioned(
                        left: compact ? 18 : 22,
                        right: compact ? 18 : 22,
                        bottom: compact ? 18 : 22,
                        child: Row(
                          children: [
                            Container(
                              width: compact ? 42 : 46,
                              height: compact ? 42 : 46,
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.34),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.14),
                                ),
                              ),
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.local_laundry_service_rounded,
                                color: LaundryColors.pearl,
                                size: 18,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              width: compact ? 48 : 54,
                              height: compact ? 48 : 54,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: LaundryColors.accent.withValues(
                                    alpha: 0.84,
                                  ),
                                  width: 3,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: LaundryColors.accent.withValues(
                                      alpha: 0.3,
                                    ),
                                    blurRadius: 24,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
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
