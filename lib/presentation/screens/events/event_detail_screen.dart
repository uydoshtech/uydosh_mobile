import "package:flutter/material.dart";
import "package:uy_dosh/base/injection/injection.dart";
import "package:uy_dosh/base/localization/l10n.dart";
import "package:uy_dosh/base/state/authentication_state.dart";
import "package:uy_dosh/base/utils/haptic_feedback_utils.dart";
import "package:uy_dosh/base/utils/navigation_extensions.dart";
import "package:uy_dosh/domain/models/city_event.dart";
import "package:uy_dosh/domain/services/event_feed_service.dart";
import "package:uy_dosh/presentation/screens/events/events_feed_screen.dart";
import "package:uy_dosh/presentation/widgets/common/toast_theme.dart";
import "package:url_launcher/url_launcher.dart";

class EventDetailScreen extends StatefulWidget {
  const EventDetailScreen({required this.event, super.key});

  final CityEvent event;

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  late CityEvent _event = widget.event;
  var _loading = true;
  var _busy = false;
  String? _joinStatus;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final detail = await getIt<EventFeedService>().detail(widget.event);
      if (!mounted) return;
      setState(() {
        _event = detail;
        _loading = false;
      });
    } on EventFeedException {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  Future<void> _toggleGoing() async {
    if (!AuthenticationState().isAuthenticated) {
      context.pushAuthWizard(returnToPreviousRoute: true);
      return;
    }
    setState(() => _busy = true);
    try {
      final updated = await getIt<EventFeedService>().setGoing(
        _event,
        !_event.viewerGoing,
      );
      if (!mounted) return;
      setState(() {
        _event = updated;
        _busy = false;
      });
    } on EventFeedException {
      if (!mounted) return;
      setState(() => _busy = false);
      ToastTheme.showError(context, message: L10n.get("events_error"));
    }
  }

  Future<void> _join() async {
    final id = _event.communityId;
    if (id == null) return;
    if (!AuthenticationState().isAuthenticated) {
      context.pushAuthWizard(returnToPreviousRoute: true);
      return;
    }
    HapticFeedbackUtils.impact();
    setState(() => _busy = true);
    try {
      final status = await getIt<EventFeedService>().joinGathering(id);
      if (!mounted) return;
      setState(() {
        _joinStatus = status;
        _busy = false;
      });
    } on EventFeedException {
      if (!mounted) return;
      setState(() => _busy = false);
      ToastTheme.showError(context, message: L10n.get("events_error"));
    }
  }

  @override
  Widget build(BuildContext context) {
    final photo = eventPhotoUrl(_event.photoUrl);
    final when = eventWhen(_event);
    return Scaffold(
      appBar: AppBar(title: Text(L10n.get("events_title"))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          if (photo != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(photo, height: 200, fit: BoxFit.cover),
            ),
          const SizedBox(height: 12),
          Text(
            L10n.get("events_cat_${_event.category}"),
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _event.title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),
          if (when != null) ...[
            const SizedBox(height: 8),
            Text(when),
          ],
          const SizedBox(height: 4),
          Text(_event.venue ?? L10n.get("events_venue_unknown")),
          const SizedBox(height: 4),
          Text(eventPrice(_event)),
          if (_loading)
            const Padding(
              padding: EdgeInsets.only(top: 24),
              child: Center(child: CircularProgressIndicator()),
            )
          else if ((_event.description ?? "").isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(_event.description!),
          ],
          const SizedBox(height: 20),
          if (_event.isCommunity)
            FilledButton(
              onPressed: _busy || _joinStatus == "pending" || _joinStatus == "approved"
                  ? null
                  : _join,
              child: Text(
                _joinStatus == "approved"
                    ? L10n.get("events_join_approved")
                    : _joinStatus == "pending"
                    ? L10n.get("events_join_pending")
                    : L10n.get("events_join"),
              ),
            )
          else
            FilledButton(
              onPressed: _busy ? null : _toggleGoing,
              child: Text(
                _event.viewerGoing
                    ? L10n.get("events_not_going")
                    : L10n.get("events_im_going"),
              ),
            ),
          if ((_event.registrationUrl ?? "").isNotEmpty) ...[
            const SizedBox(height: 8),
            TextButton(
              onPressed: () {
                final uri = Uri.tryParse(_event.registrationUrl!);
                if (uri != null) launchUrl(uri, mode: LaunchMode.externalApplication);
              },
              child: Text(L10n.get("events_register")),
            ),
          ],
        ],
      ),
    );
  }
}
