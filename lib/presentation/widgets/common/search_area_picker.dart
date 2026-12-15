import "package:flutter/material.dart";
import "package:geolocator/geolocator.dart";
import "package:uy_dosh/base/localization/l10n.dart";
import "package:uy_dosh/base/utils/haptic_feedback_utils.dart";
import "package:uy_dosh/domain/models/search_area.dart";
import "package:uy_dosh/domain/models/university.dart";
import "package:uy_dosh/domain/services/university_service.dart";
import "package:uy_dosh/presentation/widgets/common/toast_theme.dart";
import "package:yandex_mapkit/yandex_mapkit.dart";

/// Radius map for a group that does not have an apartment yet.
///
/// Tapping the map moves the center, unless a university pins it. The slider
/// sets a radius from 1 to 10 km.
class SearchAreaPicker extends StatefulWidget {
  const SearchAreaPicker({
    required this.area,
    required this.onChanged,
    super.key,
    this.universityMode = false,
    this.accentColor,
  });

  final SearchArea? area;
  final ValueChanged<SearchArea> onChanged;
  final bool universityMode;
  final Color? accentColor;

  @override
  State<SearchAreaPicker> createState() => _SearchAreaPickerState();
}

class _SearchAreaPickerState extends State<SearchAreaPicker> {
  final _queryController = TextEditingController();
  YandexMapController? _mapController;
  List<University> _universities = const [];
  var _loadingUniversities = false;
  var _locating = false;

  @override
  void initState() {
    super.initState();
    if (widget.universityMode) {
      _loadUniversities();
    }
  }

  @override
  void didUpdateWidget(covariant SearchAreaPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.universityMode && !oldWidget.universityMode) {
      _loadUniversities();
    }
    final previous = oldWidget.area;
    final next = widget.area;
    if (next == null || previous == null) return;
    if (previous.latitude != next.latitude ||
        previous.longitude != next.longitude) {
      _moveCamera(next);
    }
  }

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  Future<void> _loadUniversities() async {
    setState(() => _loadingUniversities = true);
    try {
      final universities = await UniversityService().getUniversities();
      if (!mounted) return;
      setState(() {
        _universities = universities.where(_hasCoordinates).toList();
        _loadingUniversities = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loadingUniversities = false);
    }
  }

  bool _hasCoordinates(University university) {
    return _coordinate(university.latitude) != null &&
        _coordinate(university.longitude) != null;
  }

  double? _coordinate(String? value) => double.tryParse((value ?? "").trim());

  List<University> get _visibleUniversities {
    final query = _queryController.text.trim().toLowerCase();
    if (query.isEmpty) return _universities;
    final language = L10n.currentLanguage;
    return _universities.where((university) {
      return university.getLocalizedName(language).toLowerCase().contains(query);
    }).toList();
  }

  void _selectUniversity(University university) {
    final latitude = _coordinate(university.latitude);
    final longitude = _coordinate(university.longitude);
    if (latitude == null || longitude == null) return;
    HapticFeedbackUtils.impact();
    final radius = widget.area?.radiusKm ?? SearchArea.tashkent.radiusKm;
    widget.onChanged(
      SearchArea(
        latitude: latitude,
        longitude: longitude,
        radiusKm: radius,
        universityId: university.id,
        universityName: university.getLocalizedName(L10n.currentLanguage),
      ),
    );
  }

  Future<void> _useCurrentLocation() async {
    if (_locating || widget.universityMode) return;
    setState(() => _locating = true);
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) {
        if (mounted) {
          ToastTheme.showWarning(
            context,
            message: L10n.get("location_services_disabled"),
          );
        }
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (mounted) {
          ToastTheme.showWarning(
            context,
            message: L10n.get("location_permission_denied"),
          );
        }
        return;
      }
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
        timeLimit: const Duration(seconds: 12),
      );
      if (!mounted) return;
      final current = widget.area ?? SearchArea.tashkent;
      widget.onChanged(
        current.copyWith(
          latitude: position.latitude,
          longitude: position.longitude,
          clearUniversity: true,
        ),
      );
    } catch (_) {
      if (mounted) {
        ToastTheme.showWarning(
          context,
          message: L10n.get("location_permission_denied"),
        );
      }
    } finally {
      if (mounted) setState(() => _locating = false);
    }
  }

  void _moveCamera(SearchArea area) {
    final controller = _mapController;
    if (controller == null) return;
    controller.moveCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: Point(latitude: area.latitude, longitude: area.longitude),
          zoom: _zoomForRadius(area.radiusKm),
        ),
      ),
      animation: const MapAnimation(type: MapAnimationType.smooth, duration: 0.25),
    );
  }

  double _zoomForRadius(double radiusKm) {
    if (radiusKm <= 1.5) return 14;
    if (radiusKm <= 3) return 13;
    if (radiusKm <= 6) return 12;
    return 11;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = widget.accentColor ?? theme.colorScheme.primary;
    final area = widget.area;
    final radius = area?.radiusKm ?? SearchArea.tashkent.radiusKm;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.universityMode) ...[
          TextField(
            controller: _queryController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: L10n.get("select_university"),
              prefixIcon: const Icon(Icons.search),
              isDense: true,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 180,
            child: _loadingUniversities
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: _visibleUniversities.length,
                    itemBuilder: (context, index) {
                      final university = _visibleUniversities[index];
                      final selected = area?.universityId == university.id;
                      return ListTile(
                        dense: true,
                        selected: selected,
                        selectedColor: accent,
                        title: Text(
                          university.getLocalizedName(L10n.currentLanguage),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () => _selectUniversity(university),
                      );
                    },
                  ),
          ),
          const SizedBox(height: 12),
        ],
        Row(
          children: [
            Expanded(
              child: Text(
                L10n.getWithParams(
                  "search_area_radius",
                  params: {"km": radius.toStringAsFixed(1)},
                ),
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
            if (!widget.universityMode)
              IconButton(
                tooltip: L10n.get("use_current_location"),
                onPressed: _locating ? null : _useCurrentLocation,
                icon: _locating
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Icon(Icons.my_location, color: accent),
              ),
          ],
        ),
        Slider(
          value: radius.clamp(1, 10),
          min: 1,
          max: 10,
          divisions: 90,
          activeColor: accent,
          label: radius.toStringAsFixed(1),
          onChanged: area == null
              ? null
              : (value) {
                  final next = (value * 10).round() / 10;
                  widget.onChanged(area.copyWith(radiusKm: next));
                },
        ),
        if (area == null)
          Text(
            L10n.get(
              widget.universityMode
                  ? "please_select_university"
                  : "search_area_required",
            ),
            style: TextStyle(color: theme.colorScheme.error),
          )
        else
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: 280,
              child: YandexMap(
                onMapCreated: (controller) {
                  _mapController = controller;
                  _moveCamera(area);
                },
                onMapTap: widget.universityMode
                    ? null
                    : (point) {
                        widget.onChanged(
                          area.copyWith(
                            latitude: point.latitude,
                            longitude: point.longitude,
                            clearUniversity: true,
                          ),
                        );
                      },
                mapObjects: [
                  CircleMapObject(
                    mapId: const MapObjectId("search_area_circle"),
                    circle: Circle(
                      center: Point(
                        latitude: area.latitude,
                        longitude: area.longitude,
                      ),
                      radius: area.radiusKm * 1000,
                    ),
                    strokeColor: accent,
                    strokeWidth: 2,
                    fillColor: accent.withValues(alpha: 0.18),
                  ),
                  PlacemarkMapObject(
                    mapId: const MapObjectId("search_area_center"),
                    point: Point(
                      latitude: area.latitude,
                      longitude: area.longitude,
                    ),
                    opacity: 1,
                  ),
                ],
              ),
            ),
          ),
        if (area != null && !widget.universityMode) ...[
          const SizedBox(height: 6),
          Text(
            L10n.get("search_area_tap_hint"),
            style: TextStyle(
              fontSize: 12,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}
