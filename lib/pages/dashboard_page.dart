import 'package:material_ui/material_ui.dart';
import 'package:ghar_sewa/data/dummy_data.dart';
import 'package:ghar_sewa/models/dashboard_models.dart';
import 'package:ghar_sewa/pages/tabs/bookings_tab.dart';
import 'package:ghar_sewa/pages/tabs/home_tab.dart';
import 'package:ghar_sewa/pages/tabs/profile_tab.dart';
import 'package:ghar_sewa/pages/tabs/saved_tab.dart';
import 'package:ghar_sewa/theme/app_theme.dart';
import 'package:ghar_sewa/widgets/dashboard_widgets.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final TextEditingController _searchController = TextEditingController();
  int _currentTabIndex = 0;
  String _selectedAddress = DummyData.defaultAddress;
  String? _selectedCategoryId;
  String _searchQuery = '';
  final Set<String> _savedProviderIds = <String>{};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _toggleSaved(String providerId) {
    setState(() {
      if (!_savedProviderIds.remove(providerId)) {
        _savedProviderIds.add(providerId);
        _showSnack('Provider saved.');
      } else {
        _showSnack('Provider removed.');
      }
    });
  }

  void _openBookingSheet(ServiceProvider provider) {
    showQuickBookingSheet(
      context: context,
      provider: provider,
      defaultAddress: _selectedAddress,
      onConfirm: () {
        _showSnack('Booking request noted for ${provider.name}.');
      },
    );
  }

  void _openAddressPicker() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.dotInactive,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Select Service Location',
                  style: AppTextStyles.headingMedium,
                ),
                const SizedBox(height: 12),
                for (final address in DummyData.serviceLocations)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      address == _selectedAddress
                          ? Icons.radio_button_checked_rounded
                          : Icons.radio_button_off_rounded,
                      color: address == _selectedAddress
                          ? AppColors.primaryDark
                          : AppColors.textHint,
                    ),
                    title: Text(
                      address,
                      style: const TextStyle(
                        fontFamily: AppFonts.openSans,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    onTap: () {
                      setState(() => _selectedAddress = address);
                      Navigator.of(sheetContext).pop();
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeTab(
        selectedAddress: _selectedAddress,
        selectedCategoryId: _selectedCategoryId,
        searchQuery: _searchQuery,
        searchController: _searchController,
        savedProviderIds: _savedProviderIds,
        onAddressTap: _openAddressPicker,
        onNotificationsTap: () =>
            _showSnack('No new notifications right now.'),
        onProfileTap: () => setState(() => _currentTabIndex = 3),
        onSearchChanged: (value) => setState(() => _searchQuery = value),
        onClearSearch: () {
          _searchController.clear();
          setState(() => _searchQuery = '');
        },
        onCategorySelected: (categoryId) {
          setState(() => _selectedCategoryId = categoryId);
        },
        onToggleSave: _toggleSaved,
        onBookProvider: _openBookingSheet,
        onUrgentCallTap: () =>
            _showSnack('Dispatch hotline: +977 01-5550199 (Kathmandu)'),
      ),
      const BookingsTab(),
      const SavedTab(),
      const ProfileTab(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: _currentTabIndex,
        children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.background,
          border: Border(
            top: BorderSide(color: AppColors.borderSubtle, width: 0.6),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: BottomNavigationBar(
            currentIndex: _currentTabIndex,
            onTap: (index) => setState(() => _currentTabIndex = index),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.calendar_today_outlined),
                activeIcon: Icon(Icons.calendar_today_rounded),
                label: 'Bookings',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bookmark_border_rounded),
                activeIcon: Icon(Icons.bookmark_rounded),
                label: 'Saved',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline_rounded),
                activeIcon: Icon(Icons.person_rounded),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
