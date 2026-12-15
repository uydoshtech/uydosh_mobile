import "package:uy_dosh/domain/constants/listing_type_ids.dart";
import "package:uy_dosh/domain/models/listing.dart";
import "package:uy_dosh/domain/models/listing_detail.dart";

class ListingUtils {
  /// Returns true if the listing is featured (featured_at is not null)
  static bool isCurrentlyFeatured(Listing listing) {
    return listing.featuredAt != null;
  }

  /// Returns true if the listing detail is featured (featured_at is not null)
  static bool isCurrentlyFeaturedDetail(ListingDetail listingDetail) {
    return listingDetail.featuredAt != null;
  }

  /// Types 1 (room needed), 2 (roommate needed), and 3 (group forming) use preset
  /// hashtag titles on create-listing; same rule for read-only display.
  static bool usesPresetListingTitle(int listingTypeId) {
    return listingTypeId == ListingTypeIds.roomNeeded ||
        listingTypeId == ListingTypeIds.roommateNeeded ||
        listingTypeId == ListingTypeIds.groupForming;
  }

  /// L10n key for the preset title ([CreateListingScreen] rules).
  /// [gender]: 0 = anyone, 1 = male, 2 = female. Other values use the male title.
  static String presetListingTitleL10nKey({
    required int listingTypeId,
    int? gender,
  }) {
    final g = (gender == 0 || gender == 1 || gender == 2) ? gender! : 1;
    if (listingTypeId == ListingTypeIds.groupForming) {
      return "title_group_forming";
    }
    if (listingTypeId == 2) {
      if (g == 0) return "title_any_roommate";
      return g == 2 ? "title_female_roommate" : "title_male_roommate";
    }
    return g == 2 ? "title_female_room" : "title_male_room";
  }
}
