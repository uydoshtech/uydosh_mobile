import "package:dio/dio.dart";
import "package:uy_dosh/base/api/client/json_encodable.dart";
import "package:uy_dosh/base/api/client/oauth_api_client.dart";
import "package:uy_dosh/base/localization/l10n.dart";
import "package:uy_dosh/domain/models/city_event.dart";

class EventFeedException implements Exception {
  const EventFeedException(this.statusCode);
  final int? statusCode;
  bool get unavailable => statusCode == 503;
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
      throw EventFeedException(error.response?.statusCode);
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
      throw EventFeedException(error.response?.statusCode);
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
      throw EventFeedException(error.response?.statusCode);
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
      throw EventFeedException(error.response?.statusCode);
    }
  }
}
