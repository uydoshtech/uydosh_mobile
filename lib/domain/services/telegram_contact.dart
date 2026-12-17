import "dart:async";
import "dart:math";
import "package:flutter/foundation.dart";
import "package:uy_dosh/base/api/client/oauth_api_client.dart";
import "package:uy_dosh/base/injection/injection.dart";
import "package:uy_dosh/base/services/app_analytics_service.dart";
import "package:uy_dosh/base/util/environment_util.dart";

String _eventId() {
  final random = Random.secure();
  final bytes = List.generate(16, (_) => random.nextInt(256));
  bytes[6] = (bytes[6] & 15) | 64;
  bytes[8] = (bytes[8] & 63) | 128;
  final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, "0")).join();
  return [
    hex.substring(0, 8),
    hex.substring(8, 12),
    hex.substring(12, 16),
    hex.substring(16, 20),
    hex.substring(20),
  ].join("-");
}

Future<void> trackTelegramContact(int listingId, int ownerId) async {
  final platform = kIsWeb
      ? "web"
      : switch (defaultTargetPlatform) {
          TargetPlatform.iOS => "ios",
          TargetPlatform.android => "android",
          _ => "other",
        };
  final eventId = _eventId();
  unawaited(
    getIt<AppAnalyticsService>()
        .logTelegramContact(listingId, ownerId, platform)
        .catchError((Object _) {}),
  );
  final client = getIt<IOAuthApiClient>().dio;
  for (var attempt = 0; attempt < 2; attempt++) {
    try {
      await client.post<dynamic>(
        "${EnvironmentUtil.basePath}/listings/$listingId/telegram-click",
        data: {"eventId": eventId, "platform": platform},
      );
      return;
    } catch (_) {
      if (attempt == 0) await Future<void>.delayed(const Duration(seconds: 1));
    }
  }
}
