import "package:flutter/material.dart";
import "package:uy_dosh/base/api/client/oauth_api_client.dart";
import "package:uy_dosh/base/injection/injection.dart";
import "package:uy_dosh/base/localization/l10n.dart";

class AdminTelegramClicks extends StatefulWidget {
  const AdminTelegramClicks({super.key});
  @override
  State<AdminTelegramClicks> createState() => _ClicksState();
}

class _ClicksState extends State<AdminTelegramClicks> {
  final rows = <Map<String, dynamic>>[];
  Map<String, dynamic>? summary;
  bool busy = false;
  bool failed = false;
  bool more = false;
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load({bool reset = false}) async {
    if (busy) return;
    setState(() {
      busy = true;
      failed = false;
    });
    try {
      final data = await getIt<IOAuthApiClient>().get<Map<String, dynamic>>(
        "/admin/telegram-clicks",
        (v) => v as Map<String, dynamic>,
        queryParameters: !reset && rows.isNotEmpty
            ? {"before": rows.last["id"]}
            : null,
      );
      if (!mounted) return;
      if (reset) rows.clear();
      rows.addAll((data["items"] as List).cast<Map<String, dynamic>>());
      summary = data["summary"] as Map<String, dynamic>;
      more = data["more"] == true;
    } catch (_) {
      failed = true;
    } finally {
      if (mounted)
        setState(() {
          busy = false;
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = summary;
    return Scaffold(
      appBar: AppBar(
        title: Text(L10n.get("telegram_clicks")),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: busy ? null : () => _load(reset: true),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (s != null)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  "${L10n.get('telegram_totals')}\n${s['total']}  /  ${s['users']}  /  ${s['guests']}   ·   UTC+5",
                  textAlign: TextAlign.center,
                ),
              ),
            if (busy) const LinearProgressIndicator(),
            if (failed)
              TextButton(
                onPressed: () => _load(reset: true),
                child: Text(L10n.get("telegram_retry")),
              ),
            Expanded(
              child: ListView.builder(
                itemCount: rows.length + (more ? 1 : 0),
                itemBuilder: (context, i) {
                  if (i == rows.length)
                    return TextButton(
                      onPressed: busy ? null : () => _load(),
                      child: Text(L10n.get("telegram_more")),
                    );
                  final r = rows[i];
                  final time = DateTime.parse(r["clicked_at"] as String)
                      .toUtc()
                      .add(const Duration(hours: 5))
                      .toString()
                      .substring(0, 19);
                  final who = r["was_guest"] == true
                      ? L10n.get("telegram_guest")
                      : r["user_id"] == null
                      ? "—"
                      : "${r['name'] ?? ''} · ID ${r['user_id']}";
                  return ListTile(
                    title: Text(who),
                    subtitle: SelectableText(
                      "$time · ${r['platform']}\n№ ${r['listing_id']} · ${r['title'] ?? ''}\n${L10n.get('telegram_owner')} ${r['owner_id']}",
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
