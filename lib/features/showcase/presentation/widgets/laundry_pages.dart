import 'package:flutter/material.dart';
import 'package:laundry_app/app/theme/app_theme.dart';
import 'package:laundry_app/shared/presentation/widgets/frosted_panel.dart';

class RouteSnapshotPage extends StatelessWidget {
  const RouteSnapshotPage({super.key, required this.floatOffset});

  final double floatOffset;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: FrostedPanel(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                borderRadius: BorderRadius.circular(24),
                backgroundColor: Colors.white.withValues(alpha: 0.32),
                child: Row(
                  children: [
                    const Icon(Icons.search_rounded, size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '11 Bay View, Brooklyn',
                        style: textTheme.bodyMedium,
                      ),
                    ),
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: LaundryColors.ink,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.my_location_rounded,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            const _MiniCircleButton(icon: Icons.tune_rounded),
          ],
        ),
        const SizedBox(height: 14),
        Expanded(
          child: Stack(
            children: [
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(34),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.white.withValues(alpha: 0.4),
                        Colors.white.withValues(alpha: 0.16),
                      ],
                    ),
                  ),
                  child: CustomPaint(painter: _MapPainter()),
                ),
              ),
              Positioned(
                top: 14,
                left: 14,
                child: _StatusPill(
                  icon: Icons.local_shipping_rounded,
                  text: 'Driver assigned',
                  color: LaundryColors.warning,
                ),
              ),
              Positioned(
                top: 14,
                right: 14,
                child: FrostedPanel(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  borderRadius: BorderRadius.circular(22),
                  backgroundColor: Colors.white.withValues(alpha: 0.42),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Stops', style: textTheme.labelMedium),
                      const SizedBox(height: 2),
                      Text('03 live', style: textTheme.labelLarge),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 70 + (floatOffset * 0.2),
                left: 54,
                child: const _MapPin(
                  color: LaundryColors.warning,
                  icon: Icons.cleaning_services_rounded,
                ),
              ),
              const Positioned(
                top: 184,
                right: 52,
                child: _MapPin(
                  color: LaundryColors.ink,
                  icon: Icons.local_shipping_rounded,
                ),
              ),
              const Positioned(
                bottom: 178,
                left: 82,
                child: _MapPin(
                  color: LaundryColors.success,
                  icon: Icons.home_rounded,
                ),
              ),
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: _RoutePainter(floatOffset: floatOffset),
                  ),
                ),
              ),
              Positioned(
                left: 14,
                right: 14,
                bottom: 14,
                child: FrostedPanel(
                  padding: const EdgeInsets.all(14),
                  borderRadius: BorderRadius.circular(28),
                  backgroundColor: Colors.white.withValues(alpha: 0.46),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 72,
                            height: 86,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.46),
                              borderRadius: BorderRadius.circular(22),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.all(10),
                              child: GarmentIllustration(compact: true),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Pickup underway',
                                  style: textTheme.titleMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Driver reaches you in 12 min',
                                  style: textTheme.bodyMedium,
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: const [
                                    _CompactTag(
                                      text: '2 items',
                                      color: LaundryColors.accent,
                                    ),
                                    SizedBox(width: 8),
                                    _CompactTag(
                                      text: 'Eco wash',
                                      color: LaundryColors.success,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          const _MiniCircleButton(icon: Icons.call_outlined),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const _ThinProgressBar(progress: 0.68),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class CareHeroPage extends StatelessWidget {
  const CareHeroPage({super.key, required this.floatOffset});

  final double floatOffset;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        final needsScroll = constraints.maxHeight < 520;
        final compact = constraints.maxHeight < 380;
        final titleStyle = compact
            ? textTheme.headlineLarge?.copyWith(fontSize: 28, height: 0.98)
            : needsScroll
            ? textTheme.displaySmall?.copyWith(fontSize: 34, height: 0.98)
            : textTheme.displayLarge;
        final bodyStyle = (compact ? textTheme.bodyMedium : textTheme.bodyLarge)
            ?.copyWith(color: LaundryColors.slate.withValues(alpha: 0.74));
        final title = compact
            ? 'Innovating Care\nfor Clothes'
            : 'Innovating the\nWay You Care\nfor Clothes';
        final artworkHeight = compact ? 188.0 : 248.0;
        final content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                FrostedPanel(
                  padding: EdgeInsets.symmetric(
                    horizontal: compact ? 10 : 12,
                    vertical: compact ? 8 : 10,
                  ),
                  borderRadius: BorderRadius.circular(22),
                  backgroundColor: Colors.white.withValues(alpha: 0.36),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.eco_outlined, size: 16),
                      const SizedBox(width: 8),
                      Text('Clean You', style: textTheme.labelLarge),
                    ],
                  ),
                ),
                const Spacer(),
                const _MiniCircleButton(icon: Icons.notifications_none_rounded),
                const SizedBox(width: 8),
                const _MiniProfileBadge(),
              ],
            ),
            SizedBox(height: compact ? 10 : 14),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: const Row(
                children: [
                  _CompactTag(text: 'Same-day', color: LaundryColors.warning),
                  SizedBox(width: 8),
                  _CompactTag(text: 'RFID live', color: LaundryColors.accent),
                  SizedBox(width: 8),
                  _CompactTag(text: 'Insured', color: LaundryColors.success),
                ],
              ),
            ),
            SizedBox(height: compact ? 12 : 16),
            Text(title, style: titleStyle),
            SizedBox(height: compact ? 8 : 10),
            Text(
              'Modern garment care with premium pickup, item intelligence, and a calmer booking flow.',
              maxLines: compact ? 2 : 3,
              overflow: TextOverflow.ellipsis,
              style: bodyStyle,
            ),
            SizedBox(height: compact ? 12 : 14),
            Row(
              children: const [
                Expanded(
                  child: _InfoStat(
                    label: 'Pickup',
                    value: '4:30 PM',
                    accent: LaundryColors.warning,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _InfoStat(
                    label: 'Plan',
                    value: 'Concierge',
                    accent: LaundryColors.accent,
                  ),
                ),
              ],
            ),
            SizedBox(height: compact ? 12 : 16),
            if (needsScroll)
              SizedBox(
                height: artworkHeight,
                child: _CareHeroArtwork(
                  floatOffset: floatOffset,
                  compact: compact,
                ),
              )
            else
              Expanded(
                child: _CareHeroArtwork(
                  floatOffset: floatOffset,
                  compact: false,
                ),
              ),
            SizedBox(height: compact ? 12 : 14),
            FrostedPanel(
              padding: EdgeInsets.all(compact ? 6 : 8),
              borderRadius: BorderRadius.circular(28),
              backgroundColor: Colors.white.withValues(alpha: 0.38),
              child: Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () {},
                      child: Text(compact ? 'Reserve' : 'Reserve Service'),
                    ),
                  ),
                  SizedBox(width: compact ? 8 : 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Plan credit', style: textTheme.labelMedium),
                      Text(
                        '2 loads left',
                        style: textTheme.labelLarge?.copyWith(
                          color: LaundryColors.accent,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: compact ? 8 : 10),
                  Container(
                    width: compact ? 48 : 52,
                    height: compact ? 48 : 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: const Icon(Icons.arrow_outward_rounded),
                  ),
                ],
              ),
            ),
          ],
        );

        if (!needsScroll) {
          return content;
        }

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: content,
        );
      },
    );
  }
}

class _CareHeroArtwork extends StatelessWidget {
  const _CareHeroArtwork({required this.floatOffset, required this.compact});

  final double floatOffset;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, -0.1),
                radius: compact ? 1.02 : 0.92,
                colors: [
                  Colors.white.withValues(alpha: 0.78),
                  Colors.white.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          left: compact ? 0 : 6,
          top: compact ? 4 : 18,
          child: FrostedPanel(
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 10 : 12,
              vertical: compact ? 8 : 10,
            ),
            borderRadius: BorderRadius.circular(20),
            backgroundColor: Colors.white.withValues(alpha: 0.48),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Spot treatment', style: textTheme.labelMedium),
                const SizedBox(height: 2),
                Text('AI detected', style: textTheme.labelLarge),
              ],
            ),
          ),
        ),
        Positioned(
          right: compact ? 2 : 8,
          top: compact ? 44 : 78,
          child: FrostedPanel(
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 10 : 12,
              vertical: compact ? 8 : 10,
            ),
            borderRadius: BorderRadius.circular(20),
            backgroundColor: Colors.white.withValues(alpha: 0.48),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Fabric scan', style: textTheme.labelMedium),
                const SizedBox(height: 2),
                Text('Organic cotton', style: textTheme.labelLarge),
              ],
            ),
          ),
        ),
        Transform.translate(
          offset: Offset(0, floatOffset * (compact ? 0.7 : 1)),
          child: Transform.scale(
            scale: compact ? 0.78 : 1,
            child: const GarmentIllustration(),
          ),
        ),
        Positioned(
          left: compact ? 12 : 14,
          top: compact ? 30 : 66,
          child: const _ProfilePin(initials: 'IN'),
        ),
        Positioned(
          right: compact ? 12 : 20,
          top: compact ? 88 : 140,
          child: const _ProfilePin(initials: 'QC'),
        ),
        Positioned(
          left: compact ? 32 : 42,
          bottom: compact ? 44 : 70,
          child: const _ProfilePin(initials: 'RF'),
        ),
        Positioned(
          right: compact ? 38 : 56,
          bottom: compact ? 14 : 34,
          child: const _ProfilePin(initials: 'AI'),
        ),
      ],
    );
  }
}

class DeliveryStatusPage extends StatelessWidget {
  const DeliveryStatusPage({super.key, required this.floatOffset});

  final double floatOffset;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const _MiniCircleButton(icon: Icons.chevron_left_rounded),
            const SizedBox(width: 10),
            Expanded(
              child: Text('Track Your Delivery', style: textTheme.titleMedium),
            ),
            const _MiniProfileBadge(),
          ],
        ),
        const SizedBox(height: 14),
        FrostedPanel(
          padding: const EdgeInsets.all(16),
          borderRadius: BorderRadius.circular(30),
          backgroundColor: Colors.white.withValues(alpha: 0.42),
          child: Column(
            children: [
              Row(
                children: [
                  const _StatusPill(
                    icon: Icons.local_shipping_outlined,
                    text: 'Out for delivery',
                    color: LaundryColors.warning,
                  ),
                  const Spacer(),
                  Text('#ORD-PI4-001', style: textTheme.labelLarge),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Delivery progress', style: textTheme.labelMedium),
                        const SizedBox(height: 4),
                        Text('83% complete', style: textTheme.titleMedium),
                      ],
                    ),
                  ),
                  Text(
                    'ETA 12 min',
                    style: textTheme.labelLarge?.copyWith(
                      color: LaundryColors.warning,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const _ThinProgressBar(progress: 0.83),
              const SizedBox(height: 10),
              Row(
                children: const [
                  Expanded(
                    child: _CompactTag(
                      text: 'Courier visible',
                      color: LaundryColors.accent,
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: _CompactTag(
                      text: 'QC cleared',
                      color: LaundryColors.success,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Text('History', style: textTheme.labelLarge),
            const Spacer(),
            Text(
              'View all',
              style: textTheme.labelMedium?.copyWith(
                color: LaundryColors.slate.withValues(alpha: 0.82),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: const [
            Expanded(
              child: _HistoryCard(
                title: 'Shirts',
                total: '\$12.00',
                icon: Icons.dry_cleaning_rounded,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _HistoryCard(
                title: 'Hoodie',
                total: '\$25.00',
                icon: Icons.checkroom_rounded,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Expanded(
          child: Transform.translate(
            offset: Offset(0, floatOffset * 0.12),
            child: FrostedPanel(
              padding: const EdgeInsets.all(18),
              borderRadius: BorderRadius.circular(30),
              backgroundColor: Colors.white.withValues(alpha: 0.42),
              child: Column(
                children: const [
                  _StatusRow(
                    title: 'Out for Delivery',
                    time: 'Today 4:50 PM',
                    icon: Icons.local_shipping_outlined,
                    color: LaundryColors.warning,
                    active: true,
                    first: true,
                  ),
                  SizedBox(height: 16),
                  _StatusRow(
                    title: 'Ready for Delivery',
                    time: 'Today 1:25 PM',
                    icon: Icons.inventory_2_outlined,
                    color: LaundryColors.success,
                  ),
                  SizedBox(height: 16),
                  _StatusRow(
                    title: 'Quality Check',
                    time: 'Today 11:10 AM',
                    icon: Icons.verified_outlined,
                    color: LaundryColors.accent,
                    last: true,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        FrostedPanel(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          borderRadius: BorderRadius.circular(26),
          backgroundColor: Colors.white.withValues(alpha: 0.34),
          child: Row(
            children: [
              const Icon(Icons.timelapse_rounded, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'ETA refreshed 2 min ago',
                  style: textTheme.bodyMedium,
                ),
              ),
              Text('12 min', style: textTheme.labelLarge),
            ],
          ),
        ),
      ],
    );
  }
}

class GarmentIllustration extends StatelessWidget {
  const GarmentIllustration({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final width = compact ? 54.0 : 218.0;
    final height = compact ? 66.0 : 292.0;

    return CustomPaint(
      size: Size(width, height),
      painter: _GarmentPainter(compact: compact),
    );
  }
}

class _MiniCircleButton extends StatelessWidget {
  const _MiniCircleButton({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.46),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withValues(alpha: 0.74)),
      ),
      child: Icon(icon, size: 18),
    );
  }
}

class _MiniProfileBadge extends StatelessWidget {
  const _MiniProfileBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF4D2BF), Color(0xFFD6B5A1)],
        ),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withValues(alpha: 0.74)),
      ),
      alignment: Alignment.center,
      child: Text(
        'A',
        style: Theme.of(
          context,
        ).textTheme.labelLarge?.copyWith(color: LaundryColors.ink),
      ),
    );
  }
}

class _ProfilePin extends StatelessWidget {
  const _ProfilePin({required this.initials});

  final String initials;

  @override
  Widget build(BuildContext context) {
    return FrostedPanel(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      borderRadius: BorderRadius.circular(20),
      backgroundColor: Colors.white.withValues(alpha: 0.52),
      child: Text(
        initials,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: LaundryColors.ink,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.icon,
    required this.text,
    required this.color,
  });

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return FrostedPanel(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      borderRadius: BorderRadius.circular(18),
      backgroundColor: Colors.white.withValues(alpha: 0.44),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(
            text,
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: LaundryColors.ink),
          ),
        ],
      ),
    );
  }
}

class _CompactTag extends StatelessWidget {
  const _CompactTag({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(color: color),
      ),
    );
  }
}

class _InfoStat extends StatelessWidget {
  const _InfoStat({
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

    return FrostedPanel(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      borderRadius: BorderRadius.circular(22),
      backgroundColor: Colors.white.withValues(alpha: 0.34),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: textTheme.labelMedium),
          const SizedBox(height: 4),
          Text(value, style: textTheme.labelLarge?.copyWith(color: accent)),
        ],
      ),
    );
  }
}

class _ThinProgressBar extends StatelessWidget {
  const _ThinProgressBar({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: Container(
        height: 7,
        color: LaundryColors.ink.withValues(alpha: 0.08),
        child: Align(
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: progress,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [LaundryColors.warning, LaundryColors.accent],
                ),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MapPin extends StatelessWidget {
  const _MapPin({required this.color, required this.icon});

  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.28),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Icon(icon, size: 18, color: Colors.white),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({
    required this.title,
    required this.total,
    required this.icon,
  });

  final String title;
  final String total;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.56),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: LaundryColors.ink.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, size: 20),
          ),
          const SizedBox(height: 16),
          Text(title, style: textTheme.labelLarge),
          const SizedBox(height: 4),
          Text(total, style: textTheme.titleMedium),
        ],
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  const _StatusRow({
    required this.title,
    required this.time,
    required this.icon,
    required this.color,
    this.active = false,
    this.first = false,
    this.last = false,
  });

  final String title;
  final String time;
  final IconData icon;
  final Color color;
  final bool active;
  final bool first;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 40,
          child: Column(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: active ? 1 : 0.78),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.white, size: 18),
              ),
              if (!last)
                Container(
                  width: 2,
                  height: 30,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  color: LaundryColors.ink.withValues(alpha: 0.12),
                ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: first ? 6 : 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(title, style: textTheme.labelLarge)),
                    Text(
                      time,
                      style: textTheme.labelMedium?.copyWith(
                        color: LaundryColors.slate.withValues(alpha: 0.82),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  active ? 'Vehicle assigned and en route' : 'Completed',
                  style: textTheme.labelMedium,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.34)
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final minorRoadPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.2)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final roads = <List<Offset>>[
      [
        Offset(size.width * 0.05, size.height * 0.18),
        Offset(size.width * 0.35, size.height * 0.23),
        Offset(size.width * 0.64, size.height * 0.16),
        Offset(size.width * 0.92, size.height * 0.28),
      ],
      [
        Offset(size.width * 0.18, size.height * 0.04),
        Offset(size.width * 0.28, size.height * 0.34),
        Offset(size.width * 0.24, size.height * 0.72),
        Offset(size.width * 0.14, size.height * 0.94),
      ],
      [
        Offset(size.width * 0.62, size.height * 0.06),
        Offset(size.width * 0.56, size.height * 0.32),
        Offset(size.width * 0.71, size.height * 0.62),
        Offset(size.width * 0.82, size.height * 0.92),
      ],
      [
        Offset(size.width * 0.04, size.height * 0.56),
        Offset(size.width * 0.38, size.height * 0.54),
        Offset(size.width * 0.68, size.height * 0.46),
        Offset(size.width * 0.96, size.height * 0.54),
      ],
    ];

    for (final road in roads) {
      final path = Path()..moveTo(road.first.dx, road.first.dy);
      for (var index = 1; index < road.length; index++) {
        path.lineTo(road[index].dx, road[index].dy);
      }
      canvas.drawPath(path, roadPaint);
    }

    for (var index = 0; index < 8; index++) {
      final y = size.height * (0.1 + (index * 0.1));
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y + ((index.isEven ? 1 : -1) * 12)),
        minorRoadPaint,
      );
    }

    for (var index = 0; index < 7; index++) {
      final x = size.width * (0.08 + (index * 0.12));
      canvas.drawLine(
        Offset(x, 0),
        Offset(x + ((index.isEven ? 1 : -1) * 16), size.height),
        minorRoadPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RoutePainter extends CustomPainter {
  const _RoutePainter({required this.floatOffset});

  final double floatOffset;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.24, size.height * 0.78)
      ..cubicTo(
        size.width * 0.20,
        size.height * 0.60,
        size.width * 0.28,
        size.height * 0.48,
        size.width * 0.42,
        size.height * 0.44,
      )
      ..cubicTo(
        size.width * 0.58,
        size.height * 0.40,
        size.width * 0.52,
        size.height * 0.26,
        size.width * 0.66,
        size.height * 0.22,
      )
      ..cubicTo(
        size.width * 0.78,
        size.height * 0.18,
        size.width * 0.76,
        size.height * 0.34,
        size.width * 0.82,
        size.height * 0.38,
      );

    final routePaint = Paint()
      ..color = LaundryColors.ink
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final routeShadow = Paint()
      ..color = LaundryColors.ink.withValues(alpha: 0.14)
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(path, routeShadow);
    canvas.drawPath(path, routePaint);

    final pulsePaint = Paint()
      ..color = LaundryColors.warning.withValues(alpha: 0.25)
      ..style = PaintingStyle.fill;
    final pulseRadius = 16 + ((floatOffset + 10) * 0.3);
    final pulseCenter = Offset(size.width * 0.82, size.height * 0.38);
    canvas.drawCircle(pulseCenter, pulseRadius, pulsePaint);
  }

  @override
  bool shouldRepaint(covariant _RoutePainter oldDelegate) {
    return oldDelegate.floatOffset != floatOffset;
  }
}

class _GarmentPainter extends CustomPainter {
  const _GarmentPainter({required this.compact});

  final bool compact;

  @override
  void paint(Canvas canvas, Size size) {
    final bodyPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white.withValues(alpha: 0.97),
          const Color(0xFFE7EDF1),
          const Color(0xFFD5E0E6),
        ],
      ).createShader(Offset.zero & size);

    final shadowPaint = Paint()
      ..color = LaundryColors.ink.withValues(alpha: compact ? 0.06 : 0.1)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18);

    final outlinePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.95)
      ..style = PaintingStyle.stroke
      ..strokeWidth = compact ? 1.6 : 2.2;

    final foldPaint = Paint()
      ..color = LaundryColors.ink.withValues(alpha: compact ? 0.06 : 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = compact ? 1.2 : 2;

    final body = Path()
      ..moveTo(size.width * 0.32, size.height * 0.12)
      ..lineTo(size.width * 0.18, size.height * 0.20)
      ..quadraticBezierTo(
        size.width * 0.03,
        size.height * 0.30,
        size.width * 0.06,
        size.height * 0.48,
      )
      ..lineTo(size.width * 0.16, size.height * 0.48)
      ..lineTo(size.width * 0.22, size.height * 0.92)
      ..quadraticBezierTo(
        size.width * 0.52,
        size.height * 1.02,
        size.width * 0.80,
        size.height * 0.92,
      )
      ..lineTo(size.width * 0.86, size.height * 0.48)
      ..lineTo(size.width * 0.94, size.height * 0.48)
      ..quadraticBezierTo(
        size.width * 0.98,
        size.height * 0.30,
        size.width * 0.82,
        size.height * 0.20,
      )
      ..lineTo(size.width * 0.68, size.height * 0.12)
      ..quadraticBezierTo(
        size.width * 0.51,
        size.height * 0.20,
        size.width * 0.32,
        size.height * 0.12,
      )
      ..close();

    canvas.drawShadow(body, LaundryColors.shadow, compact ? 10 : 22, true);
    canvas.drawPath(body, shadowPaint);
    canvas.drawPath(body, bodyPaint);
    canvas.drawPath(body, outlinePaint);

    final collar = Path()
      ..moveTo(size.width * 0.40, size.height * 0.14)
      ..quadraticBezierTo(
        size.width * 0.50,
        size.height * 0.18,
        size.width * 0.60,
        size.height * 0.14,
      )
      ..quadraticBezierTo(
        size.width * 0.54,
        size.height * 0.26,
        size.width * 0.50,
        size.height * 0.26,
      )
      ..quadraticBezierTo(
        size.width * 0.45,
        size.height * 0.26,
        size.width * 0.40,
        size.height * 0.14,
      );

    canvas.drawPath(
      collar,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.84)
        ..style = PaintingStyle.fill,
    );

    final foldLines = [
      [
        Offset(size.width * 0.48, size.height * 0.26),
        Offset(size.width * 0.42, size.height * 0.58),
        Offset(size.width * 0.38, size.height * 0.86),
      ],
      [
        Offset(size.width * 0.58, size.height * 0.30),
        Offset(size.width * 0.62, size.height * 0.56),
        Offset(size.width * 0.66, size.height * 0.82),
      ],
      [
        Offset(size.width * 0.22, size.height * 0.42),
        Offset(size.width * 0.34, size.height * 0.55),
        Offset(size.width * 0.30, size.height * 0.80),
      ],
    ];

    for (final fold in foldLines) {
      final path = Path()..moveTo(fold.first.dx, fold.first.dy);
      for (var index = 1; index < fold.length; index++) {
        path.lineTo(fold[index].dx, fold[index].dy);
      }
      canvas.drawPath(path, foldPaint);
    }

    final hemHighlight = Paint()
      ..shader =
          LinearGradient(
            colors: [
              Colors.white.withValues(alpha: 0),
              Colors.white.withValues(alpha: 0.46),
              Colors.white.withValues(alpha: 0),
            ],
          ).createShader(
            Rect.fromLTWH(
              size.width * 0.18,
              size.height * 0.74,
              size.width * 0.64,
              size.height * 0.14,
            ),
          );

    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.18,
        size.height * 0.74,
        size.width * 0.64,
        size.height * 0.14,
      ),
      hemHighlight,
    );
  }

  @override
  bool shouldRepaint(covariant _GarmentPainter oldDelegate) {
    return oldDelegate.compact != compact;
  }
}
