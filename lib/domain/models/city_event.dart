/// One row of the public events feed. City Radar ids are numeric.
/// A gathering published by a person uses `community:<id>`.
class CityEvent {
  const CityEvent({
    required this.id,
    required this.title,
    required this.category,
    required this.sourceKind,
    this.startsAt,
    this.endsAt,
    this.venue,
    this.priceAmount,
    this.priceCurrency,
    this.photoUrl,
    this.registrationUrl,
    this.sourceUrl,
    this.description,
    this.goingCount = 0,
    this.viewerGoing = false,
    this.spotsLeft,
    this.announcementStatus,
  });

  final String id;
  final String title;
  final String category;
  final String sourceKind;
  final DateTime? startsAt;
  final DateTime? endsAt;
  final String? venue;
  final num? priceAmount;
  final String? priceCurrency;
  final String? photoUrl;
  final String? registrationUrl;
  final String? sourceUrl;
  final String? description;
  final int goingCount;
  final bool viewerGoing;
  final int? spotsLeft;
  final String? announcementStatus;

  bool get isCommunity => sourceKind == "community" || id.startsWith("community:");

  String? get communityId {
    if (!id.startsWith("community:")) return null;
    final raw = id.substring("community:".length);
    return raw.isEmpty ? null : raw;
  }

  CityEvent copyWith({
    int? goingCount,
    bool? viewerGoing,
  }) {
    return CityEvent(
      id: id,
      title: title,
      category: category,
      sourceKind: sourceKind,
      startsAt: startsAt,
      endsAt: endsAt,
      venue: venue,
      priceAmount: priceAmount,
      priceCurrency: priceCurrency,
      photoUrl: photoUrl,
      registrationUrl: registrationUrl,
      sourceUrl: sourceUrl,
      description: description,
      goingCount: goingCount ?? this.goingCount,
      viewerGoing: viewerGoing ?? this.viewerGoing,
      spotsLeft: spotsLeft,
      announcementStatus: announcementStatus,
    );
  }

  static CityEvent fromJson(Map<String, dynamic> json) {
    final price = json["price"];
    num? amount;
    String? currency;
    if (price is Map) {
      final raw = price["amount"];
      if (raw is num) amount = raw;
      final code = price["currency"];
      if (code is String) currency = code;
    }
    return CityEvent(
      id: "${json["id"]}",
      title: (json["title"] as String?)?.trim().isNotEmpty == true
          ? (json["title"] as String).trim()
          : "",
      category: (json["category"] as String?) ?? "general_events",
      sourceKind: (json["source_kind"] as String?) ?? "telegram",
      startsAt: DateTime.tryParse("${json["starts_at"] ?? ""}"),
      endsAt: DateTime.tryParse("${json["ends_at"] ?? ""}"),
      venue: _text(json["venue"]),
      priceAmount: amount,
      priceCurrency: currency,
      photoUrl: _text(json["photo_url"]),
      registrationUrl: _text(json["registration_url"]),
      sourceUrl: _text(json["source_url"]),
      description: _text(json["description"]),
      goingCount: json["going_count"] is num ? (json["going_count"] as num).toInt() : 0,
      viewerGoing: json["viewer_going"] == true,
      spotsLeft: json["spots_left"] is num ? (json["spots_left"] as num).toInt() : null,
      announcementStatus: _text(json["announcement_status"]),
    );
  }

  static String? _text(Object? value) {
    if (value is! String) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}

class CityEventPage {
  const CityEventPage({required this.events, this.nextOffset});

  final List<CityEvent> events;
  final int? nextOffset;

  static CityEventPage fromJson(dynamic json) {
    final map = json is Map ? json : const {};
    final rows = map["events"];
    final next = map["next_offset"];
    return CityEventPage(
      events: rows is List
          ? rows
              .whereType<Map>()
              .map((row) => CityEvent.fromJson(Map<String, dynamic>.from(row)))
              .where((event) => event.title.isNotEmpty)
              .toList()
          : const [],
      nextOffset: next is num ? next.toInt() : null,
    );
  }
}
