/// Circle a group without an apartment is willing to live inside.
///
/// Radius is kilometres, from 1 to 10. A university pins the center; the
/// radius around that campus is still chosen by the author.
class SearchArea {
  const SearchArea({
    required this.latitude,
    required this.longitude,
    required this.radiusKm,
    this.universityId,
    this.universityName,
  });

  /// Center of Tashkent, used until the author taps the map.
  static const tashkent = SearchArea(
    latitude: 41.31139,
    longitude: 69.27972,
    radiusKm: 5,
  );

  final double latitude;
  final double longitude;
  final double radiusKm;
  final int? universityId;
  final String? universityName;

  bool get isUniversity => universityId != null && universityId! > 0;

  SearchArea copyWith({
    double? latitude,
    double? longitude,
    double? radiusKm,
    int? universityId,
    String? universityName,
    bool clearUniversity = false,
  }) {
    return SearchArea(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      radiusKm: radiusKm ?? this.radiusKm,
      universityId: clearUniversity ? null : (universityId ?? this.universityId),
      universityName:
          clearUniversity ? null : (universityName ?? this.universityName),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "latitude": latitude,
      "longitude": longitude,
      "radiusKm": radiusKm,
      if (isUniversity) "universityId": universityId,
      if (isUniversity && universityName != null) "universityName": universityName,
    };
  }

  static SearchArea? tryParse(Object? value) {
    if (value is! Map) return null;
    final latitude = _asDouble(value["latitude"]);
    final longitude = _asDouble(value["longitude"]);
    final radiusKm = _asDouble(value["radiusKm"] ?? value["radius_km"]);
    if (latitude == null || longitude == null || radiusKm == null) return null;
    if (latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180 ||
        radiusKm < 1 ||
        radiusKm > 10) {
      return null;
    }
    final universityId = _asInt(value["universityId"] ?? value["university_id"]);
    final name = value["universityName"] ?? value["university_name"];
    return SearchArea(
      latitude: latitude,
      longitude: longitude,
      radiusKm: radiusKm,
      universityId: universityId != null && universityId > 0 ? universityId : null,
      universityName: name is String && name.isNotEmpty ? name : null,
    );
  }

  static Object? toJsonOrNull(SearchArea? area) => area?.toJson();

  static double? _asDouble(Object? value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value.trim());
    return null;
  }

  static int? _asInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value.trim());
    return null;
  }
}
