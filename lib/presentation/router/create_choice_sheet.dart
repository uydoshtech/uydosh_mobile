import "package:flutter/material.dart";
import "package:uy_dosh/base/constants/app_config.dart";
import "package:uy_dosh/base/injection/injection.dart";
import "package:uy_dosh/base/localization/l10n.dart";
import "package:uy_dosh/base/services/app_analytics_service.dart";
import "package:uy_dosh/domain/constants/listing_type_ids.dart";
import "package:uy_dosh/base/utils/gig_navigation.dart";
import "package:uy_dosh/base/utils/haptic_feedback_utils.dart";
import "package:uy_dosh/base/utils/listing_navigation.dart";
import "package:uy_dosh/presentation/router/main_navigation_widgets.dart";
import "package:uy_dosh/presentation/screens/gig/publish_gig_screen.dart"
    show GigPublishMode;
import "package:uy_dosh/presentation/widgets/common/glass_bottom_sheet_surface.dart";
import "package:uy_dosh/presentation/widgets/common/swipe_dismissible_sheet.dart";

/// Shared chooser for the bottom-bar "+" create action.
Future<void> showCreateChoiceSheet(BuildContext context) {
  return showAppBottomSheet<void>(
    context: context,
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      final bottomInset = MediaQuery.paddingOf(sheetContext).bottom;
      return GlassBottomSheetSurface(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        child: Material(
          type: MaterialType.transparency,
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 16, 20, bottomInset + 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.onSurface.withValues(
                        alpha: 0.18,
                      ),
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Text(
                    L10n.get("create_choice_title"),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                CreateChoiceTile(
                  emoji: "👥",
                  iconColor: const Color(0xFFFF9800),
                  title: L10n.get("create_choice_housing_group"),
                  subtitle: L10n.get("create_choice_housing_group_subtitle"),
                  onTap: () {
                    HapticFeedbackUtils.impact();
                    Navigator.of(sheetContext).pop();
                    if (!context.mounted) return;
                    getIt<AppAnalyticsService>().logHousingGroupCreationStarted();
                    showHousingAvailabilitySheet(context);
                  },
                ),
                const SizedBox(height: 12),
                CreateChoiceTile(
                  emoji: "🏠",
                  iconColor: const Color(0xFF0F766E),
                  title: L10n.get("create_choice_apartment_rent"),
                  subtitle: L10n.get("create_choice_apartment_rent_subtitle"),
                  onTap: () {
                    HapticFeedbackUtils.impact();
                    Navigator.of(sheetContext).pop();
                    if (!context.mounted) return;
                    context.pushCreateListing(
                      listingTypeId: ListingTypeIds.apartmentRent,
                    );
                  },
                ),
                if (AppConfig.servicesFeatureEnabled) ...[
                  const SizedBox(height: 12),
                  CreateChoiceTile(
                    emoji: "🛠",
                    iconColor: const Color(0xFFC6D8C2),
                    title: L10n.get("create_choice_service"),
                    subtitle: L10n.get("create_choice_service_subtitle"),
                    onTap: () {
                      HapticFeedbackUtils.impact();
                      Navigator.of(sheetContext).pop();
                      if (!context.mounted) return;
                      context.pushPublishGig(
                        initialMode: GigPublishMode.service,
                      );
                    },
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    },
  );
}

Future<void> showHousingAvailabilitySheet(BuildContext context) {
  return showAppBottomSheet<void>(
    context: context,
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      final bottomInset = MediaQuery.paddingOf(sheetContext).bottom;
      return GlassBottomSheetSurface(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        child: Material(
          type: MaterialType.transparency,
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 16, 20, bottomInset + 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Text(
                    L10n.get("housing_availability_question"),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                CreateChoiceTile(
                  emoji: "🟠",
                  iconColor: const Color(0xFFFF9800),
                  title: L10n.get("housing_with_apartment"),
                  subtitle: L10n.get("housing_with_apartment_subtitle"),
                  onTap: () {
                    HapticFeedbackUtils.impact();
                    Navigator.of(sheetContext).pop();
                    getIt<AppAnalyticsService>().logHousingAvailabilitySelected(
                      housingStatus: "with_apartment",
                    );
                    if (!context.mounted) return;
                    context.pushCreateListing(
                      listingTypeId: ListingTypeIds.roommateNeeded,
                    );
                  },
                ),
                const SizedBox(height: 12),
                CreateChoiceTile(
                  emoji: "🟢",
                  iconColor: const Color(0xFF22C55E),
                  title: L10n.get("housing_without_apartment"),
                  subtitle: L10n.get("housing_without_apartment_subtitle"),
                  onTap: () {
                    HapticFeedbackUtils.impact();
                    Navigator.of(sheetContext).pop();
                    getIt<AppAnalyticsService>().logHousingAvailabilitySelected(
                      housingStatus: "without_apartment",
                    );
                    if (!context.mounted) return;
                    context.pushCreateListing(
                      listingTypeId: ListingTypeIds.groupForming,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
