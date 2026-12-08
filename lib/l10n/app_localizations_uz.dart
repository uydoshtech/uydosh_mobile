// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get home => 'E\'lonlar';

  @override
  String get favorites => 'Sevimlilar';

  @override
  String get add_to_favorites => 'Sevimlilariga qöşiş';

  @override
  String get added_to_favorites => 'Sevimlilariga qöşildi';

  @override
  String get removed_from_favorites => 'Sevimlilardan öçirildi';

  @override
  String get remove_from_favorites => 'Sevimlilardan öçiriş';

  @override
  String get edit => 'Tahrirlaş';

  @override
  String get share => 'Ulaşiş';

  @override
  String get complain => 'Şikoyat qiliş';

  @override
  String get sign_in => 'Kiriş';

  @override
  String get location => 'Tuman';

  @override
  String get create_listing => 'Yaratiş';

  @override
  String get profile => 'Profil';

  @override
  String get role_tenant => 'Ijaraçi';

  @override
  String get role_landlord => 'Ijaraga beruvçi';

  @override
  String get role_manager => 'Menejer';

  @override
  String get role_moderator => 'Moderator';

  @override
  String get role_admin => 'Administrator';

  @override
  String get role_service_provider => 'Xizmat körsatuvçi';

  @override
  String get role_service_requester => 'Xizmatga ehtiyoji bor';

  @override
  String get profile_completion => 'Profil töldirilişi';

  @override
  String get profile_completion_hint =>
      'Profil töliq bölsa, mosliklar aniqroq va qöşniçilik qulayroq böladi.';

  @override
  String get complete_profile_prompt_title => 'Profilni töldiring';

  @override
  String get complete_profile_prompt_body =>
      'Turmuş tarzi böyiça xohişlarni qöşing, mosliklar yaxşilanadi.';

  @override
  String complete_profile_prompt_more(String count) {
    return '+ yana $count';
  }

  @override
  String get complete_profile_prompt_cta => 'Hozir töldiriş';

  @override
  String get complete_profile_prompt_later => 'Keyinroq';

  @override
  String get group_join_requires_profile =>
      'Bu guruhga qöşilişdan oldin profilingizni töldiring.';

  @override
  String get compatibility_title => 'Siz bilan moslik:';

  @override
  String compatibility_match_percentage(String percent) {
    return 'Moslik: $percent%';
  }

  @override
  String get compatibility_match_placeholder => 'Moslik: —';

  @override
  String get compatibility_calculating => 'Moslik hisoblanmoqda...';

  @override
  String get compatibility_sign_in => 'Moslikni köriş uçun tizimga kiring';

  @override
  String get na => 'N/A';

  @override
  String get compatibility_matches => 'Mos keladigan xususiyatlar:';

  @override
  String get compatibility_differences => 'Ehtimoliy farqlar:';

  @override
  String get compatibility_critical_differences => 'Muhim farqlar:';

  @override
  String compatibility_based_on_preferences(String scored, String total) {
    return '$total ta afzallikdan $scored tasiga asoslangan';
  }

  @override
  String get vs => 'vs';

  @override
  String get name => 'Ism yoki taxallus';

  @override
  String get im_from => 'Men:';

  @override
  String get welcome => 'Salom';

  @override
  String get user => 'Foydalanuvçi';

  @override
  String get welcome_title => 'UyDosh ga xuş kelibsiz';

  @override
  String get welcome_subtitle => 'Mukammal xonadon yoki turar joy toping';

  @override
  String get splash_subtitle => 'KELING BIRGA YAŞAYMIZ!';

  @override
  String get search_results => 'Qidiruv natijalari';

  @override
  String get close => 'Yopiş';

  @override
  String get cancel => 'Bekor qiliş';

  @override
  String get done => 'Tayyor';

  @override
  String get about_uy_dosh => 'UyDosh haqida';

  @override
  String get privacy_policy_title => 'Maxfiylik siyosati';

  @override
  String get privacy_policy_body =>
      'Maxfiylik siyosatini bu yerda öqing:\nhttps://uydoshtech.github.io/privacy-policy.html';

  @override
  String get user_license_agreement_title =>
      'Foydalanuvçi litsenziya şartnomasi';

  @override
  String get loading => 'Yuklanmoqda';

  @override
  String get loading_listings => 'E\'lonlar yuklanmoqda...';

  @override
  String get loading_listing_details => 'E\'lon tafsilotlari yuklanmoqda...';

  @override
  String get loading_universities => 'Universitetlar yuklanmoqda...';

  @override
  String get loading_regions => 'Tumanlar yuklanmoqda...';

  @override
  String get loading_map => 'Xarita yuklanmoqda...';

  @override
  String get map_web_preview => 'Veb köriniş';

  @override
  String metro_station_walk_area_label(int minutes) {
    return '$minutes daqiqa piyoda hududi';
  }

  @override
  String map_walk_radius_button_label(int minutes) {
    return '$minutes daq.';
  }

  @override
  String map_walk_radius_button_tooltip(int minutes) {
    return 'Yuriş radiusi: $minutes daqiqa';
  }

  @override
  String get open_map_view => 'Xaritani oçiş';

  @override
  String get open_feed_view => 'Lentani oçiş';

  @override
  String get choose_filters => 'Iltimos, filtr tanlang';

  @override
  String get map_location_prompt_title => 'Joylaşuvimni körsatiş';

  @override
  String get map_location_prompt_action => 'Joylaşuvdan foydalaniş';

  @override
  String get map_update_my_location => 'Joylaşuvimni yangilaş';

  @override
  String get permission_location_title => 'E\'lonlarni xaritada köring';

  @override
  String get permission_location_body =>
      'UyDosh xarita tajribasini oçişi va yaqin e\'lonlarga nisbatan qayerda ekaningizni körsatişi uçun joylaşuvga ruxsat bering.';

  @override
  String get permission_location_cta => 'Davom etiş';

  @override
  String get permission_location_denied_body =>
      'Joylaşuvga kiriş Sozlamalarda öçirilgan. Xaritani yoqiş uçun Sozlamalarni oçing.';

  @override
  String get show_district_layer => 'Tumanlar qatlamini körsatiş';

  @override
  String get hide_district_layer => 'Tumanlar qatlamini yaşiriş';

  @override
  String get show_metro_stations_layer => 'Metro bekatlarini körsatiş';

  @override
  String get hide_metro_stations_layer => 'Metro bekatlarini yaşiriş';

  @override
  String get metro_layer_select_line => 'Metro liniyasini tanlaş';

  @override
  String get metro_layer_off => 'Metro bekatlari yöq';

  @override
  String get metro_layer_all_stations => 'Barça metro bekatlari';

  @override
  String get metro_line_1 => '1-liniya';

  @override
  String get metro_line_2 => '2-liniya';

  @override
  String get metro_line_3 => '3-liniya';

  @override
  String get metro_line_4 => '4-liniya';

  @override
  String get show_universities_layer => 'Universitetlarni körsatiş';

  @override
  String get hide_universities_layer => 'Universitetlarni yaşiriş';

  @override
  String get switch_to_dark_map => 'Xaritani qoronği rejimga ötkaziş';

  @override
  String get switch_to_light_map => 'Xaritani yoruğ rejimga ötkaziş';

  @override
  String get show_grocery_stores_layer => 'Oziq-ovqat dökonlarini körsatiş';

  @override
  String get hide_grocery_stores_layer => 'Oziq-ovqat dökonlarini yaşiriş';

  @override
  String get show_bus_stops_layer => 'Avtobus bekatlarini körsatiş';

  @override
  String get hide_bus_stops_layer => 'Avtobus bekatlarini yaşiriş';

  @override
  String get error => 'Xatolik';

  @override
  String get error_loading_listing_details =>
      'E\'lon tafsilotlarini yuklaşda xatolik';

  @override
  String get error_listing_not_loaded => 'E\'lon hali yuklanmagan';

  @override
  String get error_listing_still_loading => 'E\'lon hali yuklanmoqda';

  @override
  String get error_sharing_listing =>
      'E\'loni ulaşib bölmadi. Qayta urinib köring.';

  @override
  String get error_loading_profile => 'Profildi yuklaş imkoni yöq';

  @override
  String get error_internet_connection => 'Internet aloqangizni tekşiring';

  @override
  String get error_resource_conflict =>
      'Siz bu e\'lon haqida allaqaçon şikoyat qilgansiz.';

  @override
  String get conversations => 'Xabarlar';

  @override
  String get messages => 'Xabarlar';

  @override
  String get chat => 'Çat';

  @override
  String chat_with(String name) {
    return '$name bilan çat';
  }

  @override
  String get profile_interlocutor => 'Suhbatdoş profili';

  @override
  String get view_listing => 'E\'lonni köriş';

  @override
  String get view_group => 'Guruhni köriş';

  @override
  String get menu_messages => 'Xabarlar';

  @override
  String get notifications_alerts_explainer =>
      'Bu yerda sizning ogohlantirişlaringiz.\nMos uy-joy yoki qöşni paydo bölişi bilanoq — sizga puş-bildirişnoma yuboramiz.';

  @override
  String get notifications_alerts_explainer_enabled =>
      'Bildirişnomalar yoqilgan.\n\nBu yerda sizning ogohlantirişlaringiz. Mos uy-joy yoki qöşni paydo bölişi bilanoq — sizga puş-bildirişnoma yuboramiz.';

  @override
  String get notifications_open_settings => 'Sozlamalarni oçiş';

  @override
  String get type_message => 'Xabar yozing...';

  @override
  String get conversation_created => 'Suhbat boşlandi';

  @override
  String get conversation_failed => 'Suhbat boşlanmadi';

  @override
  String get no_conversations => 'Hali suhbatlar yöq';

  @override
  String get no_messages => 'Hali xabarlar yöq';

  @override
  String get no_messages_description =>
      'Siz hali e\'lonlaringiz haqida xabar olmadingiz';

  @override
  String get error_not_authenticated =>
      'Suhbatni boşlaş uçun tizimga kiring';

  @override
  String get error_cannot_message_self => 'Özingizga xabar yubora olmaysiz';

  @override
  String get start_conversation_from_listing =>
      'Xabar almaşişni boşlaş uçun e\'londan suhbatni boşlang';

  @override
  String get today => 'Bugun';

  @override
  String get tomorrow => 'Ertaga';

  @override
  String get yesterday => 'Keça';

  @override
  String in_days(String days) {
    return '$days kundan keyin';
  }

  @override
  String get monday => 'Duşanba';

  @override
  String get tuesday => 'Seşanba';

  @override
  String get wednesday => 'Çorşanba';

  @override
  String get thursday => 'Payşanba';

  @override
  String get friday => 'Juma';

  @override
  String get saturday => 'Şanba';

  @override
  String get sunday => 'Yakşanba';

  @override
  String get now => 'hozir';

  @override
  String get send_first_message =>
      'Suhbatni boşlaş uçun birinçi xabaringizni yuboring';

  @override
  String get opening_existing_conversation => 'Mavjud suhbatni oçiş';

  @override
  String get chat_security_ribbon_title => 'Xavfsizlik böyiça maslahatlar';

  @override
  String get chat_security_ribbon_body =>
      'Suhbatni UyDosh’da olib boring. Uçraşib, tafsilotlarni tekşirmagunça oldindan tölov yubormang va tasdiqlaş kodlarini ulaşmang.';

  @override
  String get chat_safety_warning_title_high => 'Ehtiyot böling';

  @override
  String get chat_safety_warning_title_medium => 'Diqqatli böling';

  @override
  String get chat_safety_warning_fallback =>
      'Bu suhbat xavfli bölişi mumkin. Oldindan tölovdan saqlaning va muloqotni platformada davom eting.';

  @override
  String get chat_safety_reason_deposit_to_reserve_room =>
      'Ular xonani “band qiliş” uçun depozit sörayapti.';

  @override
  String get chat_safety_reason_suspicious_link =>
      'Ular şubhali havola yuborayapti.';

  @override
  String get chat_safety_reason_off_platform =>
      'Ular suhbatni platformadan taşqariga olib çiqmoqçi.';

  @override
  String get chat_safety_reason_otp_code =>
      'Ular tasdiqlaş kodini (OTP/SMS) sörayapti.';

  @override
  String get chat_safety_reason_payment_request =>
      'Ular oldindan tölov yoki tölov ma’lumotlarini sörayapti.';

  @override
  String get quick_question_room_available => 'Xona böşmi?';

  @override
  String get quick_question_move_in_date => 'Köçib keliş sanasi qaçon?';

  @override
  String get any_date => 'Har qanday sanasi';

  @override
  String get quick_question_people_living => 'Kvartiraga neça kişi yaşaydi?';

  @override
  String get quick_question_total_price =>
      'Kommunal xarajatlar bilan umumiy narxi qança?';

  @override
  String get quick_question_can_visit_soon =>
      'Yaqin kunlarda köriş uçun kelsam böladimi?';

  @override
  String get quick_question_roommate_still_searching =>
      'Hali ham xonadoş qidiryapsizmi?';

  @override
  String get quick_question_roommate_move_in_date =>
      'Xonadoş qaçon köçib kelişi mumkin?';

  @override
  String get quick_question_roommate_household =>
      'Hozir kvartirada kimlar yaşaydi?';

  @override
  String get quick_question_roommate_rent_terms =>
      'Ijara va kommunal tölovlar qanday böladi?';

  @override
  String get quick_question_roommate_meet_soon =>
      'Suhbatlaşiş yoki uçraşiş mumkinmi?';

  @override
  String get quick_question_seeker_move_in_when =>
      'Qaçon köçib kelmoqçisiz?';

  @override
  String get quick_question_seeker_budget => 'Byudjetingiz qança?';

  @override
  String get quick_question_seeker_how_long =>
      'Qança muddatga ijaraga qidiryapsiz?';

  @override
  String get quick_question_seeker_about_you =>
      'Özingiz haqingizda biroz gapirib bering?';

  @override
  String get quick_question_generic_price => 'Narxi qança?';

  @override
  String get quick_question_generic_whats_included => 'Narxga nimalar kiradi?';

  @override
  String get quick_question_generic_when_available =>
      'Qaçon böş vaqtingiz bor?';

  @override
  String get quick_question_generic_how_soon =>
      'Qançalik tez boşlaş mumkin?';

  @override
  String get quick_question_generic_arrangement =>
      'Qanday taşkil qiliş qulay?';

  @override
  String get quick_question_generic_clarify_details =>
      'Tafsilotlarni aniqlaştirsak böladimi?';

  @override
  String get quick_question_offerer_scope => 'Aynan nima qiliş kerak?';

  @override
  String get quick_question_offerer_deadline =>
      'Buni qaçongaça tugatiş kerak?';

  @override
  String get quick_question_offerer_where => 'Bu qayerda bölişi kerak?';

  @override
  String get quick_question_offerer_budget =>
      'Qança byudjet bölişini öylagansiz?';

  @override
  String get quick_question_offerer_materials =>
      'Materiallarni özingiz taminlaysizmi, yoki men olib kelamanmi?';

  @override
  String get quick_question_offerer_visit =>
      'Baholaş uçun qisqa qönğiroq yoki köriş belgilaş mumkinmi?';

  @override
  String get private_room => 'Şaxsiy xona';

  @override
  String get private_room_only => 'Şaxsiy xona';

  @override
  String get with_photo => 'Surat bilan';

  @override
  String get search_filter_private_room => 'Şaxsiy xona';

  @override
  String get search_filter_with_photo => 'Suratli';

  @override
  String get conversation_count => 'suhbat';

  @override
  String get conversations_count => 'suhbat';

  @override
  String get incoming => 'Kiruvçi';

  @override
  String get outgoing => 'Çiquvçi';

  @override
  String get no_incoming_conversations => 'Kiruvçi suhbatlar yöq';

  @override
  String get no_outgoing_conversations => 'Çiquvçi suhbatlar yöq';

  @override
  String get no_incoming_conversations_description =>
      'Sizning e\'lonlaringiz haqida hali xabar olmadingiz';

  @override
  String get retry => 'Qayta uriniş';

  @override
  String get back_to_listing => 'E\'longa qaytiş';

  @override
  String get load_more => 'Köproq yuklaş';

  @override
  String get error_generic => 'Xatolik yuz berdi';

  @override
  String error_loading_regions(String error) {
    return 'Tumanlarni yuklaşda xatolik: $error';
  }

  @override
  String error_loading_universities(String error) {
    return 'Universitetlarni yuklaşda xatolik: $error';
  }

  @override
  String get error_creating_listing =>
      'E\'lon yaratişda xatolik. Iltimos, qayta urinib köring.';

  @override
  String get error_updating_listing => 'E\'loni yangilaşda xatolik';

  @override
  String get error_uploading_photos => 'Fotosuratlarni yuklaşda xatolik';

  @override
  String get error_deactivating_listing =>
      'E\'lonni deaktivlaştirişda xatolik';

  @override
  String error_creating_profile(String error) {
    return 'Profil yaratişda xatolik: $error';
  }

  @override
  String error_updating_profile(String error) {
    return 'Profildi yangilaşda xatolik: $error';
  }

  @override
  String error_opening_edit_screen(String error) {
    return 'Tahrirlaş ekranini oçişda xatolik: $error';
  }

  @override
  String error_with_message(String message) {
    return 'Xatolik: $message';
  }

  @override
  String get image_load_error => 'Rasmni yuklaşda xatolik';

  @override
  String get listing_created_success => 'E\'lon muvaffaqiyatli yaratildi!';

  @override
  String get room_scan_title => '3D xona skani';

  @override
  String get room_scan_instructions =>
      'Xonani LiDAR yordamida skanerlang (iPhone Pro yoki mos iPad). Tugagaç, model e\'loningizga yuklanadi.';

  @override
  String get room_scan_start => 'Skanlaşni boşlaş';

  @override
  String get room_scan_uploading => 'Yuklanmoqda…';

  @override
  String get room_scan_success => '3D skan saqlandi';

  @override
  String get room_scan_cancelled =>
      'Skan qilinmadi. Qayta uriniş uçun «Boşlaş»ni bosing.';

  @override
  String get room_scan_error =>
      'Skanni saqlab bölmadi. Qayta urinib köring.';

  @override
  String get room_scan_not_supported =>
      '3D skan uçun LiDARli iPhone yoki iPad kerak.';

  @override
  String get room_scan_disabled_globally =>
      '3D xona skanlaş ilova sozlamalarida öçirilgan. Keyinroq yana yoqilişi mumkin.';

  @override
  String get add_room_scan_3d => '3D xona skanini qöşiş';

  @override
  String get replace_room_scan_3d => '3D xona skanini almaştiriş';

  @override
  String get room_scan_examples_label => 'Skan namunalari';

  @override
  String get skip => 'Ötkazib yuboriş';

  @override
  String get listing_updated_success => 'E\'lon muvaffaqiyatli yangilandi';

  @override
  String get profile_completed_success => 'Profil muvaffaqiyatli töldirildi!';

  @override
  String get profile_updated_success => 'Profil muvaffaqiyatli yangilandi';

  @override
  String get favorite_added_success => 'Sevimlilar qöşildi';

  @override
  String get favorite_removed_success => 'Sevimlilardan öçirildi';

  @override
  String get successfully_signed_in_google =>
      'Google orqali muvaffaqiyatli kirdingiz!';

  @override
  String get no_listings_found => 'E\'lonlar topilmadi';

  @override
  String get my_listings_empty_state =>
      'Siz hali heç qanday e\'lon yaratmagansiz.';

  @override
  String get no_locations_available => 'Tumanlar mavjud emas';

  @override
  String get no_universities_available => 'Universitetlar mavjud emas';

  @override
  String get no_search_results => 'Natija topilmadi...';

  @override
  String get try_refreshing =>
      'Yangilaşni sinab köring yoki keyinroq tekşiring';

  @override
  String get try_refining_search =>
      'Qidiruv mezonlarini aniqlaşni sinab köring';

  @override
  String get refine_search => 'Qidiruvni aniqlaş';

  @override
  String get select_metro_line => 'Liniyani tanlang';

  @override
  String get select_metro_line_title => 'Metro\nliniyasini tanlang';

  @override
  String get metro_line_abbr => 'yön.';

  @override
  String get metro_station_abbr => 'bek.';

  @override
  String get select_location => 'Har qanday tuman';

  @override
  String get not_selected => 'Tanlanmagan';

  @override
  String all_stations_count(String count) {
    return 'Barça $count bekat';
  }

  @override
  String all_stations_explanation(String line, String count) {
    return '<b>$line</b> liniyasining barça <b>$count</b> bekatlari böylab qidiruv';
  }

  @override
  String entire_line_stations(String line, String count) {
    return 'Butun liniya $line: $count bekat';
  }

  @override
  String get metro_tutorial_search_hint =>
      'Metro liniyasi böylab yoki alohida bekatlar böyiça qidiruv.';

  @override
  String get metro_tutorial_line_hint =>
      'Barça metro liniyasi stansiyalarida e\'lonlarni qidiring';

  @override
  String get metro_tutorial_station_hint =>
      'Muayyan metro stansiyalari böyiça qidiruv';

  @override
  String get metro_tutorial_tap_to_continue => 'Davom etiş uçun bosing';

  @override
  String get select_region => 'Tumanni tanlang';

  @override
  String get select_region_profile_creation_title => 'Qayerdansiz?';

  @override
  String get select_region_profile_creation_description =>
      'Vataningizdagi odamlarni topişga yordam beramiz.';

  @override
  String get select_university => 'Universitetni tanlang';

  @override
  String get select_language => 'Tilni tanlang';

  @override
  String get select_theme => 'Mavzuni tanlang';

  @override
  String get select_theme_description =>
      'Ilova uçun özingizning mavzuni tanlang';

  @override
  String get please_complete_previous_steps =>
      'Iltimos, avval oldingi qadamlarni bajarib böling';

  @override
  String get please_complete_all_fields =>
      'Iltimos, barça maydonlarni töldiring';

  @override
  String get please_select_university => 'Iltimos, universitetni tanlang';

  @override
  String get tap_to_select_region => 'Tumanni tanlaş uçun bosing';

  @override
  String get no_regions_available => 'Tumanlar mavjud emas';

  @override
  String get refresh => 'Yangilaş';

  @override
  String get actions => 'Harakatlar';

  @override
  String get view_profile => 'Profil';

  @override
  String get deactivate_listing => 'Deaktivlaştiriş';

  @override
  String get deactivate_listing_confirmation =>
      'Bu e\'loni deaktivlaştirişni xohlaysizmi? U boşqa foydalanuvçilarga körinmaydi.';

  @override
  String get deactivate => 'Deaktivlaştiriş';

  @override
  String get activate_listing => 'E\'lonni aktivlaştiriş';

  @override
  String get activate_listing_confirmation =>
      'Bu e\'loni aktivlaştirişni xohlaysizmi? U boşqa foydalanuvçilarga körinadi.';

  @override
  String get activate => 'Aktivlaştiriş';

  @override
  String get listing_active => 'Aktiv';

  @override
  String get listing_inactive => 'Noaktiv';

  @override
  String get create_listing_button => 'E\'lon yaratiş';

  @override
  String get update_listing_button => 'E\'loni yangilaş';

  @override
  String get save_changes => 'Özgarişlarni saqlaş';

  @override
  String get unsaved_changes_title => 'Saqlanmagan özgarişlar';

  @override
  String get unsaved_changes_message =>
      'Saqlanmagan özgarişlaringiz bor. Hozir çiqsangiz, ular yöqoladi.';

  @override
  String get keep_editing => 'Davom etiş';

  @override
  String get leave_without_saving => 'Çiqiş';

  @override
  String get confirm => 'Tasdiqlaş';

  @override
  String get apply => 'Qöllaş';

  @override
  String get next => 'Keyingi';

  @override
  String get back => 'Orqaga';

  @override
  String get complete => 'Tugatiş';

  @override
  String get settings => 'Sozlamalar';

  @override
  String get settings_section_account => 'Hisob';

  @override
  String get settings_section_preferences => 'Sozlamalar';

  @override
  String get settings_section_experience => 'Qulayliklar';

  @override
  String get settings_section_map => 'Xarita sozlamalari';

  @override
  String get settings_section_about => 'Ilova haqida';

  @override
  String get settings_section_legal => 'Huquqiy ma\'lumot';

  @override
  String get theme => 'Mavzu';

  @override
  String get blue_theme => 'Kök';

  @override
  String get light_theme => 'Yoruğ';

  @override
  String theme_changed_to(String theme) {
    return 'Mavzu özgartirildi: $theme';
  }

  @override
  String get theme_color => 'Mavzu rangi';

  @override
  String get switch_theme => 'Mavzuni almaştiriş';

  @override
  String get about_description =>
      'UyDosh — Özbekistonda ijara va xonadoşlar bozori: qidiring, yozişing va işonç bilan köçişing.';

  @override
  String get about_feature_1 =>
      'Metro, tuman va filtrlar böyiça aqlli qidiruv';

  @override
  String get about_feature_2 => 'Ilova içida egalar va xonadoşlar bilan çat';

  @override
  String get about_feature_3 =>
      'Mos e\'lonlar paydo bölganda bildirişnomalar';

  @override
  String get about_feature_4 => 'Tekşirilgan e\'lonlar va xavfsiz hamjamiyat';

  @override
  String get location_on_map => 'Xaritadagi joylaşuv';

  @override
  String get show_map => 'Xaritani körsatiş';

  @override
  String get tap_to_load_map => 'Yuklaş uçun bosing';

  @override
  String get hide_map => 'Xaritani yaşiriş';

  @override
  String get open_in_yandex_maps => 'Yandex Xaritalarida oçiş';

  @override
  String get open_in_yandex_maps_confirmation =>
      'Brauzerda Yandex Xaritalari oçiladi.';

  @override
  String get listing_details => 'Tafsilotlar';

  @override
  String listing_detail_id(String id) {
    return 'E\'lon ID: $id';
  }

  @override
  String get author => 'Muallif';

  @override
  String get show_details => 'Tafsilotlarni körsatiş';

  @override
  String get hide_details => 'Tafsilotlarni yaşiriş';

  @override
  String listing_views_by_others(String count) {
    return '$count körilgan';
  }

  @override
  String get listing_views_stats_title => 'Köriş statistikasi';

  @override
  String get listing_views_stats_empty => 'Hali körişlar yöq';

  @override
  String get error_loading_view_stats =>
      'Köriş statistikasini yuklaşda xatolik';

  @override
  String get promote_listing => 'Topga çiqariş';

  @override
  String get remove_from_top => 'Yuqoridan olib taşlaş';

  @override
  String get feature_listing_success => 'E\'lon yuqoriga kötarildi';

  @override
  String get unfeature_listing_success => 'E\'lon yuqoridan olib taşlandi';

  @override
  String get feature_listing_error => 'E\'loni yangilaş muvaffaqiyatsiz';

  @override
  String get error_promotion_once_per_week =>
      'E\'loni haftada faqat bir marta yuqoriga kötariş mumkin';

  @override
  String get listing_title_hint => 'E\'lon sarlavhasini kiriting';

  @override
  String get listing_description_hint => 'E\'lon tavsifini kiriting';

  @override
  String get listing_price_label => 'Narxi';

  @override
  String get listing_area_price_heading => 'Atrofdagi bozor narxi';

  @override
  String listing_area_price_station_line(String place, String median) {
    return '«$place» bekati: median $median';
  }

  @override
  String listing_area_price_location_line(String place, String median) {
    return '«$place» tumanida: median $median';
  }

  @override
  String get listing_area_price_insufficient_data =>
      'Hozirça narx böyiça orientir körsatiş uçun yetarli e’lon yöq.';

  @override
  String get listing_area_price_unknown_station => 'Bu metro bekati';

  @override
  String get listing_area_price_unknown_district => 'Bu tuman';

  @override
  String get listing_translate_tooltip_en => 'Inglizçaga tarjima qiliş';

  @override
  String get listing_translate_tooltip_ru => 'Rus tiliga tarjima qiliş';

  @override
  String get listing_translate_tooltip_uz => 'Özbekçaga tarjima qiliş';

  @override
  String get listing_show_original_description => 'Asl matn';

  @override
  String get listing_translating_description => 'Tarjima qilinmoqda…';

  @override
  String get listing_translation_error =>
      'Tarjima qilinmadi. Qayta urinib köring.';

  @override
  String get listing_translation_unavailable => 'Tarjima mavjud emas.';

  @override
  String get chat_translated_from_en => 'Tarjima: 🇺🇸';

  @override
  String get chat_translated_from_ru => 'Tarjima: 🇷🇺';

  @override
  String get chat_translated_from_uz => 'Tarjima: 🇺🇿';

  @override
  String get chat_show_original => 'Asl matnni körsatiş';

  @override
  String get chat_show_translation => 'Tarjimani körsatiş';

  @override
  String get chat_edit_message_title => 'Xabarni tahrirlaş';

  @override
  String get chat_edit_message_save => 'Saqlaş';

  @override
  String get chat_edit_message_cancel => 'Bekor qiliş';

  @override
  String get chat_edit_message_once_only =>
      'Bu xabar uçun bitta tahriringizni allaqaçon işlatgansiz.';

  @override
  String get chat_edit_hold_already_edited_toast =>
      'Har bir xabarni faqat bir marta özgartiriş mumkin — tahriringiz allaqaçon saqlangan.';

  @override
  String get chat_message_edited_label => 'Tahrirlangan';

  @override
  String get chat_last_message_sender_you => 'Siz';

  @override
  String get view_similar_results => 'Öxşaş e\'lonlar';

  @override
  String get listing_detail_nearby_room_offers => 'Uy-joy topiş';

  @override
  String get listing_detail_nearby_room_seekers =>
      'Yaqin atrofda uy qidiruvçilar';

  @override
  String get listing_detail_nearby_matches => 'Yaqin atrofdagi mos keluvçilar';

  @override
  String get coming_soon => 'Tez orada';

  @override
  String get listing_ai_enhance => 'AI bilan yaxşilaş';

  @override
  String get listing_ai_enhance_empty => 'Avval tavsif kiriting.';

  @override
  String get listing_ai_enhance_unavailable => 'AI yaxşilaş mavjud emas.';

  @override
  String get listing_ai_enhance_error =>
      'Matnni yaxşilab bölmadi. Qayta urinib köring.';

  @override
  String get listing_description_template_label => 'Şablon';

  @override
  String get listing_description_template_room_needed =>
      'Xona/qöşiliş qidiryapman.\nFormat: (alohida/qöşiliş).\nMuddat: (kiriş sanasi + qança).\nMuhim: (tinçlik/mehmon/uy hayvoni).';

  @override
  String get listing_description_template_roommate_needed_male =>
      'Qöşni yigit qidiryapman.\nFormat: (xonada 1–2).\nKim yaşaydi: (neça kişi).\nŞaroit: (xöjayinsiz/xöjayinli), (alohida/umumiy xona).\nMuddat: (kiriş) + (qança).';

  @override
  String get listing_description_template_roommate_needed_female =>
      'Qöşni qiz qidiryapman.\nFormat: (xonada 1–2).\nKim yaşaydi: (neça kişi).\nŞaroit: (xöjayinsiz/xöjayinli), (alohida/umumiy xona).\nMuddat: (kiriş) + (qança).';

  @override
  String get listing_description_template_group_forming =>
      'Guruh bölib ijara oliş uçun odam yiğyapmiz.\nKim kerak: (1–2 kişi, jins/yoş).\nHar kişi budjeti: (summa).\nHudud/metro: (qayerdan qidiramiz).\nFormat: (alohida/umumiy xonalar).\nKiriş: (sana + muddat).\nMuhim: (tozalik/tinçlik/mehmon/uy hayvoni).';

  @override
  String get listing_type_roommate_needed => 'Xonadoş qidiraman';

  @override
  String get listing_type_roommate_needed_female => 'Xonadoş qidiraman';

  @override
  String get listing_type_room_needed => 'Xonadon kerak';

  @override
  String get title_male_roommate => '#YigitXonadoşQidiramiz';

  @override
  String get title_female_roommate => '#QizXonadoşQidiramiz';

  @override
  String get title_male_room => '#YigitXonadonQidiramiz';

  @override
  String get title_female_room => '#QizXonadonQidiramiz';

  @override
  String get listing_photos_label => 'Rasmlar';

  @override
  String listing_photos_count(int current, int max) {
    return 'Rasmlar $current / $max';
  }

  @override
  String get delete_photo => 'Rasmni öçiriş';

  @override
  String get delete_photo_confirmation => 'Bu rasmni öçirişni xohlaysizmi?';

  @override
  String get photo_deleted_success => 'Rasm muvaffaqiyatli öçirildi';

  @override
  String get error_deleting_photo =>
      'Rasmni öçirişda xatolik. Iltimos, qayta urinib köring.';

  @override
  String get photo_made_primary => 'Rasm asosiy sifatida belgilandi';

  @override
  String get new_primary_photo_selected =>
      'Yangi asosiy rasm avtomatik tarzda tanlandi';

  @override
  String get last_photo_deleted =>
      'Oxirgi rasm öçirildi - hali rasm qolmadi';

  @override
  String get cannot_delete_last_photo => 'Oxirgi rasmni öçirib bölmaydi';

  @override
  String get tap_photo_to_make_primary => 'Rasmni asosiy sifatida belgilaş';

  @override
  String get making_primary => 'Asosiy sifatida belgilaş...';

  @override
  String get add_photo => 'Rasm qöşiş';

  @override
  String get take_photo => 'Rasm oliş';

  @override
  String get choose_from_gallery => 'Galereyadan tanlaş';

  @override
  String photo_limit_reached(int max) {
    return 'Maksimal $max ta rasm';
  }

  @override
  String get max_photos_reached => 'Maksimal rasmlar soniga yetildi';

  @override
  String max_photos_message(int max) {
    return 'Siz faqat $max tagaça rasm yuklaşingiz mumkin. Iltimos, yangi rasmlar qöşişdan oldin ba\'zi rasmlarni öçiring.';
  }

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Öçiriş';

  @override
  String get onboarding_title_1 => 'Öz odamlaringizni toping';

  @override
  String get onboarding_subtitle_1 =>
      'Işonçli qöşnilar, halol e’lonlar\nva ortiqça odamlarsiz birgalikdagi ijara.';

  @override
  String get onboarding_title_2 => 'Yaşaş qulay bölgan joydan qidiring';

  @override
  String get onboarding_subtitle_2 =>
      'Metro, tuman yoki universitetni tanlang —\nyaqindagi mos kvartiralar va qöşnilarni körsatamiz.';

  @override
  String get onboarding_title_3 => 'Tuman böyiça qidiruv';

  @override
  String get onboarding_subtitle_3 =>
      'Toşkent tumanlari böyiça qulay qidiruv';

  @override
  String get onboarding_title_4 => 'Rieltorlarsiz va begonalarsiz';

  @override
  String get onboarding_subtitle_4 =>
      'Biz halol hamjamiyat qurmoqdamiz:\ntekşirilgan profillar, şikoyatlar va firibgarlardan himoya.';

  @override
  String get onboarding_get_started => 'Boşlaş';

  @override
  String get onboarding_skip => 'Ötkazib yuboriş';

  @override
  String get onboarding_next => 'Keyingi';

  @override
  String get onboarding_back => 'Orqaga';

  @override
  String get onboarding_toggle => 'Boşlaş';

  @override
  String get onboarding_toggle_description => 'Xuş keliş ekrani';

  @override
  String get haptic_feedback => 'Haptik javob';

  @override
  String get haptic_feedback_description => 'Bosiş va jestlar uçun tebraniş';

  @override
  String get ui_animations_optimized_for_device =>
      'Uşbu qurilma uçun optimallaştirilgan';

  @override
  String get current_language => 'Özbekça';

  @override
  String get language => 'Til';

  @override
  String get language_english => 'English';

  @override
  String get language_russian => 'Русский';

  @override
  String get language_uzbek => 'Özbekça';

  @override
  String get language_name_english => 'Ingliz tili';

  @override
  String get language_name_russian => 'Rus tili';

  @override
  String get language_name_uzbek => 'Özbek tili';

  @override
  String language_changed_to(String language) {
    return 'Til özgartirildi: $language';
  }

  @override
  String get gender => 'Jinsi';

  @override
  String get male => 'Yigit';

  @override
  String get female => 'Qiz';

  @override
  String get other => 'Boşqa';

  @override
  String get university => 'Universitet';

  @override
  String get same_university => 'Bir xil universitet';

  @override
  String get both_students => 'Ikkalasi ham talaba';

  @override
  String get region => 'Viloyat';

  @override
  String get same_region => 'Bir xil viloyat';

  @override
  String get rating => 'Reyting';

  @override
  String get about_me => 'Men haqimda';

  @override
  String get telegram => 'Telegram';

  @override
  String get open_in_telegram => 'Telegram';

  @override
  String get open_in_telegram_confirmation =>
      'Telegram ilova yoki brauzerda oçiladi.';

  @override
  String get could_not_open_telegram => 'Telegramni oçib bölmadi';

  @override
  String get could_not_make_call => 'Qönğiroqni boşlab bölmadi';

  @override
  String get work => 'Iş';

  @override
  String get employed => 'Işlaydi';

  @override
  String get not_employed => 'Işlamayman';

  @override
  String get cleanliness => 'Tozalik';

  @override
  String get noise_level => 'Şovqin darajasi';

  @override
  String get sociability => 'Ijtimoiylik';

  @override
  String get guests => 'Mehmonlar';

  @override
  String get guests_allowed => 'Mehmonlar ruxsat etilgan';

  @override
  String get guests_permitted => 'Ruxsat berilgan';

  @override
  String get guests_not_permitted => 'Ruxsat berilmagan';

  @override
  String get smoking_preference => 'Çekiş';

  @override
  String get alcohol_preference => 'Alkogol';

  @override
  String get cooking_habits => 'Pişiriş';

  @override
  String get pets_preference => 'Hayvonlarga munosabat';

  @override
  String get wakeup_time => 'Uyğoniş vaqti';

  @override
  String get sleep_time => 'Uxlaş vaqti';

  @override
  String get non_smoker => 'Çekmayman';

  @override
  String get occasional_smoker => 'Ba\'zan çekaman';

  @override
  String get regular_smoker => 'Muntazam çekaman';

  @override
  String get non_drinker => 'Içmayman';

  @override
  String get occasional_drinker => 'Ba\'zan içaman';

  @override
  String get regular_drinker => 'Muntazam içaman';

  @override
  String get morning => 'Ertalab';

  @override
  String get evening => 'Keçqurun';

  @override
  String get night => 'Tun';

  @override
  String get pets_okay => 'Yaxşi';

  @override
  String get pets_not_okay => 'Unçalik emas';

  @override
  String get pets_like_pets => 'Hayvonlarni yaxşi köraman';

  @override
  String get pets_dont_like_pets => 'Hayvonlarni yoqtirmayman';

  @override
  String get pets_have_cat => 'Menda muşuk bor';

  @override
  String get pets_have_dog => 'Menda it bor';

  @override
  String get lifestyle_preferences => 'Turmuş tarzi';

  @override
  String get very_messy => 'Juda iflos';

  @override
  String get messy => 'Iflos';

  @override
  String get average => 'Örtaça';

  @override
  String get clean => 'Toza';

  @override
  String get very_clean => 'Juda toza';

  @override
  String get very_quiet => 'Juda jim';

  @override
  String get quiet => 'Jim';

  @override
  String get loud => 'Baland';

  @override
  String get very_loud => 'Juda baland';

  @override
  String get very_introverted => 'Juda içkariga qarab';

  @override
  String get introverted => 'Içkariga qarab';

  @override
  String get balanced => 'Muvozanatli';

  @override
  String get extroverted => 'Taşqariga qarab';

  @override
  String get very_extroverted => 'Juda taşqariga qarab';

  @override
  String get yes => 'Ha';

  @override
  String get no => 'Yöq';

  @override
  String get cook => 'Uyda pişiraman';

  @override
  String get dont_cook => 'Pişirmayman';

  @override
  String get not_specified => 'Körsatilmagan';

  @override
  String get complete_profile => 'Profilni töldiring';

  @override
  String get complete_profile_subheader =>
      'Biz uşbu ma\'lumotlardan sizga eng mos yotoqdoşlar va mos keluvçilarni topiş uçun foydalanamiz.';

  @override
  String get full_name => 'Ism yoki taxallus';

  @override
  String get are_you_student => 'Siz talabamisiz?';

  @override
  String get yes_student => 'Men talabaman';

  @override
  String get no_student => 'Men talaba emasman';

  @override
  String get are_you_landlord_or_renter =>
      'Siz ijaraga beruvçimisiz yoki ijaraçimisiz?';

  @override
  String get select_your_primary_role => 'Asosiy rol';

  @override
  String get tap_to_select_primary_role => 'Rolni tanlang';

  @override
  String get selected => 'Tanlangan';

  @override
  String get full_name_hint => 'Ismingiz yoki taxallusingizni kiriting';

  @override
  String get name_required => 'Ism yoki taxallus talab qilinadi';

  @override
  String get saving => 'Saqlanmoqda...';

  @override
  String get firebase_user_not_found => 'Firebase foydalanuvçisi topilmadi';

  @override
  String get user_blocked_violation_title => 'Hisob çeklangan';

  @override
  String get user_blocked_violation_message =>
      'Qoidabuzarlik tufayli hisobingiz çeklangan. Ilovani körib çiqişingiz mumkin, lekin e\'lon joylaştiriş, xabar yuboriş yoki kontentni tahrirlaş mumkin emas. Savollaringiz bölsa, qöllab-quvvatlaş bilan boğlaning.';

  @override
  String get profile_not_loaded_yet => 'Profil hali yuklanmagan';

  @override
  String get profile_still_loading => 'Profil hali yuklanmoqda';

  @override
  String get welcome_back_profile_exists =>
      'Xuş kelibsiz! Profil allaqaçon mavjud.';

  @override
  String get tap_to_select_university => 'Universitetni tanlaş uçun bosing';

  @override
  String get menu_profile => 'Profil';

  @override
  String get menu_home => 'E\'lonlar';

  @override
  String get menu_language => 'Til';

  @override
  String get menu_favorites => 'Sevimlilar';

  @override
  String get menu_history => 'Tarix';

  @override
  String get menu_contact_support => 'Qöllab-quvvatlaş bilan boğlaniş';

  @override
  String get menu_add_listing => 'E\'lon qöşiş';

  @override
  String get menu_my_listings => 'Mening e\'lonlarim';

  @override
  String get menu_about => 'Ilova haqida';

  @override
  String get menu_privacy_policy => 'Maxfiylik siyosati';

  @override
  String get menu_user_license_agreement =>
      'Foydalanuvçi litsenziya şartnomasi';

  @override
  String get menu_faq => 'Savol-javob';

  @override
  String get menu_settings => 'Sozlamalar';

  @override
  String get menu_enable_notifications => 'Bildirişnomalarni yoqiş';

  @override
  String get notifications_enabled => 'Bildirişnomalar yoqildi';

  @override
  String get notifications_enable_in_settings =>
      'Ilova sozlamalarida bildirişnomalarni yoqing';

  @override
  String get menu_registration => 'Kiriş';

  @override
  String get menu_logout => 'Çiqiş';

  @override
  String get menu_admin_panel => 'Admin paneli';

  @override
  String get profile_menu_collapsible_listings_group =>
      'E\'lonlar va suhbatlar';

  @override
  String get profile_menu_collapsible_services_group =>
      'Bildirişnomalar va yordam';

  @override
  String get manage_property => 'Uyni boşqariş';

  @override
  String get admin_panel_title => 'Admin paneli';

  @override
  String get admin_panel_category_management =>
      'Foydalanuvçilar va moderatsiya';

  @override
  String get admin_panel_category_maps => 'Xaritalar';

  @override
  String get admin_panel_category_analytics => 'Analitika';

  @override
  String get admin_panel_category_settings => 'Ilova sozlamalari';

  @override
  String get admin_client_settings_show_listing_contacts =>
      'Eʼlondagi kontaktlarni körsatiş';

  @override
  String get admin_client_settings_show_listing_contacts_description =>
      'Kontaktlar bölsa, «Moslik»da Telegram va qönğiroq tugmalari.';

  @override
  String get admin_panel_section_content_moderation => 'Klient sozlamalari';

  @override
  String get admin_content_moderation_title => 'Klient sozlamalari';

  @override
  String get admin_settings_category_app_experience => 'Ilova tajribasi';

  @override
  String get admin_settings_category_maps => 'Xaritalar';

  @override
  String get admin_settings_category_listings => 'E\'lonlar';

  @override
  String get admin_settings_category_moderation => 'Moderatsiya va xavfsizlik';

  @override
  String get admin_settings_category_telegram => 'Telegram';

  @override
  String get admin_settings_category_admin_tools => 'Admin vositalari';

  @override
  String get admin_map_layer_default_districts_title =>
      'Tumanlarni sukut böyiça körsatiş';

  @override
  String get admin_map_layer_default_districts_subtitle =>
      'Xarita birinçi oçilganda tuman çegaralari va nomlari.';

  @override
  String get admin_map_layer_default_metro_title =>
      'Metroni sukut böyiça körsatiş';

  @override
  String get admin_map_layer_default_metro_subtitle =>
      'Xarita birinçi oçilganda metro bekatlari.';

  @override
  String get admin_map_layer_default_universities_title =>
      'Universitetlarni sukut böyiça körsatiş';

  @override
  String get admin_map_layer_default_universities_subtitle =>
      'Xarita birinçi oçilganda universitet markerlari.';

  @override
  String get admin_content_moderation_description =>
      'Foto moderatsiyasi (server): yoqilganda, yuklangan fotolar nojöya kontent uçun tekşiriladi; aniqlansa, saqlaşdan oldin xira qilinadi. Öçirilganda tekşiriş va xiralaştiriş ötkazilmaydi (AWS Rekognition çaqiruvlari yöq).';

  @override
  String get admin_client_config_hide_gemini_listing_ui =>
      'Tarjima va AI yaxşilaşni yaşiriş';

  @override
  String get admin_client_config_hide_gemini_listing_ui_description =>
      'E’lon tafsifida til tugmalari; yaratiş/tahrirlaşda AI yaxşilaş.';

  @override
  String get admin_client_config_disable_lidar_room_scan =>
      'LiDAR xona skanini öçiriş';

  @override
  String get admin_client_config_disable_lidar_room_scan_description =>
      'Yaratgaç skan qadamı, tahrirda tugma, yuklaş.';

  @override
  String get admin_client_config_room_scan_glb_conversion =>
      'GLB konvertatsiyasini yoqiş';

  @override
  String get admin_client_config_room_scan_glb_conversion_description =>
      'Yuklangan xona skanlarini GLB formatiga ögiradi, şunda veb/Telegram Mini App 3D modelni körsata oladi. Öçiq — USDZ baribir saqlanadi, lekin GLB yaratilmaydi.';

  @override
  String get admin_client_config_disable_custom_camera =>
      'Maxsus kameradan foydalaniş';

  @override
  String get admin_client_config_disable_custom_camera_description =>
      'Yoniq — suv belgili ilova kamerasi; öçiq — qurilma kamerasi.';

  @override
  String get admin_client_config_show_listing_dictation_meter =>
      'Diktat darajasi va taymer';

  @override
  String get admin_client_config_show_listing_dictation_meter_description =>
      'Diktovqa paytida tölqin va taymer; aks holda faqat mik/stop.';

  @override
  String get admin_content_moderation_blur_enabled =>
      'Nojöya fotolarni aniqla va xira qil';

  @override
  String get admin_content_moderation_loading =>
      'Moderatsiya sozlamalari yuklanmoqda...';

  @override
  String get admin_content_moderation_error =>
      'Moderatsiya sozlamalari yuklanmadi';

  @override
  String get admin_content_moderation_save_error => 'Sozlama saqlanmadi';

  @override
  String get admin_app_setting_listing_gig_moderation_queue_title =>
      'Yangi e\'lon va giğlarni tasdiqlaş';

  @override
  String get admin_app_setting_listing_gig_moderation_queue_subtitle =>
      'Yangi e\'lon va giglar admin tasdiğigaça yaşiriladi.';

  @override
  String get admin_app_setting_home_start_map_title =>
      'Boş sahifani xaritadan boşlaş';

  @override
  String get admin_app_setting_home_start_map_subtitle =>
      'Yoniq — avval xarita. Öçiq — avval lenta.';

  @override
  String get map_zoom_slider_toggle => 'Masştab slayderi';

  @override
  String get map_zoom_slider_toggle_description =>
      'Xarita körinişida vertikal masştab boşqaruvini körsatiş';

  @override
  String get admin_app_setting_listing_owner_conversations_title =>
      'E\'lon çatlari (admin)';

  @override
  String get admin_app_setting_listing_owner_conversations_subtitle =>
      'Yoqilganda admin e\'lon sahifasidan şu e\'lon böyiça barça in-app çatlarni oçişi mumkin.';

  @override
  String get admin_app_setting_telegram_bridge_title =>
      'Telegram xabar köprigi';

  @override
  String get admin_app_setting_telegram_bridge_subtitle =>
      'Yoqilganda eʼlon egalari UyDosh çat xabarlarini botda olib, bot orqali javob bera oladi. Öçiq bölsa, faqat klassik ilova çati işlaydi.';

  @override
  String get admin_panel_section_telegram_sync => 'Maʼlumot importi';

  @override
  String get admin_panel_section_area_price_cache =>
      'Narx böyiça orientirlar';

  @override
  String get admin_telegram_sync_title => 'Maʼlumot importi';

  @override
  String get admin_telegram_sync_chat_label => 'Çat';

  @override
  String get admin_telegram_sync_limit_label => 'Xabar limiti';

  @override
  String get admin_telegram_sync_import_user_label => 'E’lon egasi user ID';

  @override
  String get admin_telegram_sync_import_user_helper =>
      'Sinxrondan keyin import qilinadigan e’lonlar egasi böladigan admin. «Faqat DB sinxron» — e’lon yaratmasdan.';

  @override
  String get admin_telegram_sync_import_user_sync_only =>
      'Faqat DB sinxron (e’lon importisiz)';

  @override
  String get admin_telegram_sync_admins_loading =>
      'Adminlar röyxati yuklanmoqda…';

  @override
  String get admin_telegram_sync_admins_error => 'Adminlar röyxati yuklanmadi';

  @override
  String get admin_telegram_sync_admins_retry => 'Qayta uriniş';

  @override
  String get admin_telegram_sync_admins_empty => 'Adminlar topilmadi.';

  @override
  String get admin_telegram_sync_newest_first => 'Avval yangilar';

  @override
  String get admin_telegram_sync_skip_listing_import =>
      'E’lon importisiz (faqat DB)';

  @override
  String get admin_telegram_sync_run => 'Sinxronni işga tuşiriş';

  @override
  String get admin_telegram_sync_running => 'Bajarilmoqda…';

  @override
  String get admin_telegram_sync_result_header => 'Natija';

  @override
  String get admin_telegram_sync_sync_section => 'DB sinxron';

  @override
  String get admin_telegram_sync_listing_section => 'E’lon importi';

  @override
  String get admin_telegram_sync_invalid_chat_limit =>
      'Çat kiriting (masalan @roommateuz).';

  @override
  String get admin_telegram_sync_invalid_import_user =>
      'Foydalanuvçi ID musbat son yoki böş bölişi kerak.';

  @override
  String get admin_area_price_cache_section_title =>
      'E’lon hududi narxlari keşi';

  @override
  String get admin_area_price_cache_intro =>
      'Metro bekati, liniya va tuman böyiça median va örtaça narxni qayta hisoblaydi (e’lon tafsilotida). Katta Telegram importidan keyin işga tuşiring.';

  @override
  String get admin_area_price_cache_run => 'Narx keşini yangilaş';

  @override
  String get admin_area_price_cache_running => 'Keş qayta hisoblanmoqda…';

  @override
  String get admin_area_price_cache_screen_body =>
      'Metro bekati, liniya va tuman böyiça median va örtaça ijarani keşda qayta hisoblaydi (e’lon tafsilotidagi «atrofdagi narx» bloki). Katta Telegram importidan keyin yoki böş qolsa işga tuşiring.';

  @override
  String get admin_panel_section_users => 'Foydalanuvçilar';

  @override
  String get admin_reassign_ownership_submit => 'Ötkaziş';

  @override
  String get admin_reassign_ownership_success => 'Ega yangilandi';

  @override
  String get admin_reassign_owner_menu => 'Egani almaştiriş';

  @override
  String get admin_reassign_owner_dialog_title => 'Egani özgartiriş';

  @override
  String get admin_reassign_owner_search_placeholder =>
      'Id, email yoki ism böyiça qidiruv';

  @override
  String admin_reassign_owner_from_user(Object id) {
    return 'Ega ID: $id';
  }

  @override
  String admin_reassign_owner_listing_id(Object id) {
    return 'E\'lon ID: $id';
  }

  @override
  String admin_reassign_owner_gig_offer_id(Object id) {
    return 'Taklif ID: $id';
  }

  @override
  String admin_reassign_owner_gig_request_id(Object id) {
    return 'Sörov ID: $id';
  }

  @override
  String get admin_reassign_owner_empty => 'Heç kim topilmadi.';

  @override
  String get admin_panel_section_support_chat => 'Qöllab-quvvatlaş';

  @override
  String get admin_panel_section_complaints => 'Şikoyatlar';

  @override
  String get admin_panel_section_listing_complaints => 'Şikoyatli e\'lonlar';

  @override
  String get admin_panel_section_listing_moderation => 'E\'lonlarni tasdiqlaş';

  @override
  String get admin_listing_moderation_title => 'Tasdiq kutilmoqda';

  @override
  String get admin_listing_moderation_loading =>
      'Moderatsiya navbati yuklanmoqda…';

  @override
  String get admin_listing_moderation_error => 'Navbat yuklanmadi';

  @override
  String get admin_listing_moderation_retry => 'Qayta uriniş';

  @override
  String get admin_listing_moderation_summary_total => 'Navbatda';

  @override
  String get admin_listing_moderation_summary_today => 'Bugun';

  @override
  String get admin_listing_moderation_summary_oldest => 'Eskiroq';

  @override
  String get admin_listing_moderation_days_short => 'kun';

  @override
  String get admin_listing_moderation_section_list =>
      'Körib çiqiş kutilmoqda';

  @override
  String get admin_listing_moderation_empty =>
      'Tasdiq kutilayotgan e\'lonlar yöq.';

  @override
  String get admin_listing_moderation_open => 'Oçiş';

  @override
  String get admin_listing_moderation_approve => 'Tasdiqlaş';

  @override
  String get admin_listing_moderation_id => 'ID';

  @override
  String get admin_listing_moderation_user => 'Foydalanuvçi';

  @override
  String get admin_listing_moderation_load_more => 'Yana';

  @override
  String get admin_listing_moderation_approved_toast => 'E\'lon e\'lon qilindi';

  @override
  String get admin_listing_moderation_approve_confirm_title =>
      'E\'lon tasdiqlansinmi?';

  @override
  String get admin_listing_moderation_approve_confirm_message =>
      'E\'lon çop etiladi va hammaga körinadigan böladi.';

  @override
  String get admin_panel_section_gig_moderation => 'Giğlarni tasdiqlaş';

  @override
  String get admin_gig_moderation_title => 'Gig moderatsiyasi';

  @override
  String get admin_gig_moderation_tab_offers => 'Xizmatlar';

  @override
  String get admin_gig_moderation_tab_requests => 'Vazifalar';

  @override
  String get admin_gig_moderation_section_offers => 'Tekşiruvdagi xizmatlar';

  @override
  String get admin_gig_moderation_section_requests => 'Tekşiruvdagi vazifalar';

  @override
  String get admin_gig_moderation_empty_offers =>
      'Tasdiq kutilayotgan xizmatlar yöq.';

  @override
  String get admin_gig_moderation_empty_requests =>
      'Tasdiq kutilayotgan vazifalar yöq.';

  @override
  String get admin_gig_moderation_provider => 'Ijroçi';

  @override
  String get admin_gig_moderation_client => 'Buyurtmaçi';

  @override
  String get admin_gig_moderation_approved_offer_toast =>
      'Xizmat e\'lon qilindi';

  @override
  String get admin_gig_moderation_approved_request_toast =>
      'Vazifa e\'lon qilindi';

  @override
  String get admin_panel_section_district_heatmap =>
      'Tumanlar issiqlik xaritasi';

  @override
  String get admin_panel_section_subway_heatmap =>
      'Metro liniyalari issiqlik xaritasi';

  @override
  String get admin_panel_section_search_analytics => 'Qidiruv statistikasi';

  @override
  String get admin_panel_section_listing_creation_analytics =>
      'E\'lonlar yaratilişi statistikasi';

  @override
  String get admin_search_analytics_title => 'Qidiruv statistikasi';

  @override
  String get admin_search_analytics_loading =>
      'Qidiruv statistikasi yuklanmoqda...';

  @override
  String get admin_search_analytics_error => 'Statistika yuklanmadi';

  @override
  String get admin_search_analytics_retry => 'Qayta uriniş';

  @override
  String get admin_search_analytics_time_range => 'Davr';

  @override
  String admin_search_analytics_days(String days) {
    return 'Sönggi $days kun';
  }

  @override
  String get admin_search_analytics_all_time => 'Barça vaqt';

  @override
  String get admin_search_analytics_total => 'Jami qidiruvlar';

  @override
  String get admin_search_analytics_today => 'Bugun';

  @override
  String get admin_search_analytics_week => 'Haftada';

  @override
  String get admin_search_analytics_top_stations => 'Ommabop metro bekatlari';

  @override
  String get admin_search_analytics_top_districts => 'Ommabop tumanlar';

  @override
  String get admin_search_analytics_top_lines => 'Ommabop metro liniyalari';

  @override
  String get admin_search_analytics_searches => 'qidiruv';

  @override
  String get admin_search_analytics_no_stations =>
      'Bekatlar böyiça ma\'lumot yöq';

  @override
  String get admin_search_analytics_no_districts =>
      'Tumanlar böyiça ma\'lumot yöq';

  @override
  String get admin_search_analytics_no_lines =>
      'Liniyalar böyiça ma\'lumot yöq';

  @override
  String get admin_listing_creation_analytics_title =>
      'E\'lonlar yaratilişi statistikasi';

  @override
  String get admin_listing_creation_analytics_loading =>
      'E\'lonlar statistikasi yuklanmoqda...';

  @override
  String get admin_listing_creation_analytics_error => 'Statistika yuklanmadi';

  @override
  String get admin_listing_creation_analytics_retry => 'Qayta uriniş';

  @override
  String get admin_listing_creation_analytics_time_range => 'Davr';

  @override
  String get admin_listing_creation_analytics_total => 'Davrdagi jami';

  @override
  String get admin_listing_creation_analytics_today => 'Bugun';

  @override
  String get admin_listing_creation_analytics_week => 'Haftada';

  @override
  String get admin_listing_creation_analytics_by_day =>
      'Kunlar böyiça e\'lonlar';

  @override
  String get admin_listing_creation_analytics_no_data =>
      'Tanlangan davrda ma\'lumot yöq';

  @override
  String get admin_district_heatmap_title => 'Tumanlar issiqlik xaritasi';

  @override
  String get admin_district_heatmap_description =>
      'E\'lonlar tumanlar böyiça rang ziçligi bilan körsatiladi.';

  @override
  String get admin_district_heatmap_loading =>
      'Tumanlar statistikasi yuklanmoqda...';

  @override
  String get admin_district_heatmap_error => 'Tumanlar statistikasi yuklanmadi';

  @override
  String get admin_district_heatmap_retry => 'Qayta uriniş';

  @override
  String get admin_district_heatmap_total => 'Jami e\'lonlar';

  @override
  String get admin_district_heatmap_max => 'Tumandagi maksimum';

  @override
  String get admin_district_heatmap_count_label => 'E\'lonlar';

  @override
  String get admin_district_heatmap_unavailable => 'Mavjud emas';

  @override
  String get admin_district_heatmap_no_data =>
      'Tumanlar böyiça ma\'lumot yöq';

  @override
  String get admin_subway_heatmap_title => 'Metro liniyalari issiqlik xaritasi';

  @override
  String get admin_subway_heatmap_description =>
      'E\'lonlar metro liniyalari böyiça rang ziçligi bilan körsatiladi.';

  @override
  String get admin_subway_heatmap_loading =>
      'Metro liniyalari statistikasi yuklanmoqda...';

  @override
  String get admin_subway_heatmap_error =>
      'Metro liniyalari statistikasi yuklanmadi';

  @override
  String get admin_subway_heatmap_retry => 'Qayta uriniş';

  @override
  String get admin_subway_heatmap_total => 'Jami e\'lonlar';

  @override
  String get admin_subway_heatmap_max => 'Liniyadagi maksimum';

  @override
  String get admin_subway_heatmap_count_label => 'E\'lonlar';

  @override
  String get admin_subway_heatmap_unavailable => 'Mavjud emas';

  @override
  String get admin_subway_heatmap_no_data =>
      'Metro liniyalari böyiça ma\'lumot yöq';

  @override
  String get error_loading_map => 'Xaritani yuklab bölmadi';

  @override
  String get admin_users_title => 'Foydalanuvçilar';

  @override
  String get admin_users_loading => 'Foydalanuvçilar yuklanmoqda...';

  @override
  String get admin_users_empty => 'Foydalanuvçilar topilmadi';

  @override
  String get admin_users_error => 'Foydalanuvçilarni yuklaşda xatolik';

  @override
  String get admin_users_id => 'ID';

  @override
  String get admin_users_role => 'Rol';

  @override
  String get admin_users_created_at => 'Yaratilgan';

  @override
  String get admin_users_listings_count => 'E\'lonlar';

  @override
  String get admin_users_listings_count_loading => 'Yuklanmoqda...';

  @override
  String get admin_users_listings_count_error => 'Mavjud emas';

  @override
  String get admin_user_detail_title => 'Foydalanuvçi';

  @override
  String get admin_user_detail_role_title => 'Rolni boşqariş';

  @override
  String get admin_user_detail_role_label => 'Rol';

  @override
  String get admin_user_detail_role_save => 'Rolni saqlaş';

  @override
  String get admin_user_detail_role_updated => 'Rol yangilandi';

  @override
  String get admin_user_detail_view_listings => 'E\'lonlarni köriş';

  @override
  String get admin_user_detail_view_complaints => 'Şikoyatlarni köriş';

  @override
  String get admin_user_detail_view_alerts => 'Ogohlantirişlarni köriş';

  @override
  String get admin_user_detail_block_title => 'Bloklaş';

  @override
  String get admin_user_detail_block => 'Bloklaş';

  @override
  String get admin_user_detail_unblock => 'Blokdan çiqariş';

  @override
  String get admin_user_detail_blocked => 'Bloklangan';

  @override
  String get admin_user_detail_block_reason => 'Sabab';

  @override
  String get admin_user_detail_block_until => 'Qadar';

  @override
  String get admin_user_detail_block_permanent => 'Doimiy';

  @override
  String get admin_user_detail_block_confirm => 'Bloklaş';

  @override
  String get admin_user_detail_blocked_success => 'Foydalanuvçi bloklandi';

  @override
  String get admin_user_detail_unblocked_success =>
      'Foydalanuvçi blokdan çiqarildi';

  @override
  String get admin_user_detail_devices_title => 'Qurilmalar';

  @override
  String get admin_user_detail_devices_empty =>
      'Röyxatdan ötgan qurilmalar yöq';

  @override
  String get admin_user_detail_devices_last_seen => 'Oxirgi faollik';

  @override
  String get admin_user_detail_devices_model_unknown => 'Noma\'lum qurilma';

  @override
  String get admin_user_detail_devices_details_unknown => 'Ma\'lumot yöq';

  @override
  String get admin_user_detail_devices_app_prefix => 'Ilova';

  @override
  String get admin_user_complaints_title => 'Foydalanuvçi şikoyatlari';

  @override
  String get admin_user_complaints_user => 'Foydalanuvçi';

  @override
  String get admin_user_complaints_empty => 'Şikoyatlar topilmadi';

  @override
  String get admin_user_complaints_group_count => 'Şikoyatlar';

  @override
  String get admin_user_listings_title => 'Foydalanuvçi e\'lonlari';

  @override
  String get admin_user_listings_user => 'Foydalanuvçi';

  @override
  String get admin_user_listings_empty => 'E\'lonlar topilmadi';

  @override
  String get admin_user_listings_error => 'E\'lonlarni yuklaşda xatolik';

  @override
  String get admin_user_alerts_title => 'Foydalanuvçi ogohlantirişlari';

  @override
  String get admin_user_alerts_empty => 'Ogohlantirişlar topilmadi';

  @override
  String get admin_complaints_title => 'Şikoyatlar';

  @override
  String get admin_complaints_loading => 'Şikoyatlar yuklanmoqda...';

  @override
  String get admin_complaints_empty => 'Şikoyatlar topilmadi';

  @override
  String get admin_complaints_error => 'Şikoyatlarni yuklaşda xatolik';

  @override
  String get admin_complaints_filter_all => 'Barçasi';

  @override
  String get admin_complaints_filter_pending => 'Kutilmoqda';

  @override
  String get admin_complaints_filter_resolved => 'Hal qilindi';

  @override
  String get admin_complaints_filter_dismissed => 'Rad etildi';

  @override
  String get admin_complaints_status_label => 'Holat';

  @override
  String get admin_complaints_status_pending => 'Kutilmoqda';

  @override
  String get admin_complaints_status_resolved => 'Hal qilindi';

  @override
  String get admin_complaints_status_dismissed => 'Rad etildi';

  @override
  String get admin_complaints_listing_id => 'E\'lon';

  @override
  String get admin_complaints_complainant_id => 'Foydalanuvçi';

  @override
  String get admin_complaints_category_unknown => 'Noma\'lum kategoriya';

  @override
  String get admin_complaints_created_at => 'Yaratilgan';

  @override
  String get admin_complaints_text => 'Tavsif';

  @override
  String get admin_complaints_update_status => 'Holatni yangilaş';

  @override
  String get admin_complaints_status_updated => 'Holat yangilandi';

  @override
  String get admin_complaints_view_author => 'Foydalanuvçi profili';

  @override
  String get admin_support_chat_title => 'Qöllab-quvvatlaş';

  @override
  String get admin_support_chat_loading => 'Murojaatlar yuklanmoqda...';

  @override
  String get admin_support_chat_empty => 'Murojaatlar hali yöq';

  @override
  String get admin_support_chat_error => 'Qöllab-quvvatlaş yuklanmadi';

  @override
  String get admin_support_chat_retry => 'Qayta uriniş';

  @override
  String get admin_support_chat_filter_all => 'Barçasi';

  @override
  String get admin_support_chat_filter_open => 'Oçiq';

  @override
  String get admin_support_chat_filter_closed => 'Yopiq';

  @override
  String get admin_support_chat_status_open => 'Oçiq';

  @override
  String get admin_support_chat_status_closed => 'Yopiq';

  @override
  String get admin_support_chat_messages => 'xabar';

  @override
  String get admin_support_chat_yesterday => 'Keça';

  @override
  String get admin_support_chat_days_ago => 'kun oldin';

  @override
  String get admin_support_chat_no_messages => 'Xabarlar hali yöq';

  @override
  String get admin_support_chat_reply_hint => 'Javob yozing...';

  @override
  String get admin_support_chat_close_thread => 'Murojaatni yopiş';

  @override
  String get admin_support_chat_reopen_thread => 'Qayta oçiş';

  @override
  String get admin_support_chat_closed => 'Murojaat yopildi';

  @override
  String get admin_support_chat_reopened => 'Murojaat qayta oçildi';

  @override
  String get admin_support_chat_thread_closed =>
      'Murojaat yopilgan. Javob beriş uçun qayta oçing.';

  @override
  String get contact_support_title => 'Qöllab-quvvatlaş';

  @override
  String get contact_support_loading => 'Yuklanmoqda...';

  @override
  String get contact_support_error => 'Qöllab-quvvatlaş yuklanmadi';

  @override
  String get contact_support_empty =>
      'Murojaatlar hali yöq. Yordam oliş uçun yangi murojaat yarating.';

  @override
  String get contact_support_new => 'Yangi murojaat';

  @override
  String get contact_support_message_hint => 'Xabaringizni yozing...';

  @override
  String get admin_listing_complaints_title => 'Şikoyatli e\'lonlar';

  @override
  String get admin_listing_complaints_empty => 'Şikoyatli e\'lonlar yöq';

  @override
  String get admin_listing_complaints_error =>
      'Şikoyatli e\'lonlarni yuklaşda xatolik';

  @override
  String get admin_listing_complaints_last_reported => 'Sönggi şikoyat';

  @override
  String get admin_listing_complaints_categories => 'Şikoyatlar';

  @override
  String get admin_listing_complaints_categories_empty =>
      'Şikoyat kategoriyalari yöq';

  @override
  String get faq_question =>
      'Xonadoşlar bilan qanday kelişiş va nizolardan qanday qoçiş kerak?';

  @override
  String get faq_answer =>
      'Birga yaşaş — bu doimo hurmat va kelişiş qobiliyati haqida. Tinçlik va döstlikni saqlab qolişga yordam beradigan bir neçta oddiy qoidalar:\n\nŞovqin\n\"Jimlik soatlari\" haqida kelişingiz. Musiqa uçun — quloqçinlar, qönğiroqlar uçun — koridor yoki köça. Har kimning qaçon öqiş yoki dam oliş vaqti ekanligini bilişi uçun jadval osiş qulay.\n\nMehmonlar\nBir-biringizni oldindan ogohlantiring. Yaxşi qoida — mehmonlar uçun aniq kunlar va jimlik kunlari.\n\nHis-tuyğular\nAççiqlanişni töplamang. Agar biror narsa bezovta qilsa, tinç va darhol gapiring. Qöşimça stressni sport zalida yoki yugurişda çiqariş yaxşiroq.\n\nUmumiy işlar\nBa\'zan biror narsani birga qiliş foydali: kinoga boriş, sayr qiliş, \"musiqa ostida tozalaş\" taşkil etiş. Umumiy xotiralar döstlikni mustahkamlaydi.\n\nTozalaş va uy işlari\nMas\'uliyatlarni böling — kimdir polni artadi, kimdir axlatni olib çiqadi. Asosiy narsa — kelişiş va şaxsiy çegaralarni hurmat qiliş. Boşqalarning narsalarini ruxsatsiz tegmang.\n\nMuloqot\n\"Men-mesajlar\"dan foydalaning: \"sen meni jahldor qilasang\" örniga \"baland musiqa çalinsa, diqqatni jamlaş qiyin\" deyiş yaxşiroq.\n\nNizolarni hal qiliş\nHamma narsani tinç muhokama qilişga harakat qiling, bir-biringizni tinglang. Nizo — duşman emas, balki umumiy yeçim topiş imkoniyati.\n\nOvqat\nBirgalikda xarid qiliş yoki \"umumiy javon\" oçiş haqida kelişişingiz mumkin.\n\nTartib va jimlik\nTozalaş jadvali — eng yaxşi döstingiz. Agar diqqatni jamlaş kerak bölsa — kutubxonaga yoki kovorkingga borişingiz yoki yana \"jimlik soati\" qoidasini yoqişingiz mumkin.';

  @override
  String get faq_question_2 => 'Kommunal qarzlar va ularni qanday oldini oliş';

  @override
  String get faq_answer_2 =>
      'Ba\'zan kvartira bilan birga ijaraçiga kommunal xizmatlar böyiça qarzlar ham \"sovğa\" sifatida tuşadi. Natijada — öçirilgan yoruğlik yoki suv, ijaraga beruvçi esa tölaşga şoşilmaydi. Ijaraçiga qoladi: zarar bilan köçib ketiş yoki qarzni öz hisobidan tölaş.\n\nBunday vaziyatlardan qoçiş uçun:\n\nImzolaşdan oldin tekşiriş\nŞartnomani imzolaşdan oldin xöjayindan tölangan kommunal tölovlar böyiça kvitansiyalar yoki hisobot sörang.\n\nYozma kelişuv\nAgar qarz hali ham bölsa va uni tölaşga tayyor bölsangiz, albatta yozma kelişuv tuzing: qarz summasi kelajakdagi ijara uçun hisobga olinadi.\n\nŞunday qilib siz ham pulni, ham tinçlikni saqlab qolasiz.';

  @override
  String get faq_question_3 =>
      'Vad qilingan ta\'mirlaş uçun uç yil kutiş kerak';

  @override
  String get faq_answer_3 =>
      'Köpinça uy ijaraga olişda, xöjayin kvartira muammolarini hal qiliş, maişiy texnika va mebel sotib olişni va\'da qiladi. Bularning barçasini u köçib kelgandan söng darhol bajarişni öz zimmasiga oladi. Biroq vaqt ötadi, muammolar qoladi. Bunday vaziyatning garovi bölmaslik uçun ijaraçi ijaraga oliş şartnomasiga maxsus şartlarni kiritişi kerak.\n\nŞuningdek, ijaraçi tomonidan ta\'mirlaş va işlar davomida ijara haqini undirmaslik haqidagi oğzaki kelişuvlar ham tez-tez buziladi. Masalan, siz kvartirani öz hisobingizdan ta\'mirlaysiz va bir neça oy ijara haqini tölamaysiz. Biroq ba\'zi ijaraga beruvçilar kelişuvlarni \"unutib\" qöyadi va yaşaş uçun tölov talab qiladi. Köpinça tomonlar bezatiş narxi haqida kelişmovçiliklar paydo böladi, ba\'zida esa iş sudga ham borga.\n\nŞuning uçun ta\'mirlaşning barça jihatlarini muhokama qiliş, ularni ijaraga oliş şartnomasida hisobga oliş, şuningdek smeta tuziş va imzolaş kerak.';

  @override
  String get faq_question_4 => 'Sen endi mening döstim emassan';

  @override
  String get faq_answer_4 =>
      'Köpinça uyni qarindoşlar yoki döstlarga ijaraga berişda şartnoma tuzilmaydi. Şu bilan birga, köplab janjallar va tortişuvlar aynan oğzaki ijara va\'da va majburiyatlarini qabul qilgan qarindoşlar va döstlar örtasida yuzaga keladi. Şuning uçun şartnoma tuziş yaxşiroq, hatto siz amakivaççangiz yoki yaqin döstingizdan kvartira ijaraga olsangiz ham.\n\nKvartiralar vasiylik orqali ijaraga beriladigan hollar ham bor, unda körsatilgan: vasiylik beruvçi vasiylik oluvçiga öz kvartirasini ijaraga beriş huquqini beradi. \"Lekin vasiylikda vasiylik oluvçining ijara haqini oliş huquqiga ega ekanligi körsatilmagan. Vaziyat yuzaga kelişi mumkin: ijaraçi muntazam ravişda ijara summasini vasiylik oluvçiga tölaydi, lekin bir kuni uy-joy egasi paydo bölib, ijaraçidan kvartira yaşaş davri uçun tölov talab qiladi.\" Bunday holda hujjatlarni diqqat bilan örganiş kerak, va agar vasiylikda ijara haqini oliş huquqi körsatilmagan bölsa, bu masalani muhokama qiliş kerak.';

  @override
  String get faq_question_5 =>
      'Ijaraçilar va qöşnilar uçun xavfsizlik qöllanmasi';

  @override
  String get faq_answer_5 =>
      'Ba\'zan noqulay vaziyatlar nafaqat bizning platformamizda yuzaga keladi. Afsuski, notöğri yoki muammoli odamlar hamma joyda uçraydi. Şuning uçun oddiy xavfsizlik qoidalarini eslab qoliş muhim.\n\n🙏 Asosiy narsa — sizning xavfsizligingiz!\n\nUçraşuvdan oldin\n• Uçraşuvlarni faqat kunduzgi vaqtda rejalaştiring.\n• Köp odamli joylarni tanlang — kafe, savdo markazi, kamerali hovli.\n• Döstlaringiz yoki qarindoşlaringizga qayerga va kim bilan uçraşayotganingizni ayting.\n\nUçraşuv paytida\n• Iloji bölsa, yolğiz keling.\n• Şartnoma imzolanmagunça pul va hujjatlarni \"qöldan qöliga\" bermang.\n• Yozişmalar va hujjatlar fotosuratlarini/skanlarini saqlang — bu sizning himoyangiz.\n\nAgar tahdid his qilsangiz\n• Darhol uçraşuvni töxtating va keting.\n• \"Yöq\" deyişdan va aloqani uzişdan qörqmang.\n• Aniq xavf bölsa — 102 ga qönğiroq qiling yoki eng yaqin politsiya bölimiga murojaat qiling.\n\nUyDoş platformasida\n• Tasdiqlaş tizimidan foydalaning — tasdiqlangan profillar xavfni kamaytiradi.\n• Şubhali e\'lonlar va xatti-harakatlar haqida moderatorlarga xabar bering.\n• Esda tuting: ehtiyot böliş, keyin afsuslanişdan yaxşiroq.\n\n❤️ Özingizni va bir-biringizni asrang!';

  @override
  String get logout_confirmation => 'Çiqiş tasdiqlaş';

  @override
  String get logout_description =>
      'Çiqişni xohlaysizmi? Profilingizga kiriş uçun qaytadan tizimga kirişingiz kerak böladi.';

  @override
  String get logout => 'Çiqiş';

  @override
  String get logout_success => 'Muvaffaqiyatli çiqildi';

  @override
  String get session_expired =>
      'Sessiya muddati tugadi. Iltimos, qayta tizimga kiring.';

  @override
  String get delete_account => 'Hisobni öçiriş';

  @override
  String get delete_account_confirmation =>
      'Hisobingizni öçirişni xohlaysizmi? Bu amalni bekor qiliş mumkin emas. Barça ma\'lumotlaringiz, e\'lonlaringiz va xabarlaringiz butunlay öçiriladi.';

  @override
  String get delete_account_success => 'Hisob muvaffaqiyatli öçirildi';

  @override
  String get delete_account_error => 'Hisobni öçirişda xatolik';

  @override
  String get delete_account_blocked =>
      'Hisobingiz çeklangan. Bloklangan paytda hisobni öçiriş mumkin emas. Qöllab-quvvatlaş xizmatiga murojaat qiling.';

  @override
  String get nav_my => 'Mening';

  @override
  String get my_hub_tab_groups => 'Guruhlar';

  @override
  String get my_hub_tab_bookmarks => 'Uy-joy variantlari';

  @override
  String get my_hub_tab_alerts => 'Mening ogohlantirişlarim';

  @override
  String get favorites_title => 'Sevimlilar';

  @override
  String get favorites_empty_title => 'Hali sevimlilar yöq';

  @override
  String get favorites_tab_listings => 'Uy-joy';

  @override
  String get favorites_tab_services => 'Xizmatlar';

  @override
  String get favorites_tab_tasks => 'Vazifalar';

  @override
  String get favorites_browse_button => 'E\'lonlarni köriş';

  @override
  String get view_history_title => 'Körilganlar tarixi';

  @override
  String get view_history_empty_title => 'Hali körilgan e\'lonlar yöq';

  @override
  String get view_history_browse_button => 'E\'lonlarni köriş';

  @override
  String get view_history_auth_prompt =>
      'Tarixni köriş uçun tizimga kiring.';

  @override
  String get unable_to_load_view_history =>
      'Tarixni yuklaş imkoni yöq. Keyinroq urinib köring.';

  @override
  String get menu_achievements => 'Yutuqlar';

  @override
  String get achievements_title => 'Yutuqlar';

  @override
  String get achievement_unlocked => 'Yutuq oçildi!';

  @override
  String get achievement_first_steps => 'Birinçi qadamlar';

  @override
  String get achievement_first_steps_desc => 'Hisob yarating';

  @override
  String get achievement_profile_complete => 'Profil töliq';

  @override
  String get achievement_profile_complete_desc => 'Profilni 100% töldiring';

  @override
  String get achievement_first_look => 'Birinçi qaraş';

  @override
  String get achievement_first_look_desc => 'Birinçi e\'loningizni köring';

  @override
  String get achievement_bookmarker => 'Sevimlilar';

  @override
  String get achievement_bookmarker_desc => 'Birinçi sevimlini qöşing';

  @override
  String get achievement_ice_breaker => 'Suhbat boşlovçi';

  @override
  String get achievement_ice_breaker_desc => 'Birinçi xabaringizni yuboring';

  @override
  String get achievement_first_listing => 'Birinçi e\'lon';

  @override
  String get achievement_first_listing_desc =>
      'Birinçi e\'loningizni yarating';

  @override
  String get achievement_returning_user => 'Doimiy foydalanuvçi';

  @override
  String get achievement_returning_user_desc =>
      'Ilovani 7 kun ketma-ket işlating';

  @override
  String get achievement_sharer => 'Ulaşuvçi';

  @override
  String get achievement_sharer_desc => 'Birinçi e\'loningizni ulaşing';

  @override
  String get achievements_empty => 'Hali yutuqlar yöq';

  @override
  String get achievements_empty_desc =>
      'Yutuqlarni oçiş uçun harakatlarni bajaring';

  @override
  String get achievements_auth_prompt =>
      'Yutuqlaringizni köriş uçun tizimga kiring';

  @override
  String get favorite_toggle_error => 'Sevimli holatini yangilaşda xatolik';

  @override
  String get favorite_toggle_network_error =>
      'Sevimli holatini yangilaşda tarmoq xatoligi';

  @override
  String get unable_to_load_favorites =>
      'Sevimlilarni yuklaş imkoni yöq. Keyinroq urinib köring.';

  @override
  String get create_listing_title => 'E\'lon qiliş';

  @override
  String get edit_listing => 'E\'lonni tahrirlaş';

  @override
  String get edit_profile => 'Profilni tahrirlaş';

  @override
  String get updating_listing => 'Yangilanmoqda...';

  @override
  String get creating_listing => 'Yaratilmoqda...';

  @override
  String get title_required => 'Sarlavha talab qilinadi';

  @override
  String get title_too_long => 'Sarlavha 50 belgidan köp bölmasligi kerak';

  @override
  String get description_required => 'Tavsif talab qilinadi';

  @override
  String get description_too_long =>
      'Tavsif 500 belgidan köp böp bölmasligi kerak';

  @override
  String get location_required => 'Iltimos, tuman tanlang';

  @override
  String get location_metro_required => 'Iltimos, metro bekatini tanlang';

  @override
  String get location_district_required => 'Iltimos, tuman tanlang';

  @override
  String get price_required => 'Iltimos, narxni belgilang';

  @override
  String get listing_price_minimum => 'Oyiga kamida 1 USD bölişi kerak';

  @override
  String get auth_required_title => 'Autentifikatsiya talab qilinadi';

  @override
  String get authentication_required =>
      'Autentifikatsiya talab qilinadi. Iltimos, e\'lon yaratiş uçun tizimga kiring.';

  @override
  String get unauthenticated_listing_prompt =>
      'E\'lon yaratiş va joylaştiriş uçun hisobingizga kirişingiz kerak.';

  @override
  String get authenticate_to_post_listing =>
      'E\'lon joylaştiriş uçun tizimga kiring';

  @override
  String get select_location_required => 'Tumanni tanlang';

  @override
  String get select_metro_line_optional => 'Metro liniyasi';

  @override
  String get amenities => 'Qulayliklar';

  @override
  String get photos => 'Rasmlar';

  @override
  String get primary => 'Asosiy';

  @override
  String get wifi => 'Wi-Fi';

  @override
  String get bed => 'Krovat';

  @override
  String get air_conditioning => 'Konditsioner';

  @override
  String get tv => 'Televizor';

  @override
  String get microwave => 'Mikrovolnovka';

  @override
  String get washing_machine => 'Kir yuviş maşinasi';

  @override
  String get pets => 'Uy hayvonlari ruxsat beriladi';

  @override
  String get month => 'oy';

  @override
  String get search_listings => 'E\'lonlarni qidiriş';

  @override
  String get search => 'Qidiriş';

  @override
  String get filters_bar_label => 'Filtrlar';

  @override
  String get search_alert_notify_me => 'Xabar berilsin';

  @override
  String get search_alert_bell_hint =>
      'Öxşaş e\'lonlar haqida bildirişnomalar oliş';

  @override
  String get search_alert_login_required =>
      'Bu qidiruv böyiça bildirişnomalar uçun tizimga kiring.';

  @override
  String get search_alert_created => 'Mos e\'lonlar çiqqanda xabar beramiz.';

  @override
  String get search_alert_failed =>
      'Bildirişnomani saqlab bölmadi. Qayta urinib köring.';

  @override
  String get search_alert_station_already_covered =>
      'Bu bekat allaqaçon bildirişnomalaringizga kiradi.';

  @override
  String search_alert_station_already_covered_by_line(
    String station,
    String line,
  ) {
    return '$station bekati allaqaçon $line liniyasi böyiça bildirişnomangizga kiradi.';
  }

  @override
  String get search_alert_permission =>
      'Bildirişnomalar uçun sozlamalarda ruxsat bering.';

  @override
  String get search_alert_updated => 'Bildirişnoma yangilandi.';

  @override
  String get tutorial_search_title => 'E\'lonlarni qidiriş';

  @override
  String get tutorial_search_description =>
      'E\'lonlarni tuman, narx, xona turi va boşqa parametrlar böyiça filtrlaş uçun bosing.';

  @override
  String get tutorial_profile_description =>
      'Profilingiz va hisob sozlamalari şu yerda.';

  @override
  String get tutorial_got_it => 'Tuşundim';

  @override
  String get tutorial_metro_description =>
      'Metro liniyasini tanlang, keyin joylaşuv böyiça filtrlaş uçun stansiyani tanlang.';

  @override
  String get tutorial_alert_bell_description =>
      'Yangi mos e\'lonlar uçun bildirişnoma yoqing.';

  @override
  String get tutorial_notifications_bell_description =>
      'Bildirişnomalaringiz şu yerda. Boşqariş uçun bosing.';

  @override
  String get january => 'Yanvar';

  @override
  String get february => 'Fevral';

  @override
  String get march => 'Mart';

  @override
  String get april => 'Aprel';

  @override
  String get may => 'May';

  @override
  String get june => 'Iyun';

  @override
  String get july => 'Iyul';

  @override
  String get august => 'Avgust';

  @override
  String get september => 'Sentabr';

  @override
  String get october => 'Oktabr';

  @override
  String get november => 'Noyabr';

  @override
  String get december => 'Dekabr';

  @override
  String get select_date => 'Köçib keliş sanasi';

  @override
  String get move_in_date_label => 'Köçib keliş sanasi:';

  @override
  String get publication_date => 'Naşr sanasi:';

  @override
  String get sign_in_with_google => 'Google orqali kiriş';

  @override
  String get sign_in_with_google_or_apple => 'Google yoki Apple orqali kiriş';

  @override
  String get sign_in_oauth_prompt => 'Davom etiş uçun kiring';

  @override
  String get sign_in_oauth_continue => 'Davom etiş';

  @override
  String get auth_wizard_oauth_step_header => 'UyDosh ga kiriş';

  @override
  String get successfully_logged_in => 'Muvaffaqiyatli tizimga kirdingiz';

  @override
  String get signing_in => 'Tizimga kirilmoqda...';

  @override
  String google_sign_in_failed(String error) {
    return 'Google orqali kirişda xatolik: $error';
  }

  @override
  String get popup_closed => 'Kiriş oynasi yopildi';

  @override
  String get sign_in_with_apple => 'Apple orqali kiriş';

  @override
  String get sign_in_with_telegram => 'Telegram orqali kiriş';

  @override
  String get telegram_login_continue_in_browser =>
      'Brauzerda kirişni yakunlang, söng ilovaga qayting.';

  @override
  String telegram_sign_in_failed(Object error) {
    return 'Telegram orqali kiriş amalga oşmadi: $error';
  }

  @override
  String get successfully_signed_in_apple =>
      'Apple orqali muvaffaqiyatli kirdingiz!';

  @override
  String get successfully_signed_in_telegram =>
      'Telegram orqali muvaffaqiyatli kirdingiz!';

  @override
  String apple_sign_in_failed(String error) {
    return 'Apple orqali kirişda xatolik: $error';
  }

  @override
  String get check_out_listing_on_uydosh => 'Bu e\'lonni UyDosh da köring!';

  @override
  String get share_subject_uz => 'UyDosh - Uy e\'loni';

  @override
  String get share_subject_ru => 'UyDosh - Объявление о жилье';

  @override
  String get share_subject_en => 'UyDosh - Housing Listing';

  @override
  String get contact_user => 'Foydalanuvçi bilan boğlaniş';

  @override
  String get follow => 'Kuzatiş';

  @override
  String get following => 'Kuzatilmoqda';

  @override
  String followers_count_one(String count) {
    return '$count kuzatuvçi';
  }

  @override
  String followers_count_other(String count) {
    return '$count kuzatuvçi';
  }

  @override
  String following_count_one(String count) {
    return '$count kuzatilmoqda';
  }

  @override
  String following_count_other(String count) {
    return '$count kuzatilmoqda';
  }

  @override
  String get followers_list_title => 'Kuzatuvçilar';

  @override
  String get following_list_title => 'Kuzatilmoqda';

  @override
  String get no_followers_yet => 'Hali kuzatuvçilar yöq';

  @override
  String get no_following_yet => 'Hali heç kim kuzatilmagan';

  @override
  String get common_connections => 'Umumiy tanişlar';

  @override
  String common_connections_count(String count) {
    return '$count';
  }

  @override
  String get message => 'Yoziş';

  @override
  String get uydosh_chat => 'UyDosh Çat';

  @override
  String get delete_listing => 'E\'loni öçiriş';

  @override
  String get delete_listing_confirmation =>
      'Bu e\'loni öçirişni xohlaysizmi? Bu amalni qaytarib bölmaydi.';

  @override
  String get delete_listing_success => 'E\'lon muvaffaqiyatli öçirildi';

  @override
  String get delete_listing_error => 'E\'loni öçirişda xatolik';

  @override
  String get renew_listing => 'Yangilaş';

  @override
  String get renew_listing_success => 'E\'lon yangilandi';

  @override
  String get renew_listing_error =>
      'E\'lonni yangilab bölmadi. Qayta urinib köring.';

  @override
  String renew_in_days(String days) {
    return '$days kunda yangilaş';
  }

  @override
  String get unknown => 'Noma\'lum';

  @override
  String get create_complaint => 'Şikoyat yaratiş';

  @override
  String get complaint_description_hint => 'Tafsilotlar qöşing (ixtiyoriy)';

  @override
  String get submit_complaint => 'Şikoyatni yuboriş';

  @override
  String get complaint_created_success => 'Şikoyat muvaffaqiyatli yuborildi';

  @override
  String get listing_complaints => 'E\'lon böyiça şikoyatlar';

  @override
  String listing_complaints_header(String count) {
    return 'E\'lon böyiça şikoyatlar: $count';
  }

  @override
  String get view_listing_complaints => 'Şikoyatlarni köriş';

  @override
  String complaints_count_short(String count) {
    return '$count ta şikoyat';
  }

  @override
  String get no_listing_complaints =>
      'Bu e\'lon böyiça hali şikoyatlar yöq';

  @override
  String get listing_claim_title => 'Bu sizning e’loningizmi?';

  @override
  String get listing_claim_subtitle =>
      'Bu e’lon Telegram hisobingiz bilan boğlangan. Uni tahrirlaş va boşqariş uçun UyDosh profilingizga qöşing.';

  @override
  String get listing_claim_button => 'E’lonlarimga qöşiş';

  @override
  String get listing_claim_pending => 'Qöşilmoqda…';

  @override
  String get listing_claim_success =>
      'E’lon endi profilingizda. Uni tahrirlaşingiz mumkin.';

  @override
  String get listing_claim_error =>
      'E’lonni qöşib bölmadi. Qayta urinib köring.';

  @override
  String get listing_claim_later => 'Keyinroq';

  @override
  String listing_claim_account(String username) {
    return 'Bu e’londa sizning $username Telegram hisobingiz körsatilgan. Uni tahrirlaş va boşqariş uçun UyDosh profilingizga qöşing.';
  }
}
