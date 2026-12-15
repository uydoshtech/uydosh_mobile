import "package:get_it/get_it.dart";
import "package:uy_dosh/base/api/auth_token_repository.dart";
import "package:uy_dosh/base/state/gig_hub_feeds_refresh_notifier.dart";
import "package:uy_dosh/base/api/client/oauth_api_client.dart";
import "package:uy_dosh/base/api/client/public_api_client.dart";
import "package:uy_dosh/base/api/oauth_dio_configurator.dart";
import "package:uy_dosh/base/api/public_dio_configurator.dart";
import "package:uy_dosh/base/services/app_analytics_service.dart";
import "package:uy_dosh/base/services/app_badge_service.dart";
import "package:uy_dosh/base/services/description_dictation_service.dart";
import "package:uy_dosh/base/services/gemini_service.dart";
import "package:uy_dosh/base/services/yandex_geosuggest_service.dart";
import "package:uy_dosh/domain/services/admin_area_price_cache_service.dart";
import "package:uy_dosh/domain/services/admin_content_moderation_settings_service.dart";
import "package:uy_dosh/domain/services/admin_login_management_settings_service.dart";
import "package:uy_dosh/domain/services/admin_entity_ownership_service.dart";
import "package:uy_dosh/domain/services/admin_moderation_user_picker_service.dart";
import "package:uy_dosh/domain/services/admin_telegram_listing_groups_service.dart";
import "package:uy_dosh/domain/services/admin_telegram_mini_app_location_service.dart";
import "package:uy_dosh/domain/services/admin_telegram_sync_service.dart";
import "package:uy_dosh/domain/services/admin_user_search_alert_service.dart";
import "package:uy_dosh/domain/services/admin_user_service.dart";
import "package:uy_dosh/domain/services/amenity_service.dart";
import "package:uy_dosh/domain/services/auth_service.dart";
import "package:uy_dosh/domain/services/complaint_service.dart";
import "package:uy_dosh/domain/services/country_service.dart";
import "package:uy_dosh/domain/services/event_feed_service.dart";
import "package:uy_dosh/domain/services/favorite_service.dart";
import "package:uy_dosh/domain/services/follow_service.dart";
import "package:uy_dosh/domain/services/user_block_service.dart";
import "package:uy_dosh/domain/services/gamification_service.dart";
import "package:uy_dosh/domain/services/gig_service.dart";
import "package:uy_dosh/domain/services/listing_creation_analytics_service.dart";
import "package:uy_dosh/domain/services/gig_moderation_admin_service.dart";
import "package:uy_dosh/domain/services/listing_moderation_admin_service.dart";
import "package:uy_dosh/domain/services/listing_parser_review_admin_service.dart";
import "package:uy_dosh/domain/services/listing_group_service.dart";
import "package:uy_dosh/domain/services/listing_service.dart";
import "package:uy_dosh/domain/services/ai_search_service.dart";
import "package:uy_dosh/domain/services/location_service.dart";
import "package:uy_dosh/domain/services/messaging_service.dart";
import "package:uy_dosh/domain/services/admin_listing_conversations_service.dart";
import "package:uy_dosh/domain/services/otp_service.dart";
import "package:uy_dosh/domain/services/otp_service_impl.dart";
import "package:uy_dosh/domain/services/phone_auth_service.dart";
import "package:uy_dosh/domain/services/public_app_settings_service.dart";
import "package:uy_dosh/domain/services/push_notification_service.dart";
import "package:uy_dosh/domain/services/region_service.dart";
import "package:uy_dosh/domain/services/search_alert_service.dart";
import "package:uy_dosh/domain/services/search_analytics_service.dart";
import "package:uy_dosh/domain/services/subway_station_service.dart";
import "package:uy_dosh/domain/services/support_chat_service.dart";
import "package:uy_dosh/domain/services/telegram_bot_alerts_service.dart";
import "package:uy_dosh/domain/services/university_service.dart";
import "package:uy_dosh/domain/services/user_profile_service.dart";
import "package:uy_dosh/domain/services/user_price_display_currency_service.dart";
import "package:uy_dosh/domain/services/user_search_filters_service.dart";
import "package:uy_dosh/domain/services/hostel_service.dart";

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  getIt.registerLazySingleton<AppAnalyticsService>(AppAnalyticsService.new);
  getIt.registerLazySingleton<IAppBadgeService>(AppBadgeService.new);
  // Register services with meaningful names
  getIt.registerLazySingleton<IPublicDioConfigurator>(
    PublicDioConfigurator.new,
  );

  getIt.registerLazySingleton<IPublicApiClient>(
    () => PublicApiClient(configurator: getIt<IPublicDioConfigurator>()),
  );

  getIt.registerLazySingleton<IPublicAppSettingsService>(
    () => PublicAppSettingsService(getIt<IPublicApiClient>()),
  );

  getIt.registerLazySingleton<GeminiService>(
    () => GeminiService(
      publicApiClient: getIt<IPublicApiClient>(),
      oauthApiClient: getIt<IOAuthApiClient>(),
    ),
  );

  getIt.registerLazySingleton<YandexGeosuggestService>(
    () => YandexGeosuggestService(oauthApiClient: getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<DescriptionDictationService>(
    () => DescriptionDictationService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<ILocationService>(() => LocationService());

  getIt.registerLazySingleton<ISubwayStationService>(
    () => SubwayStationService(getIt<IPublicApiClient>()),
  );

  getIt.registerLazySingleton<IOAuthApiClient>(
    () => OAuthApiClient(
      configurator: OAuthDioConfigurator(tokenRepo: AuthTokenRepository()),
    ),
  );
  getIt.registerLazySingleton<IHostelService>(() => HostelService(getIt<IOAuthApiClient>()));

  getIt.registerLazySingleton<EventFeedService>(
    () => EventFeedService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IListingService>(
    () => ListingService(getIt<IPublicApiClient>(), getIt<IOAuthApiClient>()),
  );
  getIt.registerLazySingleton<IAiSearchService>(
    () => AiSearchService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IListingGroupService>(
    () => ListingGroupService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IFavoriteService>(
    () => FavoriteService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IFollowService>(
    () => FollowService(getIt<IOAuthApiClient>()),
  );
  getIt.registerLazySingleton<IUserBlockService>(
    () => UserBlockService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IUserProfileService>(
    () =>
        UserProfileService(getIt<IPublicApiClient>(), getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IUserSearchFiltersService>(
    () => UserSearchFiltersService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IUserPriceDisplayCurrencyService>(
    () => UserPriceDisplayCurrencyService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IAmenityService>(
    () => AmenityService(getIt<IPublicApiClient>()),
  );

  getIt.registerLazySingleton<IUniversityService>(() => UniversityService());

  getIt.registerLazySingleton<IRegionService>(() => RegionService());

  getIt.registerLazySingleton<ICountryService>(
    () => CountryService(getIt<IPublicApiClient>()),
  );

  getIt.registerLazySingleton<IAuthService>(
    () => AuthService(getIt<IPublicApiClient>(), getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<ITelegramBotAlertsService>(
    () => TelegramBotAlertsService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IOtpService>(
    () => OtpService(getIt<IPublicApiClient>()),
  );

  getIt.registerLazySingleton<IPhoneAuthService>(PhoneAuthService.new);

  getIt.registerLazySingleton<IMessagingService>(
    () => MessagingService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IAdminListingConversationsService>(
    () => AdminListingConversationsService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IComplaintService>(
    () => ComplaintService(getIt<IPublicApiClient>(), getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IAdminUserService>(
    () => AdminUserService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IAdminEntityOwnershipService>(
    () => AdminEntityOwnershipService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IAdminModerationUserPickerService>(
    () => AdminModerationUserPickerService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IAdminUserSearchAlertService>(
    () => AdminUserSearchAlertService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<ISearchAnalyticsService>(
    () => SearchAnalyticsService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<ISearchAlertService>(
    () => SearchAlertService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IAdminContentModerationSettingsService>(
    () => AdminContentModerationSettingsService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IAdminLoginManagementSettingsService>(
    () => AdminLoginManagementSettingsService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IAdminTelegramSyncService>(
    () => AdminTelegramSyncService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IAdminTelegramMiniAppLocationService>(
    () => AdminTelegramMiniAppLocationService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IAdminTelegramListingGroupsService>(
    () => AdminTelegramListingGroupsService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IAdminAreaPriceCacheService>(
    () => AdminAreaPriceCacheService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IListingCreationAnalyticsService>(
    () => ListingCreationAnalyticsService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IListingModerationAdminService>(
    () => ListingModerationAdminService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IListingParserReviewAdminService>(
    () => ListingParserReviewAdminService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IGigModerationAdminService>(
    () => GigModerationAdminService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IGamificationService>(
    () => GamificationService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<ISupportChatService>(
    () => SupportChatService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IPushNotificationService>(
    () => PushNotificationService(getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<IGigService>(
    () => GigService(getIt<IPublicApiClient>(), getIt<IOAuthApiClient>()),
  );

  getIt.registerLazySingleton<GigHubFeedsRefreshNotifier>(
    GigHubFeedsRefreshNotifier.new,
  );
}
