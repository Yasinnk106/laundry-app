import 'package:flutter/material.dart';
import 'package:laundry_app/features/experience/domain/models/laundry_models.dart';

abstract final class LaundryMockData {
  static const locationLabel = 'Kerala, Kochi';
  static const specialCareInstructions =
      'Use hypoallergenic detergent, cold cycle for silk, and steam finish shirts before delivery.';

  static const services = [
    LaundryService(
      title: 'Drying',
      duration: '35 min',
      subtitle: 'Humidity-balanced drum',
      icon: Icons.dry_rounded,
    ),
    LaundryService(
      title: 'Bleach',
      duration: '25 min',
      subtitle: 'Whites and stain rescue',
      icon: Icons.iron_rounded,
    ),
    LaundryService(
      title: 'Washing',
      duration: '55 min',
      subtitle: 'Fabric-safe cycles',
      icon: Icons.local_laundry_service_rounded,
    ),
    LaundryService(
      title: 'Pressing',
      duration: '18 min',
      subtitle: 'Steam and fold finish',
      icon: Icons.checkroom_rounded,
    ),
  ];

  static const scheduleSlots = [
    ScheduleSlot(label: 'Today', pickup: '05:30', delivery: '06:30'),
    ScheduleSlot(label: 'Tomorrow', pickup: '07:00', delivery: '08:30'),
    ScheduleSlot(label: 'Friday', pickup: '09:15', delivery: '11:00'),
  ];

  static const orderTimeline = [
    OrderTimelineEvent(
      title: 'Pickup scheduled',
      time: '05:30',
      detail: 'Driver confirmed with a 12 minute arrival window.',
      isComplete: true,
    ),
    OrderTimelineEvent(
      title: 'RFID check-in',
      time: '05:48',
      detail: '12 garments digitized into smart inventory.',
      isComplete: true,
    ),
    OrderTimelineEvent(
      title: 'Quality check',
      time: '06:02',
      detail: 'AI stain detection flagged two collars for manual treatment.',
      isComplete: true,
    ),
    OrderTimelineEvent(
      title: 'Out for delivery',
      time: '06:18',
      detail: 'Courier is en route with live ETA updates.',
      isComplete: false,
    ),
  ];

  static const garments = [
    GarmentItem(
      name: 'Oxford shirt',
      rfid: 'RF-1902',
      status: 'Ready for delivery',
      treatment: 'Steam pressed',
    ),
    GarmentItem(
      name: 'Linen blazer',
      rfid: 'RF-2210',
      status: 'Spot treatment',
      treatment: 'AI stain assist',
    ),
    GarmentItem(
      name: 'Workout set',
      rfid: 'RF-3147',
      status: 'Eco wash',
      treatment: 'Low-water cycle',
    ),
  ];

  static const qualityPhotos = [
    QualityPhoto(
      label: 'Collar check',
      caption: 'Pressed and lint-free',
      icon: Icons.photo_camera_back_outlined,
      imageAsset: 'assets/images/order_hanging_shirts_resized.jpg',
    ),
    QualityPhoto(
      label: 'Fabric scan',
      caption: 'No shrink risk detected',
      icon: Icons.texture_outlined,
      imageAsset: 'assets/images/order_fabric_texture_resized.jpg',
    ),
    QualityPhoto(
      label: 'Fold finish',
      caption: 'Ready for packaging',
      icon: Icons.inventory_2_outlined,
      imageAsset: 'assets/images/order_inside_machine_resized.jpg',
    ),
  ];

  static const venues = [
    MarketplaceVenue(
      name: 'UrbanWash Laundry Hub',
      address: '6391 Elgin St, Celina',
      description:
          'High-quality pickup and delivery with RFID garment certainty and white-glove care.',
      eta: '12 min away',
      rating: 4.9,
      tags: ['Express', 'Eco', 'Insurance'],
      imageAsset: 'assets/images/washing_machine_hero.jpg',
    ),
    MarketplaceVenue(
      name: 'Luma Fabric Studio',
      address: '221 Hudson Ave, Brooklyn',
      description:
          'Premium wash, steam, and restoration workflows built for business wardrobes.',
      eta: '18 min away',
      rating: 4.8,
      tags: ['Subscriptions', 'Corporate', 'QC photos'],
      imageAsset: 'assets/images/washing_machine_full.jpg',
    ),
  ];

  static const plans = [
    SubscriptionPlan(
      name: 'Essential',
      price: '\$39/mo',
      subtitle: 'Weekly pickup and app tracking.',
      benefits: ['2 scheduled loads', 'Live tracking', 'Eco detergent option'],
      isRecommended: false,
    ),
    SubscriptionPlan(
      name: 'Concierge',
      price: '\$79/mo',
      subtitle: 'Priority turnaround with premium support.',
      benefits: ['Express service', 'Lost item insurance', 'QC photo reports'],
      isRecommended: true,
    ),
    SubscriptionPlan(
      name: 'Corporate',
      price: '\$249/mo',
      subtitle: 'Team wardrobe coverage and reporting.',
      benefits: [
        'Bulk order discounts',
        'Account management',
        'Mobile POS sync',
      ],
      isRecommended: false,
    ),
  ];

  static const insightMetrics = [
    InsightMetric(
      label: 'RFID coverage',
      value: '98.6%',
      detail: 'Tracked garments in circulation',
      icon: Icons.radar_rounded,
    ),
    InsightMetric(
      label: 'Water saved',
      value: '410L',
      detail: 'Optimized this week',
      icon: Icons.water_drop_outlined,
    ),
    InsightMetric(
      label: 'QC pass rate',
      value: '99.1%',
      detail: 'After inspection photos',
      icon: Icons.verified_outlined,
    ),
  ];

  static const featureClusters = [
    FeatureCluster(
      title: 'Standard workflow',
      caption: 'Customer-facing controls for every order.',
      items: [
        FeatureSignal(
          title: 'Pickup & delivery scheduling',
          detail: 'Flexible slots with live arrival windows.',
          metric: '3 slots',
          icon: Icons.schedule_rounded,
        ),
        FeatureSignal(
          title: 'Service type selection',
          detail: 'Wash, dry, bleach, and pressing flows.',
          metric: '4 services',
          icon: Icons.grid_view_rounded,
        ),
        FeatureSignal(
          title: 'Special care instructions',
          detail: 'Fabric-level notes follow every garment.',
          metric: '12 notes',
          icon: Icons.edit_note_rounded,
        ),
        FeatureSignal(
          title: 'Real-time order tracking',
          detail: 'Timeline, ETA, and courier visibility.',
          metric: 'Live',
          icon: Icons.route_rounded,
        ),
        FeatureSignal(
          title: 'Quality inspection photos',
          detail: 'Before-delivery QC snapshots in app.',
          metric: '3 photos',
          icon: Icons.photo_library_outlined,
        ),
        FeatureSignal(
          title: 'Express service option',
          detail: 'Priority queue and same-day handling.',
          metric: '24h',
          icon: Icons.flash_on_rounded,
        ),
        FeatureSignal(
          title: 'Subscription plans',
          detail: 'Essential, Concierge, and Corporate tiers.',
          metric: '3 tiers',
          icon: Icons.workspace_premium_outlined,
        ),
        FeatureSignal(
          title: 'Eco-friendly detergent option',
          detail: 'Low-impact detergent and water presets.',
          metric: 'Eco',
          icon: Icons.eco_outlined,
        ),
        FeatureSignal(
          title: 'Bulk order discounts',
          detail: 'Volume pricing for households and offices.',
          metric: 'Up to 18%',
          icon: Icons.percent_rounded,
        ),
        FeatureSignal(
          title: 'Lost item insurance',
          detail: 'Protected orders with claim support.',
          metric: 'Covered',
          icon: Icons.shield_outlined,
        ),
      ],
    ),
    FeatureCluster(
      title: 'Garment intelligence',
      caption: 'Tracking and classification that reduce uncertainty.',
      items: [
        FeatureSignal(
          title: 'RFID garment tracking',
          detail: 'Unique tags maintain item visibility across the lifecycle.',
          metric: '12 tags',
          icon: Icons.sell_outlined,
        ),
        FeatureSignal(
          title: 'Smart inventory management',
          detail: 'Wardrobe counts, check-ins, and return certainty.',
          metric: '246 items',
          icon: Icons.inventory_2_outlined,
        ),
        FeatureSignal(
          title: 'AI stain detection',
          detail: 'Computer-assisted spotting for collars, hems, and cuffs.',
          metric: '2 flags',
          icon: Icons.auto_awesome_rounded,
        ),
      ],
    ),
    FeatureCluster(
      title: 'Operations automation',
      caption: 'Machine intelligence for the service floor.',
      items: [
        FeatureSignal(
          title: 'Automated sorting system',
          detail: 'Loads grouped by fabric, urgency, and care notes.',
          metric: '94% auto',
          icon: Icons.sort_rounded,
        ),
        FeatureSignal(
          title: 'Predictive maintenance alerts',
          detail: 'Washers and dryers flagged before downtime hits.',
          metric: '3 alerts',
          icon: Icons.build_circle_outlined,
        ),
        FeatureSignal(
          title: 'Mobile POS integration',
          detail: 'Counter payments synced with customer accounts.',
          metric: 'POS live',
          icon: Icons.point_of_sale_outlined,
        ),
        FeatureSignal(
          title: 'Quality control analytics',
          detail: 'Pass rate, rework volume, and issue clusters monitored.',
          metric: '99.1%',
          icon: Icons.analytics_outlined,
        ),
      ],
    ),
    FeatureCluster(
      title: 'Business and sustainability',
      caption: 'Commercial control with measurable environmental output.',
      items: [
        FeatureSignal(
          title: 'Water usage optimization',
          detail: 'Cycle tuning saves liters without harming care quality.',
          metric: '410L',
          icon: Icons.water_outlined,
        ),
        FeatureSignal(
          title: 'Corporate account management',
          detail: 'Team billing, approvals, and account oversight.',
          metric: '14 teams',
          icon: Icons.business_center_outlined,
        ),
        FeatureSignal(
          title: 'Sustainable operations dashboard',
          detail: 'Carbon, detergent, and water metrics in one view.',
          metric: 'Green',
          icon: Icons.energy_savings_leaf_outlined,
        ),
      ],
    ),
  ];
}
