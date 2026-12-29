import 'package:material_ui/material_ui.dart';
import 'package:ghar_sewa/data/dummy_data.dart';
import 'package:ghar_sewa/models/dashboard_models.dart';
import 'package:ghar_sewa/theme/app_theme.dart';
import 'package:ghar_sewa/widgets/dashboard_widgets.dart';
import 'package:ghar_sewa/widgets/gharsewa_components.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({
    super.key,
    required this.selectedAddress,
    required this.selectedCategoryId,
    required this.searchQuery,
    required this.searchController,
    required this.savedProviderIds,
    required this.onAddressTap,
    required this.onNotificationsTap,
    required this.onProfileTap,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onCategorySelected,
    required this.onToggleSave,
    required this.onBookProvider,
    required this.onUrgentCallTap,
  });

  final String selectedAddress;
  final String? selectedCategoryId;
  final String searchQuery;
  final TextEditingController searchController;
  final Set<String> savedProviderIds;
  final VoidCallback onAddressTap;
  final VoidCallback onNotificationsTap;
  final VoidCallback onProfileTap;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final ValueChanged<String?> onCategorySelected;
  final ValueChanged<String> onToggleSave;
  final ValueChanged<ServiceProvider> onBookProvider;
  final VoidCallback onUrgentCallTap;

  List<ServiceProvider> get _filteredProviders {
    final normalized = searchQuery.trim().toLowerCase();
    return DummyData.providers.where((provider) {
      final matchesCategory =
          selectedCategoryId == null ||
          provider.categoryId == selectedCategoryId;
      final matchesQuery =
          normalized.isEmpty ||
          provider.name.toLowerCase().contains(normalized) ||
          provider.role.toLowerCase().contains(normalized) ||
          provider.location.toLowerCase().contains(normalized) ||
          provider.categoryId.toLowerCase().contains(normalized);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final providers = _filteredProviders;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TopDashboardHeader(
              city: DummyData.city,
              onNotificationsTap: onNotificationsTap,
              onProfileTap: onProfileTap,
            ),
            const SizedBox(height: 18),
            _GreetingRow(
              firstName: DummyData.greetingName,
              address: selectedAddress,
              onAddressTap: onAddressTap,
            ),
            const SizedBox(height: 16),
            _SearchBar(
              controller: searchController,
              hasQuery: searchQuery.isNotEmpty,
              onChanged: onSearchChanged,
              onClear: onClearSearch,
            ),
            const SizedBox(height: 18),
            const GharSewaAssuranceBanner(
              tinted: true,
              icon: Icons.verified_user_rounded,
              title: 'GharSewa Assured',
              subtitle: '100% Verified technicians with service warranty',
            ),
            const SizedBox(height: 24),
            SectionHeader(
              title: 'Service Categories',
              actionLabel: selectedCategoryId != null ? 'Clear filter' : 'View all',
              onActionTap: () => onCategorySelected(null),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: DummyData.categories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                mainAxisExtent: 108,
              ),
              itemBuilder: (context, index) {
                final category = DummyData.categories[index];
                final isSelected =
                    selectedCategoryId == category.id ||
                    (selectedCategoryId == null && index == 0);
                return ServiceCategoryCard(
                  category: category,
                  isSelected: isSelected,
                  onTap: () {
                    if (selectedCategoryId == category.id) {
                      onCategorySelected(null);
                    } else {
                      onCategorySelected(category.id);
                    }
                  },
                );
              },
            ),
            const SizedBox(height: 24),
            SectionHeader(
              title: 'Nearby Approved Providers',
              subtitle: 'Expert pros ready to visit in Kathmandu Valley',
              actionLabel: 'Explore',
              onActionTap: () => onCategorySelected(null),
            ),
            const SizedBox(height: 12),
            if (providers.isEmpty)
              _EmptySearchState(
                onReset: () {
                  onClearSearch();
                  onCategorySelected(null);
                },
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: providers.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final provider = providers[index];
                  return ProviderCard(
                    provider: provider,
                    isSaved: savedProviderIds.contains(provider.id),
                    onToggleSave: () => onToggleSave(provider.id),
                    onBookNow: () => onBookProvider(provider),
                  );
                },
              ),
            const SizedBox(height: 20),
            _UrgentDispatchCard(onCallTap: onUrgentCallTap),
          ],
        ),
      ),
    );
  }
}

class _TopDashboardHeader extends StatelessWidget {
  const _TopDashboardHeader({
    required this.city,
    required this.onNotificationsTap,
    required this.onProfileTap,
  });

  final String city;
  final VoidCallback onNotificationsTap;
  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const GharSewaLogo(size: 38, borderRadius: 11),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Home',
                style: TextStyle(
                  fontFamily: AppFonts.jost,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  height: 1.15,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 13,
                    color: AppColors.textMuted,
                  ),
                  const SizedBox(width: 3),
                  Flexible(
                    child: Text(
                      city,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: AppFonts.openSans,
                        fontSize: 11.5,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Material(
          color: AppColors.surfaceSoft,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: onNotificationsTap,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: 40,
              height: 40,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(
                    Icons.notifications_none_rounded,
                    size: 21,
                    color: AppColors.textPrimary,
                  ),
                  Positioned(
                    right: 9,
                    top: 9,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.primaryDark,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.background,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Material(
          color: AppColors.primaryDark,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: onProfileTap,
            customBorder: const CircleBorder(),
            child: const SizedBox(
              width: 36,
              height: 36,
              child: Icon(
                Icons.person_outline_rounded,
                size: 19,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _GreetingRow extends StatelessWidget {
  const _GreetingRow({
    required this.firstName,
    required this.address,
    required this.onAddressTap,
  });

  final String firstName;
  final String address;
  final VoidCallback onAddressTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hello, $firstName',
          style: AppTextStyles.headingLarge,
        ),
        const SizedBox(height: 4),
        InkWell(
          onTap: onAddressTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.location_on_rounded,
                  size: 15,
                  color: AppColors.primaryDark,
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    address,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: AppFonts.openSans,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
                const SizedBox(width: 2),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 18,
                  color: AppColors.textMuted,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({
    required this.controller,
    required this.hasQuery,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final bool hasQuery;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.borderSubtle.withValues(alpha: 0.7),
          width: 0.9,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(
          fontFamily: AppFonts.openSans,
          fontSize: 14,
          color: AppColors.textPrimary,
        ),
        decoration: InputDecoration(
          hintText: 'Find a service (e.g. plumber, electrician)',
          hintStyle: const TextStyle(
            fontFamily: AppFonts.openSans,
            fontSize: 13.5,
            color: AppColors.textHint,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            size: 21,
            color: AppColors.textSecondary,
          ),
          suffixIcon: hasQuery
              ? IconButton(
                  tooltip: 'Clear search',
                  onPressed: onClear,
                  icon: const Icon(
                    Icons.close_rounded,
                    size: 19,
                    color: AppColors.textSecondary,
                  ),
                )
              : const Icon(
                  Icons.mic_none_rounded,
                  size: 21,
                  color: AppColors.textSecondary,
                ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
        ),
      ),
    );
  }
}

class _UrgentDispatchCard extends StatelessWidget {
  const _UrgentDispatchCard({required this.onCallTap});

  final VoidCallback onCallTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.borderSubtle.withValues(alpha: 0.65),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.call_rounded,
              size: 19,
              color: Colors.red.shade700,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Urgent Service Dispatch?',
                  style: TextStyle(
                    fontFamily: AppFonts.jost,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 1),
                Text(
                  'Direct phone support across Kathmandu',
                  style: TextStyle(
                    fontFamily: AppFonts.openSans,
                    fontSize: 12,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          OutlinedButton(
            onPressed: onCallTap,
            style: OutlinedButton.styleFrom(
              backgroundColor: AppColors.surface,
              foregroundColor: AppColors.textPrimary,
              side: const BorderSide(color: AppColors.borderSubtle),
              minimumSize: const Size(64, 36),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Call',
              style: TextStyle(
                fontFamily: AppFonts.jost,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptySearchState extends StatelessWidget {
  const _EmptySearchState({required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: AppColors.primarySoft,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_off_rounded,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'No matching providers found',
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(height: 4),
          const Text(
            'Try clearing your search or selecting another category.',
            textAlign: TextAlign.center,
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: onReset,
            child: const Text('Show all providers'),
          ),
        ],
      ),
    );
  }
}
