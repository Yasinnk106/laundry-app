import 'package:flutter/material.dart';

enum LaundryTab { home, orders, explore, intelligence }

enum UtilityPanel { none, notifications, shortcuts }

enum ContactAction { none, chat, call }

enum ExploreFilter { pickup, delivery, express, eco }

class LaundryService {
  const LaundryService({
    required this.title,
    required this.duration,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String duration;
  final String subtitle;
  final IconData icon;
}

class ScheduleSlot {
  const ScheduleSlot({
    required this.label,
    required this.pickup,
    required this.delivery,
  });

  final String label;
  final String pickup;
  final String delivery;
}

class OrderTimelineEvent {
  const OrderTimelineEvent({
    required this.title,
    required this.time,
    required this.detail,
    required this.isComplete,
  });

  final String title;
  final String time;
  final String detail;
  final bool isComplete;
}

class GarmentItem {
  const GarmentItem({
    required this.name,
    required this.rfid,
    required this.status,
    required this.treatment,
  });

  final String name;
  final String rfid;
  final String status;
  final String treatment;
}

class QualityPhoto {
  const QualityPhoto({
    required this.label,
    required this.caption,
    required this.icon,
    required this.imageAsset,
  });

  final String label;
  final String caption;
  final IconData icon;
  final String imageAsset;
}

class MarketplaceVenue {
  const MarketplaceVenue({
    required this.name,
    required this.address,
    required this.description,
    required this.eta,
    required this.rating,
    required this.tags,
    required this.imageAsset,
  });

  final String name;
  final String address;
  final String description;
  final String eta;
  final double rating;
  final List<String> tags;
  final String imageAsset;
}

class SubscriptionPlan {
  const SubscriptionPlan({
    required this.name,
    required this.price,
    required this.subtitle,
    required this.benefits,
    required this.isRecommended,
  });

  final String name;
  final String price;
  final String subtitle;
  final List<String> benefits;
  final bool isRecommended;
}

class InsightMetric {
  const InsightMetric({
    required this.label,
    required this.value,
    required this.detail,
    required this.icon,
  });

  final String label;
  final String value;
  final String detail;
  final IconData icon;
}

class FeatureSignal {
  const FeatureSignal({
    required this.title,
    required this.detail,
    required this.metric,
    required this.icon,
  });

  final String title;
  final String detail;
  final String metric;
  final IconData icon;
}

class FeatureCluster {
  const FeatureCluster({
    required this.title,
    required this.caption,
    required this.items,
  });

  final String title;
  final String caption;
  final List<FeatureSignal> items;
}

class LaundryExperienceState {
  const LaundryExperienceState({
    this.hasOnboarded = false,
    this.currentTab = LaundryTab.home,
    this.activePanel = UtilityPanel.none,
    this.searchQuery = '',
    this.selectedServiceIndex = 0,
    this.selectedScheduleIndex = 1,
    this.selectedPlanIndex = 1,
    this.selectedVenueIndex = 0,
    this.selectedQualityPhotoIndex = 0,
    this.expressEnabled = true,
    this.ecoEnabled = true,
    this.insuranceEnabled = true,
    this.corporateMode = false,
    this.savedRecentOrder = false,
    this.showServiceCatalog = false,
    this.contactAction = ContactAction.none,
    this.activeExploreFilters = const [],
  });

  final bool hasOnboarded;
  final LaundryTab currentTab;
  final UtilityPanel activePanel;
  final String searchQuery;
  final int selectedServiceIndex;
  final int selectedScheduleIndex;
  final int selectedPlanIndex;
  final int selectedVenueIndex;
  final int selectedQualityPhotoIndex;
  final bool expressEnabled;
  final bool ecoEnabled;
  final bool insuranceEnabled;
  final bool corporateMode;
  final bool savedRecentOrder;
  final bool showServiceCatalog;
  final ContactAction contactAction;
  final List<ExploreFilter> activeExploreFilters;

  LaundryExperienceState copyWith({
    bool? hasOnboarded,
    LaundryTab? currentTab,
    UtilityPanel? activePanel,
    String? searchQuery,
    int? selectedServiceIndex,
    int? selectedScheduleIndex,
    int? selectedPlanIndex,
    int? selectedVenueIndex,
    int? selectedQualityPhotoIndex,
    bool? expressEnabled,
    bool? ecoEnabled,
    bool? insuranceEnabled,
    bool? corporateMode,
    bool? savedRecentOrder,
    bool? showServiceCatalog,
    ContactAction? contactAction,
    List<ExploreFilter>? activeExploreFilters,
  }) {
    return LaundryExperienceState(
      hasOnboarded: hasOnboarded ?? this.hasOnboarded,
      currentTab: currentTab ?? this.currentTab,
      activePanel: activePanel ?? this.activePanel,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedServiceIndex: selectedServiceIndex ?? this.selectedServiceIndex,
      selectedScheduleIndex:
          selectedScheduleIndex ?? this.selectedScheduleIndex,
      selectedPlanIndex: selectedPlanIndex ?? this.selectedPlanIndex,
      selectedVenueIndex: selectedVenueIndex ?? this.selectedVenueIndex,
      selectedQualityPhotoIndex:
          selectedQualityPhotoIndex ?? this.selectedQualityPhotoIndex,
      expressEnabled: expressEnabled ?? this.expressEnabled,
      ecoEnabled: ecoEnabled ?? this.ecoEnabled,
      insuranceEnabled: insuranceEnabled ?? this.insuranceEnabled,
      corporateMode: corporateMode ?? this.corporateMode,
      savedRecentOrder: savedRecentOrder ?? this.savedRecentOrder,
      showServiceCatalog: showServiceCatalog ?? this.showServiceCatalog,
      contactAction: contactAction ?? this.contactAction,
      activeExploreFilters: activeExploreFilters ?? this.activeExploreFilters,
    );
  }
}
