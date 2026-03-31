import 'package:flutter/foundation.dart';
import 'package:laundry_app/features/experience/domain/models/laundry_models.dart';

class LaundryExperienceController extends ChangeNotifier {
  LaundryExperienceState _state = const LaundryExperienceState();

  LaundryExperienceState get state => _state;

  void completeOnboarding() {
    _state = _state.copyWith(hasOnboarded: true);
    notifyListeners();
  }

  void selectTab(LaundryTab tab) {
    if (_state.currentTab == tab && _state.activePanel == UtilityPanel.none) {
      return;
    }
    _state = _state.copyWith(currentTab: tab, activePanel: UtilityPanel.none);
    notifyListeners();
  }

  void togglePanel(UtilityPanel panel) {
    _state = _state.copyWith(
      activePanel: _state.activePanel == panel ? UtilityPanel.none : panel,
    );
    notifyListeners();
  }

  void updateSearchQuery(String value) {
    if (_state.searchQuery == value) return;
    _state = _state.copyWith(searchQuery: value);
    notifyListeners();
  }

  void selectService(int index) {
    if (_state.selectedServiceIndex == index) {
      if (!_state.showServiceCatalog) return;
      _state = _state.copyWith(showServiceCatalog: false);
      notifyListeners();
      return;
    }
    _state = _state.copyWith(
      selectedServiceIndex: index,
      showServiceCatalog: false,
    );
    notifyListeners();
  }

  void selectSchedule(int index) {
    if (_state.selectedScheduleIndex == index) return;
    _state = _state.copyWith(selectedScheduleIndex: index);
    notifyListeners();
  }

  void selectPlan(int index) {
    if (_state.selectedPlanIndex == index) return;
    _state = _state.copyWith(selectedPlanIndex: index);
    notifyListeners();
  }

  void selectVenue(int index) {
    if (_state.selectedVenueIndex == index) return;
    _state = _state.copyWith(selectedVenueIndex: index);
    notifyListeners();
  }

  void selectQualityPhoto(int index) {
    if (_state.selectedQualityPhotoIndex == index) return;
    _state = _state.copyWith(selectedQualityPhotoIndex: index);
    notifyListeners();
  }

  void toggleExpress(bool value) {
    _state = _state.copyWith(expressEnabled: value);
    notifyListeners();
  }

  void toggleEco(bool value) {
    _state = _state.copyWith(ecoEnabled: value);
    notifyListeners();
  }

  void toggleInsurance(bool value) {
    _state = _state.copyWith(insuranceEnabled: value);
    notifyListeners();
  }

  void toggleCorporate(bool value) {
    _state = _state.copyWith(corporateMode: value);
    notifyListeners();
  }

  void toggleSavedRecentOrder() {
    _state = _state.copyWith(savedRecentOrder: !_state.savedRecentOrder);
    notifyListeners();
  }

  void selectContactAction(ContactAction action) {
    _state = _state.copyWith(
      contactAction: _state.contactAction == action
          ? ContactAction.none
          : action,
    );
    notifyListeners();
  }

  void toggleServiceCatalog() {
    _state = _state.copyWith(showServiceCatalog: !_state.showServiceCatalog);
    notifyListeners();
  }

  void toggleExploreFilter(ExploreFilter filter) {
    final filters = [..._state.activeExploreFilters];
    if (filters.contains(filter)) {
      filters.remove(filter);
    } else {
      filters.add(filter);
    }
    _state = _state.copyWith(activeExploreFilters: filters);
    notifyListeners();
  }

  void clearExploreFilters() {
    if (_state.activeExploreFilters.isEmpty) return;
    _state = _state.copyWith(activeExploreFilters: const []);
    notifyListeners();
  }
}
