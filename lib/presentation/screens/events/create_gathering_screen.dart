import "dart:convert";
import "dart:math";

import "package:flutter/material.dart";
import "package:image_picker/image_picker.dart";
import "package:uy_dosh/base/injection/injection.dart";
import "package:uy_dosh/base/localization/l10n.dart";
import "package:uy_dosh/domain/models/city_event.dart";
import "package:uy_dosh/domain/services/event_feed_service.dart";
import "package:uy_dosh/presentation/screens/events/event_detail_screen.dart";
import "package:uy_dosh/presentation/widgets/common/toast_theme.dart";

class CreateGatheringScreen extends StatefulWidget {
  const CreateGatheringScreen({this.event, super.key});

  /// When set, the form updates this gathering instead of publishing a new one.
  final CityEvent? event;

  @override
  State<CreateGatheringScreen> createState() => _CreateGatheringScreenState();
}

class _CreateGatheringScreenState extends State<CreateGatheringScreen> {
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _venue = TextEditingController();
  final _private = TextEditingController();
  final _price = TextEditingController();
  final _requestId = _uuidV4();
  late String _category = widget.event?.category ?? "board_games_and_social";
  late int _capacity = widget.event?.capacity ?? 6;
  DateTime? _when;
  XFile? _cover;
  var _busy = false;

  bool get _editing => widget.event != null;

  @override
  void initState() {
    super.initState();
    final event = widget.event;
    if (event == null) return;
    _title.text = event.title;
    _description.text = event.description ?? "";
    _venue.text = event.venue ?? "";
    _private.text = event.privateLocation ?? "";
    if (event.priceAmount != null) _price.text = "${event.priceAmount}";
    _when = _tashkentWall(event.startsAt);
    if (!cityEventCategories.contains(_category)) {
      _category = cityEventCategories.first;
    }
    _capacity = _capacity.clamp(2, 50);
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _venue.dispose();
    _private.dispose();
    _price.dispose();
    super.dispose();
  }

  Future<void> _pickWhen() async {
    final now = DateTime.now();
    final initial = _when ?? now.add(const Duration(days: 1));
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: now,
      lastDate: now.add(const Duration(days: 366)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (time == null || !mounted) return;
    setState(() {
      _when = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    });
  }

  Future<void> _pickCover() async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1600,
      imageQuality: 85,
    );
    if (file == null || !mounted) return;
    setState(() => _cover = file);
  }

  Object? _priceBody() {
    final raw = _price.text.trim().replaceAll(",", ".");
    if (raw.isEmpty) return null;
    final amount = num.tryParse(raw);
    if (amount == null || amount < 0 || amount > 1000000000) {
      return _invalidPrice;
    }
    return {"amount": amount, "currency": "UZS"};
  }

  Future<void> _submit() async {
    final title = _title.text.trim();
    final description = _description.text.trim();
    final venue = _venue.text.trim();
    final when = _when;
    final price = _priceBody();
    if (title.length < 3 ||
        description.length < 10 ||
        venue.length < 2 ||
        when == null ||
        price == _invalidPrice) {
      ToastTheme.showError(context, message: L10n.get("events_form_invalid"));
      return;
    }
    final instant = _asTashkent(when);
    final latest = DateTime.now().toUtc().add(const Duration(days: 366));
    if (!instant.isAfter(DateTime.now().toUtc()) || instant.isAfter(latest)) {
      ToastTheme.showError(context, message: L10n.get("events_date_invalid"));
      return;
    }
    setState(() => _busy = true);
    final body = <String, dynamic>{
      "title": title,
      "description": description,
      "category": _category,
      "starts_at": _stamp(when),
      "venue": venue,
      "private_location": _private.text.trim().isEmpty ? null : _private.text.trim(),
      "capacity": _capacity,
      "price": price,
    };
    try {
      final service = getIt<EventFeedService>();
      final id = widget.event?.communityId;
      if (id == null) {
        body["request_id"] = _requestId;
        final created = await service.createGathering(body);
        await _upload(service, created);
        if (!mounted) return;
        await Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(
            builder: (_) => EventDetailScreen(
              event: CityEvent(
                id: "community:$created",
                title: title,
                category: _category,
                sourceKind: "community",
              ),
            ),
          ),
        );
      } else {
        body["expected_revision"] = widget.event?.revision ?? 0;
        await service.updateGathering(id, body);
        await _upload(service, id);
        if (!mounted) return;
        Navigator.of(context).pop(true);
      }
    } on EventFeedException catch (error) {
      if (!mounted) return;
      setState(() => _busy = false);
      ToastTheme.showError(context, message: eventFeedMessage(error));
    }
  }

  Future<void> _upload(EventFeedService service, String id) async {
    final file = _cover;
    if (file == null) return;
    try {
      final bytes = await file.readAsBytes();
      if (bytes.length > 8 * 1024 * 1024) throw const EventFeedException(400);
      await service.uploadGatheringCover(
        id,
        "data:image/jpeg;base64,${base64Encode(bytes)}",
      );
    } on EventFeedException {
      if (!mounted) return;
      ToastTheme.showError(context, message: L10n.get("events_cover_failed"));
    }
  }

  @override
  Widget build(BuildContext context) {
    final when = _when;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          L10n.get(_editing ? "events_gather_edit" : "events_gather_title"),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          Text(L10n.get("events_gather_intro")),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _busy ? null : _pickCover,
            icon: const Icon(Icons.image_outlined),
            label: Text(
              _cover == null
                  ? L10n.get("events_cover")
                  : L10n.get("events_cover_ready"),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _title,
            maxLength: 200,
            decoration: InputDecoration(
              labelText: L10n.get("events_field_name"),
              hintText: L10n.get("events_field_name_hint"),
            ),
          ),
          TextField(
            controller: _description,
            maxLength: 3000,
            minLines: 3,
            maxLines: 6,
            decoration: InputDecoration(
              labelText: L10n.get("events_field_plan"),
              hintText: L10n.get("events_field_plan_hint"),
            ),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: _category,
            decoration: InputDecoration(
              labelText: L10n.get("events_field_category"),
            ),
            items: [
              for (final category in cityEventCategories)
                DropdownMenuItem(
                  value: category,
                  child: Text(L10n.get("events_cat_$category")),
                ),
            ],
            onChanged: _busy
                ? null
                : (value) {
                    if (value != null) setState(() => _category = value);
                  },
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: _busy ? null : _pickWhen,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                when == null
                    ? L10n.get("events_field_when")
                    : "${L10n.get("events_field_when")}: ${_stamp(when).substring(0, 16)}",
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _venue,
            maxLength: 200,
            decoration: InputDecoration(
              labelText: L10n.get("events_field_venue"),
              hintText: L10n.get("events_field_venue_hint"),
            ),
          ),
          TextField(
            controller: _private,
            maxLength: 500,
            minLines: 2,
            maxLines: 4,
            decoration: InputDecoration(
              labelText: L10n.get("events_field_private"),
              hintText: L10n.get("events_field_private_hint"),
            ),
          ),
          const SizedBox(height: 8),
          Text(L10n.get("events_field_capacity")),
          Row(
            children: [
              IconButton(
                onPressed: _capacity <= 2 || _busy
                    ? null
                    : () => setState(() => _capacity -= 1),
                icon: const Icon(Icons.remove),
              ),
              Text("$_capacity", style: const TextStyle(fontSize: 18)),
              IconButton(
                onPressed: _capacity >= 50 || _busy
                    ? null
                    : () => setState(() => _capacity += 1),
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          TextField(
            controller: _price,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: L10n.get("events_field_price"),
              hintText: L10n.get("events_field_price_hint"),
            ),
          ),
          const SizedBox(height: 8),
          Text(L10n.get("events_join_info")),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _busy ? null : _submit,
            child: Text(
              L10n.get(_editing ? "events_save" : "events_publish"),
            ),
          ),
        ],
      ),
    );
  }
}

const _invalidPrice = Object();

String _stamp(DateTime wall) {
  String two(int value) => value.toString().padLeft(2, "0");
  return "${wall.year}-${two(wall.month)}-${two(wall.day)}T${two(wall.hour)}:${two(wall.minute)}:00+05:00";
}

DateTime _asTashkent(DateTime wall) {
  return DateTime.utc(
    wall.year,
    wall.month,
    wall.day,
    wall.hour,
    wall.minute,
  ).subtract(const Duration(hours: 5));
}

DateTime? _tashkentWall(DateTime? instant) {
  if (instant == null) return null;
  final shifted = instant.toUtc().add(const Duration(hours: 5));
  return DateTime(
    shifted.year,
    shifted.month,
    shifted.day,
    shifted.hour,
    shifted.minute,
  );
}

String _uuidV4() {
  final random = Random.secure();
  final bytes = List<int>.generate(16, (_) => random.nextInt(256));
  bytes[6] = (bytes[6] & 0x0f) | 0x40;
  bytes[8] = (bytes[8] & 0x3f) | 0x80;
  final hex = bytes.map((byte) => byte.toRadixString(16).padLeft(2, "0")).join();
  return "${hex.substring(0, 8)}-${hex.substring(8, 12)}-${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}";
}
