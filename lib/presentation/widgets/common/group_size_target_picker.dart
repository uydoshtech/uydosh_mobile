import "package:flutter/material.dart";
import "package:uy_dosh/base/localization/l10n.dart";
import "package:uy_dosh/base/utils/haptic_feedback_utils.dart";

/// Six seats. The first is the author and is not a button. The rest set the
/// group size, which still counts the author: two seats means "you and 1".
class GroupSizeTargetPicker extends StatelessWidget {
  const GroupSizeTargetPicker({
    required this.groupSizeTarget,
    required this.onChanged,
    this.scrollController,
    this.height = 120,
    super.key,
  });

  static const int minSize = 2;
  static const int maxSize = 6;

  final int groupSizeTarget;
  final ValueChanged<int> onChanged;

  /// Kept so the edit screen can still pass its wheel controller. The seats
  /// do not scroll.
  final ScrollController? scrollController;
  final double height;

  @override
  Widget build(BuildContext context) {
    final target = groupSizeTarget.clamp(minSize, maxSize);
    final seeking = target - 1;
    final dark = Theme.of(context).brightness == Brightness.dark;
    const border = Color(0xFF22C55E);
    final iconColor = dark ? const Color(0xFF86EFAC) : const Color(0xFF15803D);
    final youLabel = L10n.get("group_size_you");

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          L10n.get("group_size_label"),
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var place = 1; place <= maxSize; place++) ...[
              if (place > 1) const SizedBox(width: 6),
              Expanded(
                child: place == 1
                    ? _YouSeat(
                        border: border,
                        iconColor: iconColor,
                        label: youLabel,
                      )
                    : _SeatButton(
                        included: place <= target,
                        border: border,
                        iconColor: iconColor,
                        label: L10n.plural(
                          "group_size_target_option",
                          place,
                        ),
                        onTap: () {
                          if (place == target) return;
                          HapticFeedbackUtils.impact();
                          onChanged(place);
                        },
                      ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        Text(
          L10n.plural("group_size_seeking", seeking),
          style: const TextStyle(
            color: Color(0xFF22C55E),
            fontSize: 16,
            fontWeight: FontWeight.w700,
            height: 1.3,
          ),
        ),
      ],
    );
  }
}

class _YouSeat extends StatelessWidget {
  const _YouSeat({
    required this.border,
    required this.iconColor,
    required this.label,
  });

  final Color border;
  final Color iconColor;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _SeatDisc(
          border: border,
          iconColor: iconColor,
          icon: Icons.person_outline,
          faded: false,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: iconColor,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            height: 1,
          ),
        ),
      ],
    );
  }
}

class _SeatButton extends StatelessWidget {
  const _SeatButton({
    required this.included,
    required this.border,
    required this.iconColor,
    required this.label,
    required this.onTap,
  });

  final bool included;
  final Color border;
  final Color iconColor;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: included,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: _SeatDisc(
          border: border,
          iconColor: iconColor,
          icon: Icons.person_add_alt_1_outlined,
          faded: !included,
        ),
      ),
    );
  }
}

class _SeatDisc extends StatelessWidget {
  const _SeatDisc({
    required this.border,
    required this.iconColor,
    required this.icon,
    required this.faded,
  });

  final Color border;
  final Color iconColor;
  final IconData icon;
  final bool faded;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: faded ? 0.38 : 1,
      child: Center(
        child: Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF22C55E).withValues(alpha: 0.22),
            border: Border.all(color: border, width: 1.5),
          ),
          child: Icon(icon, size: 20, color: iconColor),
        ),
      ),
    );
  }
}
