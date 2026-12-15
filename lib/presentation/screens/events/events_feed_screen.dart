import "package:flutter/material.dart";
import "package:intl/intl.dart";
import "package:uy_dosh/base/injection/injection.dart";
import "package:uy_dosh/base/localization/l10n.dart";
import "package:uy_dosh/base/state/authentication_state.dart";
import "package:uy_dosh/base/state/theme_state.dart";
import "package:uy_dosh/base/util/theme_helper.dart";
import "package:uy_dosh/base/util/environment_util.dart";
import "package:uy_dosh/base/utils/haptic_feedback_utils.dart";
import "package:uy_dosh/base/utils/navigation_extensions.dart";
import "package:uy_dosh/domain/models/city_event.dart";
import "package:uy_dosh/presentation/screens/events/create_gathering_screen.dart";
import "package:uy_dosh/domain/services/event_feed_service.dart";
import "package:uy_dosh/presentation/screens/events/event_detail_screen.dart";
import "package:uy_dosh/presentation/widgets/common/toast_theme.dart";
import "package:yandex_mapkit/yandex_mapkit.dart";

class EventsFeedScreen extends StatefulWidget {
  const EventsFeedScreen({
    this.tabVisible = true,
    this.embedded = false,
    super.key,
  });

  final bool tabVisible;
  final bool embedded;

  @override
  State<EventsFeedScreen> createState() => _EventsFeedScreenState();
}

class _EventsFeedScreenState extends State<EventsFeedScreen> {
  final _service = getIt<EventFeedService>();
  final _events = <CityEvent>[];
  final _points = <String, Point>{};
  String? _category;
  int? _nextOffset;
  var _loading = false;
  var _loadingMore = false;
  var _unavailable = false;
  var _failed = false;
  var _started = false;
  var _map = false;
  var _geocoding = false;
  var _generation = 0;

  @override
  void initState() {
    super.initState();
    if (widget.tabVisible) _load(reset: true);
  }

  @override
  void didUpdateWidget(covariant EventsFeedScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.tabVisible && !oldWidget.tabVisible && !_started) {
      _load(reset: true);
    }
  }

  Future<void> _load({required bool reset}) async {
    if (!reset && (_loading || _loadingMore)) return;
    final offset = reset ? 0 : _nextOffset;
    if (!reset && offset == null) return;
    final generation = reset ? ++_generation : _generation;
    setState(() {
      _started = true;
      if (reset) {
        _loading = true;
        _loadingMore = false;
        _failed = false;
        _unavailable = false;
      } else {
        _loadingMore = true;
      }
    });
    try {
      final page = await _service.list(
        category: _category,
        offset: offset ?? 0,
      );
      if (!mounted || generation != _generation) return;
      setState(() {
        if (reset) _events
          ..clear()
          ..addAll(page.events);
        else {
          final seen = _events.map((event) => event.id).toSet();
          _events.addAll(page.events.where((event) => seen.add(event.id)));
        }
        _nextOffset = page.nextOffset;
        _loading = false;
        _loadingMore = false;
      });
      if (_map) unawaitedGeocode();
    } on EventFeedException catch (error) {
      if (!mounted || generation != _generation) return;
      setState(() {
        _loading = false;
        _loadingMore = false;
        _unavailable = error.unavailable;
        _failed = !error.unavailable;
      });
    }
  }

  void unawaitedGeocode() {
    _geocodeMissing();
  }

  Future<void> _geocodeMissing() async {
    if (_geocoding) return;
    _geocoding = true;
    final box = Geometry.fromBoundingBox(
      const BoundingBox(
        northEast: Point(latitude: 41.45, longitude: 69.50),
        southWest: Point(latitude: 41.15, longitude: 69.10),
      ),
    );
    for (final event in List<CityEvent>.from(_events)) {
      final venue = event.venue;
      if (venue == null || _points.containsKey(event.id)) continue;
      try {
        final (_, pending) = await YandexSearch.searchByText(
          searchText: "$venue, Tashkent",
          geometry: box,
          searchOptions: const SearchOptions(
            searchType: SearchType.geo,
            geometry: true,
            resultPageSize: 1,
          ),
        );
        final result = await pending;
        final point = _firstPoint(result.items ?? const []);
        if (point != null && mounted) {
          setState(() => _points[event.id] = point);
        }
      } catch (_) {
        continue;
      }
    }
    _geocoding = false;
  }

  Point? _firstPoint(List<SearchItem> items) {
    for (final item in items) {
      for (final geometry in item.geometry) {
        if (geometry.point != null) return geometry.point;
        final bounds = geometry.boundingBox;
        if (bounds != null) {
          return Point(
            latitude: (bounds.northEast.latitude + bounds.southWest.latitude) / 2,
            longitude: (bounds.northEast.longitude + bounds.southWest.longitude) / 2,
          );
        }
      }
    }
    return null;
  }

  Future<void> _toggleGoing(CityEvent event) async {
    if (event.isCommunity) return;
    if (!AuthenticationState().isAuthenticated) {
      if (!mounted) return;
      context.pushAuthWizard(returnToPreviousRoute: true);
      return;
    }
    final next = !event.viewerGoing;
    final index = _events.indexWhere((item) => item.id == event.id);
    if (index < 0) return;
    HapticFeedbackUtils.impact();
    setState(() {
      _events[index] = event.copyWith(
        viewerGoing: next,
        goingCount: (event.goingCount + (next ? 1 : -1)).clamp(0, 1 << 30),
      );
    });
    try {
      final updated = await _service.setGoing(event, next);
      if (!mounted) return;
      setState(() => _events[index] = updated);
    } on EventFeedException {
      if (!mounted) return;
      setState(() => _events[index] = event);
      ToastTheme.showError(context, message: L10n.get("events_error"));
    }
  }

  void _open(CityEvent event) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EventDetailScreen(event: event),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final body = Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: SegmentedButton<bool>(
              segments: [
                ButtonSegment(
                  value: false,
                  label: Text(L10n.get("events_list")),
                  icon: const Icon(Icons.view_list),
                ),
                ButtonSegment(
                  value: true,
                  label: Text(L10n.get("events_map")),
                  icon: const Icon(Icons.map_outlined),
                ),
              ],
              selected: {_map},
              onSelectionChanged: (value) {
                setState(() => _map = value.first);
                if (value.first) _geocodeMissing();
              },
            ),
          ),
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: [
                _chip(null, L10n.get("events_all")),
                for (final category in cityEventCategories)
                  _chip(category, L10n.get("events_cat_$category")),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: OutlinedButton.icon(
              onPressed: () {
                if (!AuthenticationState().isAuthenticated) {
                  context.pushAuthWizard(returnToPreviousRoute: true);
                  return;
                }
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const CreateGatheringScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.group_add_outlined),
              label: Text(L10n.get("events_gather_title")),
            ),
          ),
          Expanded(child: _map ? _buildMap(theme) : _buildList(theme)),
        ],
      );
    if (!widget.embedded) {
      return Scaffold(
        appBar: AppBar(title: Text(L10n.get("events_title"))),
        body: body,
      );
    }
    return Padding(
      padding: EdgeInsets.only(
        top: ThemeState().mainShellGlassExtraTopInset(context),
      ),
      child: body,
    );
  }

  Widget _chip(String? category, String label) {
    final selected = _category == category;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) {
          if (_category == category) return;
          setState(() {
            _category = category;
            _points.clear();
          });
          _load(reset: true);
        },
      ),
    );
  }

  Widget _buildList(ThemeData theme) {
    if (_loading && _events.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_unavailable && _events.isEmpty) {
      return _message(L10n.get("events_unavailable"), theme);
    }
    if (_failed && _events.isEmpty) {
      return _message(
        L10n.get("events_error"),
        theme,
        action: L10n.get("events_retry"),
        onAction: () => _load(reset: true),
      );
    }
    if (_events.isEmpty) {
      return _message(L10n.get("events_empty"), theme);
    }
    return RefreshIndicator(
      onRefresh: () => _load(reset: true),
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
        itemCount: _events.length + (_nextOffset == null ? 0 : 1),
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index >= _events.length) {
            if (!_loadingMore) {
              Future<void>.microtask(() => _load(reset: false));
            }
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          return _EventCard(
            event: _events[index],
            onOpen: () => _open(_events[index]),
            onGoing: () => _toggleGoing(_events[index]),
          );
        },
      ),
    );
  }

  Widget _buildMap(ThemeData theme) {
    final pins = <MapObject>[
      for (final event in _events)
        if (_points[event.id] != null)
          CircleMapObject(
            mapId: MapObjectId("event-${event.id}"),
            circle: Circle(center: _points[event.id]!, radius: 90),
            strokeColor: Colors.white,
            strokeWidth: 2,
            fillColor: theme.colorScheme.primary,
            onTap: (_, _) => _open(event),
          ),
    ];
    return Stack(
      children: [
        YandexMap(
          mapObjects: pins,
          onMapCreated: (controller) {
            controller.moveCamera(
              CameraUpdate.newCameraPosition(
                const CameraPosition(
                  target: Point(latitude: 41.311, longitude: 69.279),
                  zoom: 11,
                ),
              ),
            );
          },
        ),
        if (pins.isEmpty)
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(L10n.get("events_map_missing")),
            ),
          ),
      ],
    );
  }

  Widget _message(
    String text,
    ThemeData theme, {
    String? action,
    VoidCallback? onAction,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text, textAlign: TextAlign.center),
            if (action != null) ...[
              const SizedBox(height: 12),
              TextButton(onPressed: onAction, child: Text(action)),
            ],
          ],
        ),
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({
    required this.event,
    required this.onOpen,
    required this.onGoing,
  });

  final CityEvent event;
  final VoidCallback onOpen;
  final VoidCallback onGoing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final when = eventWhen(event);
    final photo = eventPhotoUrl(event.photoUrl);
    return Material(
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (photo != null)
              Image.network(photo, height: 160, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    L10n.get("events_cat_${event.category}"),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    event.title,
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                  ),
                  if (when != null) ...[
                    const SizedBox(height: 6),
                    Text(when),
                  ],
                  const SizedBox(height: 4),
                  Text(event.venue ?? L10n.get("events_venue_unknown")),
                  const SizedBox(height: 4),
                  Text(eventPrice(event)),
                  const SizedBox(height: 10),
                  if (event.isCommunity)
                    Text(
                      event.spotsLeft == null
                          ? L10n.get("events_gathering")
                          : L10n.getWithParams(
                              "events_spots",
                              params: {"count": "${event.spotsLeft}"},
                            ),
                    )
                  else
                    Align(
                      alignment: Alignment.centerLeft,
                      child: OutlinedButton(
                        onPressed: onGoing,
                        child: Text(
                          event.viewerGoing
                              ? L10n.get("events_not_going")
                              : "${L10n.get("events_im_going")} · ${event.goingCount}",
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String? eventWhen(CityEvent event) {
  final start = event.startsAt?.toLocal();
  if (start == null) return null;
  try {
    return DateFormat("d MMM, HH:mm", L10n.currentLanguage).format(start);
  } catch (_) {
    return DateFormat("d MMM, HH:mm").format(start);
  }
}

String eventPrice(CityEvent event) {
  final amount = event.priceAmount;
  if (amount == null) return L10n.get("events_price_unknown");
  if (amount == 0) return L10n.get("events_free");
  final currency = event.priceCurrency ?? "";
  return "${amount.toString()} $currency".trim();
}

String? eventPhotoUrl(String? path) {
  if (path == null || path.isEmpty) return null;
  if (path.startsWith("http")) return path;
  final base = EnvironmentUtil.basePath.replaceAll(RegExp(r"/+$"), "");
  return "$base$path";
}
