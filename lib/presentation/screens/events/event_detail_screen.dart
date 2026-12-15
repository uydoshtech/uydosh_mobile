import "package:flutter/material.dart";
import "package:uy_dosh/base/injection/injection.dart";
import "package:uy_dosh/base/localization/l10n.dart";
import "package:uy_dosh/base/state/authentication_state.dart";
import "package:uy_dosh/base/utils/avatar_url_utils.dart";
import "package:uy_dosh/base/utils/haptic_feedback_utils.dart";
import "package:uy_dosh/base/utils/navigation_extensions.dart";
import "package:uy_dosh/domain/models/city_event.dart";
import "package:uy_dosh/domain/services/event_feed_service.dart";
import "package:uy_dosh/presentation/screens/chat/chat_screen.dart";
import "package:uy_dosh/presentation/screens/events/create_gathering_screen.dart";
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
  var _people = false;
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
      setState(() => _joinStatus = status);
      await _load();
      if (!mounted) return;
      setState(() => _busy = false);
    } on EventFeedException catch (error) {
      if (!mounted) return;
      setState(() => _busy = false);
      ToastTheme.showError(context, message: eventFeedMessage(error));
    }
  }

  Future<void> _leave() async {
    final id = _event.communityId;
    if (id == null) return;
    setState(() => _busy = true);
    try {
      await getIt<EventFeedService>().leaveGathering(id);
      if (!mounted) return;
      setState(() => _joinStatus = null);
      await _load();
      if (!mounted) return;
      setState(() => _busy = false);
    } on EventFeedException catch (error) {
      if (!mounted) return;
      setState(() => _busy = false);
      ToastTheme.showError(context, message: eventFeedMessage(error));
    }
  }

  Future<void> _decide(GatheringRequest request, String decision) async {
    final id = _event.communityId;
    if (id == null) return;
    setState(() => _busy = true);
    try {
      await getIt<EventFeedService>().decideGathering(id, request.userId, decision);
      await _load();
      if (!mounted) return;
      setState(() => _busy = false);
    } on EventFeedException catch (error) {
      if (!mounted) return;
      setState(() => _busy = false);
      ToastTheme.showError(context, message: eventFeedMessage(error));
    }
  }

  Future<void> _edit() async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => CreateGatheringScreen(event: _event)),
    );
    if (saved == true) await _load();
  }

  Future<void> _withdraw() async {
    final id = _event.communityId;
    final revision = _event.revision;
    if (id == null || revision == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(L10n.get("events_delete_confirm")),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(L10n.get("events_cancel")),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(L10n.get("events_delete")),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _busy = true);
    try {
      await getIt<EventFeedService>().withdrawGathering(id, revision);
      if (!mounted) return;
      Navigator.of(context).pop();
    } on EventFeedException catch (error) {
      if (!mounted) return;
      setState(() => _busy = false);
      ToastTheme.showError(context, message: eventFeedMessage(error));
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
          else ...[
            if (_event.isCommunity) ...[
              const SizedBox(height: 16),
              SegmentedButton<bool>(
                segments: [
                  ButtonSegment(
                    value: false,
                    label: Text(L10n.get("events_about")),
                  ),
                  ButtonSegment(
                    value: true,
                    label: Text(L10n.get("events_people")),
                  ),
                ],
                selected: {_people},
                onSelectionChanged: (value) => setState(() => _people = value.first),
              ),
            ],
            const SizedBox(height: 16),
            if (_event.isCommunity && _people)
              ..._peopleSection()
            else ...[
              if ((_event.description ?? "").isNotEmpty) Text(_event.description!),
              if ((_event.privateLocation ?? "").isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  L10n.get("events_private_title"),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(_event.privateLocation!),
              ],
              const SizedBox(height: 20),
              ..._actions(),
            ],
          ],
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

  List<Widget> _actions() {
    if (!_event.isCommunity) {
      return [
        FilledButton(
          onPressed: _busy ? null : _toggleGoing,
          child: Text(
            _event.viewerGoing
                ? L10n.get("events_not_going")
                : L10n.get("events_im_going"),
          ),
        ),
      ];
    }
    final status = _joinStatus ?? _event.myStatus;
    final widgets = <Widget>[];
    if (!_event.gatheringOpen) {
      widgets.add(Text(L10n.get("events_closed")));
    } else if (_event.isOwner) {
      widgets.add(Text(L10n.get("events_join_info")));
    } else if (status == "pending" || status == "approved") {
      widgets.add(
        Text(
          L10n.get(
            status == "approved" ? "events_approved" : "events_pending",
          ),
        ),
      );
      widgets.add(const SizedBox(height: 8));
      widgets.add(
        OutlinedButton(
          onPressed: _busy ? null : _leave,
          child: Text(L10n.get("events_leave")),
        ),
      );
    } else if (status == "rejected") {
      widgets.add(Text(L10n.get("events_rejected")));
    } else if (_event.spotsLeft == 0) {
      widgets.add(Text(L10n.get("events_full")));
    } else {
      widgets.add(Text(L10n.get("events_join_info")));
      widgets.add(const SizedBox(height: 8));
      widgets.add(
        FilledButton(
          onPressed: _busy ? null : _join,
          child: Text(L10n.get("events_join")),
        ),
      );
    }
    if (_event.isOwner && _event.status == "published") {
      widgets.add(const SizedBox(height: 8));
      widgets.add(
        OutlinedButton(
          onPressed: _busy ? null : _edit,
          child: Text(L10n.get("events_edit")),
        ),
      );
    }
    if (_event.canDelete && _event.status == "published") {
      widgets.add(const SizedBox(height: 8));
      widgets.add(
        TextButton(
          onPressed: _busy ? null : _withdraw,
          child: Text(L10n.get("events_delete")),
        ),
      );
    }
    final chatId = _event.conversationId;
    if (chatId != null) {
      widgets.add(const SizedBox(height: 8));
      widgets.add(
        TextButton(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => ChatScreen(conversationId: chatId),
              ),
            );
          },
          child: Text(L10n.get("events_open_chat")),
        ),
      );
    }
    return widgets;
  }

  List<Widget> _peopleSection() {
    final left = _event.spotsLeft;
    final total = (_event.capacity ?? 1) - 1;
    final open = _event.gatheringOpen && _event.canManage;
    return [
      if (left != null)
        Text(
          L10n.getWithParams(
            "events_spots_of",
            params: {"left": "$left", "total": "$total"},
          ),
        ),
      const SizedBox(height: 12),
      ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(_event.ownerName ?? L10n.get("events_organizer")),
        subtitle: Text(L10n.get("events_organizer")),
      ),
      if (_event.requests.isEmpty && _event.canManage)
        Text(L10n.get("events_requests_empty"))
      else
        for (final request in _event.requests)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundImage: resolveAvatarUrl(request.avatarUrl) == null
                  ? null
                  : NetworkImage(resolveAvatarUrl(request.avatarUrl)!),
              child: resolveAvatarUrl(request.avatarUrl) == null
                  ? const Icon(Icons.person)
                  : null,
            ),
            title: Text(request.name.isEmpty ? "—" : request.name),
            subtitle: Text(
              L10n.get(
                request.status == "approved"
                    ? "events_confirmed"
                    : "events_waiting",
              ),
            ),
            trailing: !open
                ? null
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (request.status == "pending")
                        IconButton(
                          tooltip: L10n.get("events_approve"),
                          visualDensity: VisualDensity.compact,
                          onPressed: _busy ? null : () => _decide(request, "approved"),
                          icon: const Icon(Icons.check),
                        ),
                      IconButton(
                        tooltip: L10n.get(
                          request.status == "approved"
                              ? "events_remove_person"
                              : "events_reject",
                        ),
                        visualDensity: VisualDensity.compact,
                        onPressed: _busy ? null : () => _decide(request, "rejected"),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
          ),
    ];
  }
}
