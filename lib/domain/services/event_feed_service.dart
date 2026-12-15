import "package:dio/dio.dart";
import "package:uy_dosh/base/api/client/json_encodable.dart";
import "package:uy_dosh/base/api/client/oauth_api_client.dart";
import "package:uy_dosh/base/localization/l10n.dart";
import "package:uy_dosh/domain/models/city_event.dart";

class EventFeedException implements Exception {
  const EventFeedException(this.statusCode, [this.serverMessage]);
  final int? statusCode;
  final String? serverMessage;
  bool get unavailable => statusCode == 503;
}

EventFeedException _eventError(DioException error) {
  final data = error.response?.data;
  final message = data is Map && data["error"] is String
      ? data["error"] as String
      : null;
  return EventFeedException(error.response?.statusCode, message);
}

String eventFeedMessage(EventFeedException error) {
  final message = error.serverMessage ?? "";
  if (message.contains("future")) return L10n.get("events_date_invalid");
  if (message.contains("five")) return L10n.get("events_limit");
  if (message.contains("No places")) return L10n.get("events_full");
  if (message.contains("closed") || message.contains("removed")) {
    return L10n.get("events_closed");
  }
  if (message.contains("declined")) return L10n.get("events_rejected");
  if (message.contains("Capacity")) return L10n.get("events_capacity_low");
  if (message.contains("reload")) return L10n.get("events_stale");
  return L10n.get("events_error");
}

class _JsonBody implements IJsonEncodable {
  const _JsonBody(this.body);
  final Map<String, dynamic> body;
  @override
  dynamic toJson() => body;
}

class EventFeedService {
  EventFeedService(this._client);

  final IOAuthApiClient _client;

  Future<CityEventPage> list({
    String? category,
    int offset = 0,
    int limit = 20,
  }) async {
    try {
      return await _client.get(
        "/events",
        CityEventPage.fromJson,
        queryParameters: {
          if (category != null && category.isNotEmpty) "category": category,
          "offset": "$offset",
          "limit": "$limit",
          "language": L10n.currentLanguage,
        },
      );
    } on DioException catch (error) {
      throw _eventError(error);
    }
  }

  Future<CityEvent> detail(CityEvent event) async {
    final communityId = event.communityId;
    final path = communityId == null
        ? "/events/${event.id}"
        : "/community-events/$communityId";
    try {
      return await _client.get(path, (json) {
        final map = json is Map
            ? Map<String, dynamic>.from(json)
            : <String, dynamic>{};
        if (communityId != null) {
          map["id"] = "community:$communityId";
          map["source_kind"] = "community";
        }
        return CityEvent.fromJson(map);
      }, queryParameters: {"language": L10n.currentLanguage});
    } on DioException catch (error) {
      throw _eventError(error);
    }
  }

  Future<CityEvent> setGoing(CityEvent event, bool going) async {
    try {
      final result = await _client.post<Map<String, dynamic>, _JsonBody>(
        "/events/${event.id}/going",
        (json) => json is Map
            ? Map<String, dynamic>.from(json)
            : <String, dynamic>{},
        data: _JsonBody({"going": going}),
      );
      return event.copyWith(
        viewerGoing: result["going"] == true,
        goingCount: result["going_count"] is num
            ? (result["going_count"] as num).toInt()
            : event.goingCount,
      );
    } on DioException catch (error) {
      throw _eventError(error);
    }
  }

  /// Ask the organizer to approve a place at a gathering.
  Future<String> joinGathering(String communityId) async {
    try {
      final result = await _client.post<Map<String, dynamic>, _JsonBody>(
        "/community-events/$communityId/join",
        (json) => json is Map
            ? Map<String, dynamic>.from(json)
            : <String, dynamic>{},
        data: const _JsonBody({}),
      );
      return (result["status"] as String?) ?? "pending";
    } on DioException catch (error) {
      throw _eventError(error);
    }
  }

  Future<String> createGathering(Map<String, dynamic> body) async {
    try {
      final result = await _client.post<Map<String, dynamic>, _JsonBody>(
        "/community-events",
        (json) => json is Map
            ? Map<String, dynamic>.from(json)
            : <String, dynamic>{},
        data: _JsonBody(body),
      );
      return "${result["id"]}";
    } on DioException catch (error) {
      throw _eventError(error);
    }
  }

  Future<void> updateGathering(String id, Map<String, dynamic> body) async {
    try {
      await _client.post<Map<String, dynamic>, _JsonBody>(
        "/community-events/$id",
        (json) => json is Map
            ? Map<String, dynamic>.from(json)
            : <String, dynamic>{},
        data: _JsonBody(body),
      );
    } on DioException catch (error) {
      throw _eventError(error);
    }
  }

  Future<void> uploadGatheringCover(String id, String imageData) async {
    try {
      await _client.post<dynamic, _JsonBody>(
        "/community-events/$id/photo",
        (json) => json,
        data: _JsonBody({"imageData": imageData}),
      );
    } on DioException catch (error) {
      throw _eventError(error);
    }
  }

  Future<void> decideGathering(String id, int userId, String decision) async {
    try {
      await _client.post<Map<String, dynamic>, _JsonBody>(
        "/community-events/$id/requests/$userId",
        (json) => json is Map
            ? Map<String, dynamic>.from(json)
            : <String, dynamic>{},
        data: _JsonBody({"decision": decision}),
      );
    } on DioException catch (error) {
      throw _eventError(error);
    }
  }

  Future<void> leaveGathering(String id) async {
    try {
      await _client.post<Map<String, dynamic>, _JsonBody>(
        "/community-events/$id/leave",
        (json) => json is Map
            ? Map<String, dynamic>.from(json)
            : <String, dynamic>{},
        data: const _JsonBody({}),
      );
    } on DioException catch (error) {
      throw _eventError(error);
    }
  }

  Future<void> withdrawGathering(String id, int revision) async {
    try {
      await _client.post<Map<String, dynamic>, _JsonBody>(
        "/community-events/$id/withdraw",
        (json) => json is Map
            ? Map<String, dynamic>.from(json)
            : <String, dynamic>{},
        data: _JsonBody({"expected_revision": revision}),
      );
    } on DioException catch (error) {
      throw _eventError(error);
    }
  }
}
