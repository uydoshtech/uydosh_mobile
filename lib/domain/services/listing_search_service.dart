import "package:uy_dosh/base/api/client/oauth_api_client.dart";
import "package:uy_dosh/base/api/client/public_api_client.dart";
import "package:uy_dosh/base/cache/metro_cache.dart";
import "package:uy_dosh/base/state/search_filters_state.dart";
import "package:uy_dosh/domain/constants/listing_type_ids.dart";
import "package:uy_dosh/base/logger/logger.dart";
import "package:uy_dosh/base/services/session_manager.dart";
import "package:uy_dosh/base/util/environment_util.dart";
import "package:uy_dosh/domain/models/listing.dart";
import "package:uy_dosh/domain/models/listing_map_pin_data.dart";
import "package:uy_dosh/domain/models/pageable_response.dart";
import "package:uy_dosh/domain/search/listing_browse_constants.dart";
import "package:uy_dosh/presentation/widgets/language_switcher.dart";

void _applyHousingGroupStatusQueryParam(
  Map<String, dynamic> queryParams, {
  List<int>? listingTypeIds,
}) {
  if (listingTypeIds == null) return;
  final ids = listingTypeIds.toSet();
  if (!ids.contains(ListingTypeIds.roommateNeeded) ||
      !ids.contains(ListingTypeIds.groupForming)) {
    return;
  }
  final status = SearchFiltersState().housingStatus;
  if (status == "with_apartment" || status == "without_apartment") {
    queryParams["housingStatus"] = status;
  }
}

void _applyListingTypeQueryParams(
  Map<String, dynamic> queryParams, {
  int? listingTypeId,
  List<int>? listingTypeIds,
}) {
  if (listingTypeIds != null && listingTypeIds.isNotEmpty) {
    queryParams["listingTypeIds"] = listingTypeIds.join(",");
  } else if (listingTypeId != null && listingTypeId > 0) {
    queryParams["listingTypeId"] = listingTypeId;
  }
}

/// `priceSortOrder` is `'asc'`/`'desc'`; the backend also needs `sortBy`
/// (only `'price'` is supported today — see `listingController.ts`).
void _applyPriceSortQueryParams(
  Map<String, dynamic> queryParams, {
  String? priceSortOrder,
}) {
  if (priceSortOrder != "asc" && priceSortOrder != "desc") return;
  queryParams["sortBy"] = "price";
  queryParams["sortOrder"] = priceSortOrder;
}

abstract class IListingSearchService {
  Future<PageableResponse<Listing>> getListings({
    int page = 1,
    int limit = 10,
    bool isActive = true,
    String? language,
    int? listingTypeId,
    List<int>? listingTypeIds,
    int? locationId,
    int? subwayStationId,
    List<int>? subwayStationIds,
    int? subwayLineId,
    int? gender,
    double? minPrice,
    double? maxPrice,
    int createdWithinDays = listingBrowseCreatedWithinDays,
  });

  Future<List<Listing>> getListingsByLocation(
    int locationId, {
    int page = 1,
    int limit = 10,
    String? language,
    int createdWithinDays = listingBrowseCreatedWithinDays,
  });

  Future<PageableResponse<Listing>> searchListings({
    int page = 1,
    int limit = 10,
    bool isActive = true,
    String? language,
    int? listingTypeId,
    List<int>? listingTypeIds,
    int? locationId,

    /// Multi-district filter (matches ANY); takes priority over [locationId].
    List<int>? locationIds,
    int? subwayStationId,
    List<int>? subwayStationIds,
    int? subwayLineId,
    int? gender,
    double? minPrice,
    double? maxPrice,
    bool? privateRoom,
    bool? withPhoto,
    bool? has3dTour,
    String? priceSortOrder,
    int createdWithinDays = listingBrowseCreatedWithinDays,
    List<int>? excludeUserIds,
  });

  Future<PageableResponse<ListingMapPinData>> searchMapListings({
    int page = 1,
    int limit = 10,
    bool isActive = true,
    String? language,
    int? listingTypeId,
    List<int>? listingTypeIds,
    int? locationId,
    int? subwayStationId,
    List<int>? subwayStationIds,
    int? subwayLineId,
    int? gender,
    double? minPrice,
    double? maxPrice,
    bool? privateRoom,
    bool? withPhoto,
    bool? has3dTour,
    int createdWithinDays = listingBrowseCreatedWithinDays,
    List<int>? excludeUserIds,
  });

  Future<PageableResponse<Listing>> getUserListings({
    int page = 1,
    int limit = 10,
    String? language,
  });

  Future<PageableResponse<Listing>> getListingsByUserId({
    required int userId,
    int page = 1,
    int limit = 10,
    String? language,
  });

}

class ListingSearchService implements IListingSearchService {
  ListingSearchService(IPublicApiClient apiClient, this._oauthApiClient);

  final IOAuthApiClient _oauthApiClient;

  List<dynamic> _extractListingsData(dynamic response) {
    if (response is Map<String, dynamic>) {
      if (response["content"] != null) {
        return response["content"] as List<dynamic>;
      }
      if (response["listings"] != null) {
        return response["listings"] as List<dynamic>;
      }
      if (response["data"] != null) {
        return response["data"] as List<dynamic>;
      }
    }
    return <dynamic>[];
  }

  PageableResponse<Listing> _toPageableResponse(
    Map<String, dynamic> response,
    List<Listing> listings,
    int page,
    int limit,
  ) =>
      PageableResponse<Listing>(
        data: listings,
        total: response["total"] as int? ?? listings.length,
        page: response["page"] as int? ?? page,
        limit: response["limit"] as int? ?? limit,
        totalPages: response["totalPages"] as int? ?? 1,
      );

  List<dynamic> _extractMapPinsData(dynamic response) {
    if (response is Map<String, dynamic>) {
      if (response["pins"] != null) {
        return response["pins"] as List<dynamic>;
      }
    }
    return <dynamic>[];
  }

  PageableResponse<ListingMapPinData> _toMapPinPageableResponse(
    Map<String, dynamic> response,
    List<ListingMapPinData> pins,
    int page,
    int limit,
  ) =>
      PageableResponse<ListingMapPinData>(
        data: pins,
        total: response["total"] as int? ?? pins.length,
        page: response["page"] as int? ?? page,
        limit: response["limit"] as int? ?? limit,
        totalPages: response["totalPages"] as int? ?? 1,
      );

  Map<String, dynamic> _buildListingSearchQueryParams({
    required int page,
    required int limit,
    required bool isActive,
    required String language,
    int createdWithinDays = listingBrowseCreatedWithinDays,
    int? listingTypeId,
    List<int>? listingTypeIds,
    int? locationId,
    int? subwayStationId,
    List<int>? subwayStationIds,
    int? subwayLineId,
    int? gender,
    double? minPrice,
    double? maxPrice,
    bool? privateRoom,
    bool? withPhoto,
    bool? has3dTour,
    List<int>? excludeUserIds,
  }) {
    final queryParams = <String, dynamic>{
      "page": page,
      "limit": limit,
      "isActive": isActive,
      "language": language,
    };
    if (createdWithinDays > 0) {
      queryParams["createdWithinDays"] = createdWithinDays;
    }
    _applyListingTypeQueryParams(
      queryParams,
      listingTypeId: listingTypeId,
      listingTypeIds: listingTypeIds,
    );
    _applyHousingGroupStatusQueryParam(
      queryParams,
      listingTypeIds: listingTypeIds,
    );
    if (locationId != null && locationId > 0) {
      queryParams["locationId"] = locationId;
    }

    final finalStationIds = <int>[];
    if (subwayStationId != null && subwayStationId > 0) {
      finalStationIds.add(subwayStationId);
    }
    if (subwayStationIds != null && subwayStationIds.isNotEmpty) {
      finalStationIds.addAll(subwayStationIds);
    }
    if (finalStationIds.isNotEmpty) {
      final expandedStationIds =
          MetroCache.expandWithTransferStations(finalStationIds);
      if (expandedStationIds.length == 1) {
        queryParams["subwayStationId"] = expandedStationIds.first;
      } else {
        queryParams["subwayStationIds"] = expandedStationIds.join(",");
      }
    }
    if (subwayLineId != null && subwayLineId > 0) {
      queryParams["subwayLineId"] = subwayLineId;
    }
    if (gender != null && gender > 0) queryParams["gender"] = gender;
    if (minPrice != null) queryParams["minPrice"] = minPrice;
    if (maxPrice != null) queryParams["maxPrice"] = maxPrice;
    if (privateRoom != null) queryParams["privateRoom"] = privateRoom;
    if (withPhoto != null) queryParams["withPhoto"] = withPhoto;
    if (has3dTour != null) queryParams["has3dTour"] = has3dTour;
    if (excludeUserIds != null && excludeUserIds.isNotEmpty) {
      queryParams["excludeUserIds"] = excludeUserIds.join(",");
    }
    return queryParams;
  }

  @override
  Future<PageableResponse<Listing>> getListings({
    int page = 1,
    int limit = 10,
    bool isActive = true,
    String? language,
    int? listingTypeId,
    List<int>? listingTypeIds,
    int? locationId,
    int? subwayStationId,
    List<int>? subwayStationIds,
    int? subwayLineId,
    int? gender,
    double? minPrice,
    double? maxPrice,
    int createdWithinDays = listingBrowseCreatedWithinDays,
  }) async {
    final currentLanguage = language ?? LanguageState().currentLanguage;

    try {
      final queryParams = <String, dynamic>{
        "page": page,
        "limit": limit,
        "isActive": isActive,
        "language": currentLanguage,
      };
      if (createdWithinDays > 0) {
        queryParams["createdWithinDays"] = createdWithinDays;
      }
      _applyListingTypeQueryParams(
        queryParams,
        listingTypeId: listingTypeId,
        listingTypeIds: listingTypeIds,
      );
      _applyHousingGroupStatusQueryParam(
        queryParams,
        listingTypeIds: listingTypeIds,
      );
      if (locationId != null && locationId > 0) {
        queryParams["locationId"] = locationId;
      }

      final finalStationIds = <int>[];
      if (subwayStationId != null && subwayStationId > 0) {
        finalStationIds.add(subwayStationId);
      }
      if (subwayStationIds != null && subwayStationIds.isNotEmpty) {
        finalStationIds.addAll(subwayStationIds);
      }
      if (finalStationIds.isNotEmpty) {
        final expandedStationIds =
            MetroCache.expandWithTransferStations(finalStationIds);
        if (expandedStationIds.length == 1) {
          queryParams["subwayStationId"] = expandedStationIds.first;
        } else {
          queryParams["subwayStationIds"] = expandedStationIds.join(",");
        }
        logger.d("\x1B[36m=== TRANSFER STATION EXPANSION DEBUG ===");
        logger.d("Original station IDs: $finalStationIds");
        logger.d("Expanded with transfer stations: $expandedStationIds");
        logger.d("===============================================\x1B[0m");
      }
      if (subwayLineId != null && subwayLineId > 0) {
        queryParams["subwayLineId"] = subwayLineId;
      }
      if (gender != null && gender > 0) queryParams["gender"] = gender;
      if (minPrice != null) queryParams["minPrice"] = minPrice;
      if (maxPrice != null) queryParams["maxPrice"] = maxPrice;

      logger.d("\x1B[32m=== LISTINGS API REQUEST DEBUG ===");
      logger.d("URL: /listings");
      logger.d("Query Parameters: $queryParams");
      logger.d("=====================================\x1B[0m");

      // Use OAuth client so auth token is sent when logged in (enables saving user searches)
      final response = await _oauthApiClient.get<Map<String, dynamic>>(
        "/listings",
        (json) => json,
        basePath: EnvironmentUtil.basePath,
        queryParameters: queryParams,
      );

      final listingsData = _extractListingsData(response);
      final listings = listingsData
          .map((item) => Listing.fromJson(item as Map<String, dynamic>))
          .toList();

      return _toPageableResponse(response, listings, page, limit);
    } catch (e) {
      logger.d("Error fetching listings: $e");
      rethrow;
    }
  }

  @override
  Future<List<Listing>> getListingsByLocation(
    int locationId, {
    int page = 1,
    int limit = 10,
    String? language,
    int createdWithinDays = listingBrowseCreatedWithinDays,
  }) async {
    final currentLanguage = language ?? LanguageState().currentLanguage;

    try {
      // Use OAuth client so auth token is sent when logged in (enables saving user searches)
      final response = await _oauthApiClient.get<Map<String, dynamic>>(
        "/listings?locationId=$locationId&page=$page&limit=$limit&language=$currentLanguage&createdWithinDays=$createdWithinDays",
        (json) => json,
        basePath: EnvironmentUtil.basePath,
      );

      final listingsData = _extractListingsData(response);
      return listingsData
          .map((item) => Listing.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      logger.d("Error fetching listings by location: $e");
      rethrow;
    }
  }

  @override
  Future<PageableResponse<Listing>> searchListings({
    int page = 1,
    int limit = 10,
    bool isActive = true,
    String? language,
    int? listingTypeId,
    List<int>? listingTypeIds,
    int? locationId,
    List<int>? locationIds,
    int? subwayStationId,
    List<int>? subwayStationIds,
    int? subwayLineId,
    int? gender,
    double? minPrice,
    double? maxPrice,
    bool? privateRoom,
    bool? withPhoto,
    bool? has3dTour,
    String? priceSortOrder,
    int createdWithinDays = listingBrowseCreatedWithinDays,
    List<int>? excludeUserIds,
  }) async {
    final currentLanguage = language ?? LanguageState().currentLanguage;

    try {
      final queryParams = <String, dynamic>{
        "page": page,
        "limit": limit,
        "isActive": isActive,
        "language": currentLanguage,
      };
      if (createdWithinDays > 0) {
        queryParams["createdWithinDays"] = createdWithinDays;
      }
      _applyListingTypeQueryParams(
        queryParams,
        listingTypeId: listingTypeId,
        listingTypeIds: listingTypeIds,
      );
      _applyHousingGroupStatusQueryParam(
        queryParams,
        listingTypeIds: listingTypeIds,
      );
      final finalLocationIds =
          (locationIds ?? const <int>[]).where((id) => id > 0).toList();
      if (finalLocationIds.length > 1) {
        queryParams["locationIds"] = finalLocationIds.join(",");
      } else if (finalLocationIds.length == 1) {
        queryParams["locationId"] = finalLocationIds.first;
      } else if (locationId != null && locationId > 0) {
        queryParams["locationId"] = locationId;
      }

      final finalStationIds = <int>[];
      if (subwayStationId != null && subwayStationId > 0) {
        finalStationIds.add(subwayStationId);
      }
      if (subwayStationIds != null && subwayStationIds.isNotEmpty) {
        finalStationIds.addAll(subwayStationIds);
      }
      if (finalStationIds.isNotEmpty) {
        final expandedStationIds =
            MetroCache.expandWithTransferStations(finalStationIds);
        if (expandedStationIds.length == 1) {
          queryParams["subwayStationId"] = expandedStationIds.first;
        } else {
          queryParams["subwayStationIds"] = expandedStationIds.join(",");
        }
        logger.d("\x1B[36m=== TRANSFER STATION EXPANSION DEBUG ===");
        logger.d("Original station IDs: $finalStationIds");
        logger.d("Expanded with transfer stations: $expandedStationIds");
        logger.d("===============================================\x1B[0m");
      }
      if (subwayLineId != null && subwayLineId > 0) {
        queryParams["subwayLineId"] = subwayLineId;
      }
      if (gender != null && gender > 0) queryParams["gender"] = gender;
      if (minPrice != null) queryParams["minPrice"] = minPrice;
      if (maxPrice != null) queryParams["maxPrice"] = maxPrice;
      if (privateRoom != null) queryParams["privateRoom"] = privateRoom;
      if (withPhoto != null) queryParams["withPhoto"] = withPhoto;
      if (has3dTour != null) queryParams["has3dTour"] = has3dTour;
      _applyPriceSortQueryParams(queryParams, priceSortOrder: priceSortOrder);
      if (excludeUserIds != null && excludeUserIds.isNotEmpty) {
        queryParams["excludeUserIds"] = excludeUserIds.join(",");
      }

      logger.d("\x1B[33m=== SEARCH LISTINGS API REQUEST DEBUG ===");
      logger.d("URL: /listings/search");
      logger.d("Query Parameters: $queryParams");
      logger.d("===============================================\x1B[0m");

      // Use OAuth client so auth token is sent when logged in (enables saving user searches)
      final response = await _oauthApiClient.get<Map<String, dynamic>>(
        "/listings/search",
        (json) => json,
        basePath: EnvironmentUtil.basePath,
        queryParameters: queryParams,
      );

      final listingsData = _extractListingsData(response);
      final listings = listingsData
          .map((item) => Listing.fromJson(item as Map<String, dynamic>))
          .toList();

      return _toPageableResponse(response, listings, page, limit);
    } catch (e) {
      logger.d("Error searching listings: $e");
      rethrow;
    }
  }

  @override
  Future<PageableResponse<ListingMapPinData>> searchMapListings({
    int page = 1,
    int limit = 10,
    bool isActive = true,
    String? language,
    int? listingTypeId,
    List<int>? listingTypeIds,
    int? locationId,
    int? subwayStationId,
    List<int>? subwayStationIds,
    int? subwayLineId,
    int? gender,
    double? minPrice,
    double? maxPrice,
    bool? privateRoom,
    bool? withPhoto,
    bool? has3dTour,
    int createdWithinDays = listingBrowseCreatedWithinDays,
    List<int>? excludeUserIds,
  }) async {
    final currentLanguage = language ?? LanguageState().currentLanguage;

    try {
      final queryParams = _buildListingSearchQueryParams(
        page: page,
        limit: limit,
        isActive: isActive,
        language: currentLanguage,
        createdWithinDays: createdWithinDays,
        listingTypeId: listingTypeId,
        listingTypeIds: listingTypeIds,
        locationId: locationId,
        subwayStationId: subwayStationId,
        subwayStationIds: subwayStationIds,
        subwayLineId: subwayLineId,
        gender: gender,
        minPrice: minPrice,
        maxPrice: maxPrice,
        privateRoom: privateRoom,
        withPhoto: withPhoto,
        has3dTour: has3dTour,
        excludeUserIds: excludeUserIds,
      );

      final response = await _oauthApiClient.get<Map<String, dynamic>>(
        "/listings/map",
        (json) => json,
        basePath: EnvironmentUtil.basePath,
        queryParameters: queryParams,
      );

      final pinsData = _extractMapPinsData(response);
      final pins = pinsData
          .map((item) => ListingMapPinData.fromJson(item as Map<String, dynamic>))
          .toList();

      return _toMapPinPageableResponse(response, pins, page, limit);
    } catch (e) {
      logger.d("Error searching map listings: $e");
      rethrow;
    }
  }

  @override
  Future<PageableResponse<Listing>> getUserListings({
    int page = 1,
    int limit = 10,
    String? language,
  }) async {
    final currentLanguage = language ?? LanguageState().currentLanguage;

    try {
      final userId = await SessionManager.getUserId();
      if (userId == null) {
        throw Exception("User not authenticated. Please log in first.");
      }

      final queryParams = <String, dynamic>{
        "page": page,
        "limit": limit,
        "language": currentLanguage,
      };

      logger.d("\x1B[32m=== USER LISTINGS API REQUEST DEBUG ===");
      logger.d("URL: /listings/user/$userId");
      logger.d("Query Parameters: $queryParams");
      logger.d("==========================================\x1B[0m");

      final response = await _oauthApiClient.get<dynamic>(
        "/listings/user/$userId",
        (json) => json,
        basePath: EnvironmentUtil.basePath,
        queryParameters: queryParams,
      );

      List<dynamic> listingsData;
      if (response is List) {
        listingsData = response;
      } else if (response is Map<String, dynamic>) {
        listingsData = _extractListingsData(response);
      } else {
        listingsData = <dynamic>[];
      }

      final listings = listingsData
          .map((item) => Listing.fromJson(item as Map<String, dynamic>))
          .toList();

      return PageableResponse<Listing>(
        data: listings,
        total: listings.length,
        page: page,
        limit: limit,
        totalPages: 1,
      );
    } catch (e) {
      logger.d("Error fetching user listings: $e");
      rethrow;
    }
  }

  @override
  Future<PageableResponse<Listing>> getListingsByUserId({
    required int userId,
    int page = 1,
    int limit = 10,
    String? language,
  }) async {
    final currentLanguage = language ?? LanguageState().currentLanguage;

    try {
      final queryParams = <String, dynamic>{
        "page": page,
        "limit": limit,
        "language": currentLanguage,
      };

      final response = await _oauthApiClient.get<dynamic>(
        "/listings/user/$userId",
        (json) => json,
        basePath: EnvironmentUtil.basePath,
        queryParameters: queryParams,
      );

      List<dynamic> listingsData;
      if (response is List) {
        listingsData = response;
      } else if (response is Map<String, dynamic>) {
        listingsData = _extractListingsData(response);
      } else {
        listingsData = <dynamic>[];
      }

      final listings = listingsData
          .map((item) => Listing.fromJson(item as Map<String, dynamic>))
          .toList();

      return PageableResponse<Listing>(
        data: listings,
        total: listings.length,
        page: page,
        limit: limit,
        totalPages: 1,
      );
    } catch (e) {
      logger.d("Error fetching listings for user $userId: $e");
      rethrow;
    }
  }

}
