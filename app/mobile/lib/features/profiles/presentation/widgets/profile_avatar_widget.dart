import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:material_ui/material_ui.dart';

/// Geometric avatar chip matching Milestone 10's local avatar palette.
class ProfileAvatarWidget extends StatelessWidget {
  const ProfileAvatarWidget({
    super.key,
    required this.displayName,
    required this.avatarKey,
    this.size = 44,
    this.showActiveRing = false,
  });

  final String displayName;
  final String avatarKey;
  final double size;
  final bool showActiveRing;

  String _initials(String raw) {
    final parts = raw
        .trim()
        .split(RegExp(r'\s+'))
        .where((String p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'A';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return '${parts.first.characters.first}${parts.last.characters.first}'
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final option = AvatarOption.fromKey(avatarKey);
    final ringColor = Theme.of(context).colorScheme.primary;

    final circle = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [option.primary, option.accent],
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        _initials(displayName),
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.36,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    );

    if (!showActiveRing) return circle;

    return Container(
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: ringColor, width: 2),
      ),
      child: circle,
    );
  }
}
