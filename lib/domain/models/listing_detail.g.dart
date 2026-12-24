// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListingDetail _$ListingDetailFromJson(
  Map<String, dynamic> json,
) => _ListingDetail(
  id: (json['id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
  authorUserId: (json['author_user_id'] as num?)?.toInt(),
  title: json['title'] as String,
  listingTypeId: (json['listing_type_id'] as num).toInt(),
  price: _listingDetailPriceFromJson(json['price']),
  minPrice: (json['min_price'] as num?)?.toInt(),
  maxPrice: (json['max_price'] as num?)?.toInt(),
  isActive: json['is_active'] as bool,
  createdAt: json['created_at'] as String,
  updatedAt: json['updated_at'] as String,
  user: UserDetail.fromJson(json['user'] as Map<String, dynamic>),
  listingType: ListingTypeDetail.fromJson(
    json['listing_type'] as Map<String, dynamic>,
  ),
  description: json['description'] as String?,
  cityId: (json['city_id'] as num?)?.toInt(),
  descriptionRu: json['description_ru'] as String?,
  descriptionEn: json['description_en'] as String?,
  descriptionUz: json['description_uz'] as String?,
  subwayStationId: (json['subway_station_id'] as num?)?.toInt(),
  subwayLineId: (json['subway_line_id'] as num?)?.toInt(),
  locationId: (json['location_id'] as num?)?.toInt(),
  gender: (json['gender'] as num?)?.toInt(),
  featuredAt: json['featured_at'] as String?,
  moveInDate: json['move_in_date'] as String?,
  privateRoom: json['private_room'] as bool?,
  hostResident: json['host_resident'] as bool?,
  pointCloudUrl: json['point_cloud_url'] as String?,
  roomScanGlbUrl: json['room_scan_glb_url'] as String?,
  texturedGlbUrl: json['textured_glb_url'] as String?,
  photogrammetryStatus: json['photogrammetry_status'] as String?,
  roomScanFloorLongM: (json['room_scan_floor_long_m'] as num?)?.toDouble(),
  roomScanFloorShortM: (json['room_scan_floor_short_m'] as num?)?.toDouble(),
  roomScanHeightM: (json['room_scan_height_m'] as num?)?.toDouble(),
  roomScanFloorAreaM2: (json['room_scan_floor_area_m2'] as num?)?.toDouble(),
  roomScanWorldPlusXBearingDeg:
      (json['room_scan_world_plus_x_bearing_deg'] as num?)?.toDouble(),
  roomScanNorthCorrectionDeg: (json['room_scan_north_correction_deg'] as num?)
      ?.toDouble(),
  roomScanFurnitureEdits:
      json['room_scan_furniture_edits'] as Map<String, dynamic>?,
  contactPhone: json['contact_phone'] as String?,
  contactTelegram: json['contact_telegram'] as String?,
  addressLatitude: numericStringToDouble(json['address_latitude']),
  addressLongitude: numericStringToDouble(json['address_longitude']),
  subwayStation: json['subway_station'] == null
      ? null
      : SubwayStationDetail.fromJson(
          json['subway_station'] as Map<String, dynamic>,
        ),
  searchSubwayStations: (json['search_subway_stations'] as List<dynamic>?)
      ?.map((e) => SubwayStationDetail.fromJson(e as Map<String, dynamic>))
      .toList(),
  location: json['location'] == null
      ? null
      : LocationDetail.fromJson(json['location'] as Map<String, dynamic>),
  searchLocations: (json['search_locations'] as List<dynamic>?)
      ?.map((e) => LocationDetail.fromJson(e as Map<String, dynamic>))
      .toList(),
  amenities: (json['amenities'] as List<dynamic>?)
      ?.map((e) => Amenity.fromJson(e as Map<String, dynamic>))
      .toList(),
  photos: (json['photos'] as List<dynamic>?)
      ?.map((e) => Photo.fromJson(e as Map<String, dynamic>))
      .toList(),
  areaPriceStats: json['area_price_stats'] == null
      ? null
      : AreaPriceStats.fromJson(
          json['area_price_stats'] as Map<String, dynamic>,
        ),
  nearbyStores: (json['nearby_stores'] as List<dynamic>?)
      ?.map((e) => ListingNearbyStore.fromJson(e as Map<String, dynamic>))
      .toList(),
  groupSizeTarget: (json['group_size_target'] as num?)?.toInt(),
  groupFormingStatus: json['group_forming_status'] as String?,
  groupCompatibilityReport: json['group_compatibility_report'] as String?,
  housingStatus: json['housing_status'] as String?,
  isImported: json['is_imported'] as bool?,
  locationRole: json['location_role'] as String?,
  rentTotal: _listingDetailNullableIntFromJson(json['rent_total']),
  priceBasis: json['price_basis'] as String?,
  reportedOccupantCount: _listingDetailNullableIntFromJson(
    json['reported_occupant_count'],
  ),
  availablePlaces: _listingDetailNullableIntFromJson(json['available_places']),
  searchArea: SearchArea.tryParse(json['search_area']),
);

Map<String, dynamic> _$ListingDetailToJson(
  _ListingDetail instance,
) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'author_user_id': instance.authorUserId,
  'title': instance.title,
  'listing_type_id': instance.listingTypeId,
  'price': instance.price,
  'min_price': instance.minPrice,
  'max_price': instance.maxPrice,
  'is_active': instance.isActive,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'user': instance.user,
  'listing_type': instance.listingType,
  'description': instance.description,
  'city_id': instance.cityId,
  'description_ru': instance.descriptionRu,
  'description_en': instance.descriptionEn,
  'description_uz': instance.descriptionUz,
  'subway_station_id': instance.subwayStationId,
  'subway_line_id': instance.subwayLineId,
  'location_id': instance.locationId,
  'gender': instance.gender,
  'featured_at': instance.featuredAt,
  'move_in_date': instance.moveInDate,
  'private_room': instance.privateRoom,
  'host_resident': instance.hostResident,
  'point_cloud_url': instance.pointCloudUrl,
  'room_scan_glb_url': instance.roomScanGlbUrl,
  'textured_glb_url': instance.texturedGlbUrl,
  'photogrammetry_status': instance.photogrammetryStatus,
  'room_scan_floor_long_m': instance.roomScanFloorLongM,
  'room_scan_floor_short_m': instance.roomScanFloorShortM,
  'room_scan_height_m': instance.roomScanHeightM,
  'room_scan_floor_area_m2': instance.roomScanFloorAreaM2,
  'room_scan_world_plus_x_bearing_deg': instance.roomScanWorldPlusXBearingDeg,
  'room_scan_north_correction_deg': instance.roomScanNorthCorrectionDeg,
  'room_scan_furniture_edits': instance.roomScanFurnitureEdits,
  'contact_phone': instance.contactPhone,
  'contact_telegram': instance.contactTelegram,
  'address_latitude': instance.addressLatitude,
  'address_longitude': instance.addressLongitude,
  'subway_station': instance.subwayStation,
  'search_subway_stations': instance.searchSubwayStations,
  'location': instance.location,
  'search_locations': instance.searchLocations,
  'amenities': instance.amenities,
  'photos': instance.photos,
  'area_price_stats': instance.areaPriceStats,
  'nearby_stores': instance.nearbyStores,
  'group_size_target': instance.groupSizeTarget,
  'group_forming_status': instance.groupFormingStatus,
  'group_compatibility_report': instance.groupCompatibilityReport,
  'housing_status': instance.housingStatus,
  'is_imported': instance.isImported,
  'location_role': instance.locationRole,
  'rent_total': instance.rentTotal,
  'price_basis': instance.priceBasis,
  'reported_occupant_count': instance.reportedOccupantCount,
  'available_places': instance.availablePlaces,
  'search_area': SearchArea.toJsonOrNull(instance.searchArea),
};

_UserDetail _$UserDetailFromJson(Map<String, dynamic> json) => _UserDetail(
  id: (json['id'] as num).toInt(),
  createdAt: json['created_at'] as String,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
);

Map<String, dynamic> _$UserDetailToJson(_UserDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt,
      'email': instance.email,
      'phone': instance.phone,
    };

_ListingTypeDetail _$ListingTypeDetailFromJson(Map<String, dynamic> json) =>
    _ListingTypeDetail(
      id: (json['id'] as num).toInt(),
      nameUz: json['name_uz'] as String,
      nameRu: json['name_ru'] as String,
      nameEn: json['name_en'] as String,
      code: json['code'] as String,
    );

Map<String, dynamic> _$ListingTypeDetailToJson(_ListingTypeDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_uz': instance.nameUz,
      'name_ru': instance.nameRu,
      'name_en': instance.nameEn,
      'code': instance.code,
    };

_SubwayStationDetail _$SubwayStationDetailFromJson(Map<String, dynamic> json) =>
    _SubwayStationDetail(
      id: (json['id'] as num).toInt(),
      nameUz: json['name_uz'] as String,
      nameRu: json['name_ru'] as String,
      nameEn: json['name_en'] as String,
      line: (json['line'] as num).toInt(),
    );

Map<String, dynamic> _$SubwayStationDetailToJson(
  _SubwayStationDetail instance,
) => <String, dynamic>{
  'id': instance.id,
  'name_uz': instance.nameUz,
  'name_ru': instance.nameRu,
  'name_en': instance.nameEn,
  'line': instance.line,
};

_LocationDetail _$LocationDetailFromJson(Map<String, dynamic> json) =>
    _LocationDetail(
      id: (json['id'] as num).toInt(),
      nameUz: json['name_uz'] as String,
      nameRu: json['name_ru'] as String,
      nameEn: json['name_en'] as String,
      shortNameUz: json['short_name_uz'] as String,
      shortNameRu: json['short_name_ru'] as String,
      shortNameEn: json['short_name_en'] as String,
    );

Map<String, dynamic> _$LocationDetailToJson(_LocationDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_uz': instance.nameUz,
      'name_ru': instance.nameRu,
      'name_en': instance.nameEn,
      'short_name_uz': instance.shortNameUz,
      'short_name_ru': instance.shortNameRu,
      'short_name_en': instance.shortNameEn,
    };

_AreaPriceStats _$AreaPriceStatsFromJson(Map<String, dynamic> json) =>
    _AreaPriceStats(
      subwayStation: json['subway_station'] == null
          ? null
          : AreaPriceBenchmark.fromJson(
              json['subway_station'] as Map<String, dynamic>,
            ),
      location: json['location'] == null
          ? null
          : AreaPriceBenchmark.fromJson(
              json['location'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$AreaPriceStatsToJson(_AreaPriceStats instance) =>
    <String, dynamic>{
      'subway_station': instance.subwayStation,
      'location': instance.location,
    };

_AreaPriceBenchmark _$AreaPriceBenchmarkFromJson(Map<String, dynamic> json) =>
    _AreaPriceBenchmark(
      mean: (json['mean'] as num).toInt(),
      median: (json['median'] as num).toInt(),
      sampleCount: (json['sample_count'] as num).toInt(),
    );

Map<String, dynamic> _$AreaPriceBenchmarkToJson(_AreaPriceBenchmark instance) =>
    <String, dynamic>{
      'mean': instance.mean,
      'median': instance.median,
      'sample_count': instance.sampleCount,
    };
