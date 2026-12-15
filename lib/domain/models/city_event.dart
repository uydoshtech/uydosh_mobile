const cityEventCategories = [
  "general_events",
  "tech_and_startups",
  "board_games_and_social",
  "outdoor_and_travel",
  "cinema_and_entertainment",
  "education_and_volunteering",
  "sports_and_fitness",
  "nightlife_and_parties",
];

/// One person waiting on or accepted to a gathering.
class GatheringRequest {
  const GatheringRequest({
    required this.userId,
    required this.status,
    required this.name,
    this.avatarUrl,
    this.telegramUsername,
  });

  final int userId;
  final String status;
  final String name;
  final String? avatarUrl;
  final String? telegramUsername;

  static GatheringRequest? tryParse(Map<String, dynamic> json) {
    final id = json["user_id"];
    if (id is! num) return null;
    return GatheringRequest(
      userId: id.toInt(),
      status: (json["status"] as String?) ?? "pending",
      name: _cityEventText(json["name"]) ?? "",
      avatarUrl: _cityEventText(json["avatar_url"]),
      telegramUsername: _cityEventText(json["telegram_username"]),
    );
  }
}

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
    this.isOwner = false,
    this.canManage = false,
    this.canDelete = false,
    this.myStatus,
    this.capacity,
    this.revision,
    this.privateLocation,
    this.ownerName,
    this.status,
    this.conversationId,
    this.requests = const [],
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
  final bool isOwner;
  final bool canManage;
  final bool canDelete;
  final String? myStatus;
  final int? capacity;
  final int? revision;
  final String? privateLocation;
  final String? ownerName;
  final String? status;
  final int? conversationId;
  final List<GatheringRequest> requests;

  bool get isCommunity => sourceKind == "community" || id.startsWith("community:");

  bool get gatheringOpen {
    if (status != null && status != "published") return false;
    final start = startsAt;
    return start == null || start.isAfter(DateTime.now());
  }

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
      isOwner: isOwner,
      canManage: canManage,
      canDelete: canDelete,
      myStatus: myStatus,
      capacity: capacity,
      revision: revision,
      privateLocation: privateLocation,
      ownerName: ownerName,
      status: status,
      conversationId: conversationId,
      requests: requests,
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
      isOwner: json["is_owner"] == true,
      canManage: json["can_manage"] == true,
      canDelete: json["can_delete"] == true,
      myStatus: _text(json["my_status"]),
      capacity: json["capacity"] is num ? (json["capacity"] as num).toInt() : null,
      revision: json["revision"] is num ? (json["revision"] as num).toInt() : null,
      privateLocation: _text(json["private_location"]),
      ownerName: _text(json["owner_name"]),
      status: _text(json["status"]),
      conversationId: json["conversation_id"] is num
          ? (json["conversation_id"] as num).toInt()
          : null,
      requests: json["requests"] is List
          ? (json["requests"] as List)
              .whereType<Map>()
              .map((row) => GatheringRequest.tryParse(Map<String, dynamic>.from(row)))
              .whereType<GatheringRequest>()
              .toList()
          : const [],
    );
  }

  static String? _text(Object? value) => _cityEventText(value);
}

String? _cityEventText(Object? value) {
  if (value is! String) return null;
  final trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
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
