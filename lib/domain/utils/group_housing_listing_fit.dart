import "package:uy_dosh/domain/models/listing.dart";
import "package:uy_dosh/domain/models/listing_detail.dart";
import "package:uy_dosh/domain/models/listing_group.dart";
import "package:uy_dosh/domain/utils/group_housing_budget_fit.dart";
import "package:uy_dosh/presentation/widgets/price_range_badge.dart";

enum GroupHousingLocationFit {
  matches,
  different,
  unknown,
}

class GroupHousingListingFit {
  const GroupHousingListingFit({
    required this.budget,
    required this.location,
    this.groupSize,
    this.perPersonPriceMid,
  });

  final GroupHousingBudgetFit budget;
  final GroupHousingLocationFit location;
  final int? groupSize;
  final int? perPersonPriceMid;

  factory GroupHousingListingFit.evaluate({
    required ListingDetail groupListing,
    required Listing housingListing,
    GroupSearchPrefs? groupSearchPrefs,
  }) {
    final groupSize = groupListing.groupContext?.groupSizeTarget ??
        groupListing.groupSizeTarget;
    final budget = GroupHousingBudgetFitHelper.evaluateListing(
      groupListing: groupListing,
      housingListing: housingListing,
    );
    final location = _evaluateLocation(
      groupListing: groupListing,
      housingListing: housingListing,
      prefs: groupSearchPrefs,
    );
    final perPersonPriceMid = _resolvePerPersonPriceMid(
      groupSize: groupSize,
      housingListing: housingListing,
    );

    return GroupHousingListingFit(
      budget: budget,
      location: location,
      groupSize: groupSize,
      perPersonPriceMid: perPersonPriceMid,
    );
  }

  static int? _resolvePerPersonPriceMid({
    required int? groupSize,
    required Listing housingListing,
  }) {
    if (groupSize == null || groupSize < 1 ||
        GroupHousingBudgetFitHelper.hasUnknownShare(housingListing.priceBasis)) {
      return null;
    }

    final housingBounds = PriceRangeHelper.resolveListingDisplayBounds(
      storedPrice: housingListing.price,
      listingTypeCode: GroupHousingBudgetFitHelper.typeOf(housingListing),
      minPrice: housingListing.minPrice,
      maxPrice: housingListing.maxPrice,
    );
    final housingMid = housingBounds.max > housingBounds.min
        ? ((housingBounds.min + housingBounds.max) / 2).round()
        : housingBounds.max;
    if (housingMid <= 0) return null;

    final divisor = GroupHousingBudgetFitHelper.divisor(
      size: groupSize,
      type: GroupHousingBudgetFitHelper.typeOf(housingListing),
      basis: housingListing.priceBasis,
    );
    return (housingMid / divisor).round();
  }

  static GroupHousingLocationFit _evaluateLocation({
    required ListingDetail groupListing,
    required Listing housingListing,
    GroupSearchPrefs? prefs,
  }) {
    // Shared group preferences win when present: a listing matches if it falls
    // in ANY of the chosen districts or ANY of the selected stations.
    final prefStations = prefs?.subwayStationIds ?? const <int>[];
    final prefLocations =
        (prefs?.locationIds ?? const <int>[]).where((id) => id > 0).toList();
    if (prefStations.isNotEmpty || prefLocations.isNotEmpty) {
      if (prefLocations.isNotEmpty && housingListing.locationId != null) {
        if (prefLocations.contains(housingListing.locationId)) {
          return GroupHousingLocationFit.matches;
        }
      }
      if (prefStations.isNotEmpty && housingListing.subwayStationId != null) {
        return prefStations.contains(housingListing.subwayStationId)
            ? GroupHousingLocationFit.matches
            : GroupHousingLocationFit.different;
      }
      if (prefLocations.isNotEmpty && housingListing.locationId != null) {
        return GroupHousingLocationFit.different;
      }
      return GroupHousingLocationFit.unknown;
    }

    final groupLoc = groupListing.locationId;
    final groupStation = groupListing.subwayStationId;
    final groupLine = groupListing.subwayLineId;

    if (groupLoc != null && housingListing.locationId != null) {
      return groupLoc == housingListing.locationId
          ? GroupHousingLocationFit.matches
          : GroupHousingLocationFit.different;
    }
    if (groupStation != null && housingListing.subwayStationId != null) {
      return groupStation == housingListing.subwayStationId
          ? GroupHousingLocationFit.matches
          : GroupHousingLocationFit.different;
    }
    if (groupLine != null && housingListing.subwayLineId != null) {
      return groupLine == housingListing.subwayLineId
          ? GroupHousingLocationFit.matches
          : GroupHousingLocationFit.different;
    }
    return GroupHousingLocationFit.unknown;
  }

  String? formatPerPersonPriceLabel() {
    final mid = perPersonPriceMid;
    if (mid == null || mid <= 0) return null;
    return PriceRangeHelper.formatListingPriceRangeWithCurrencyMarker(mid, mid);
  }
}
