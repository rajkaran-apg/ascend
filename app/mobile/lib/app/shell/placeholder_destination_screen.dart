import 'package:material_ui/material_ui.dart';

/// Describes a navigable child destination linked from a shell hub screen.
class HubDestinationLink {
  const HubDestinationLink({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
    this.badge,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final String? badge;
}

/// Structural placeholder screen for destinations whose feature logic has NOT
/// been implemented yet (Step 14 strict scope boundary).
class PlaceholderDestinationScreen extends StatelessWidget {
  const PlaceholderDestinationScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.badge,
    this.links = const <HubDestinationLink>[],
    this.onNavigate,
    this.extraAction,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String? badge;
  final List<HubDestinationLink> links;
  final void Function(String route)? onNavigate;
  final Widget? extraAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: colors.primary.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(icon, color: colors.primary, size: 26),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 4,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      title,
                                      style: theme.textTheme.titleLarge,
                                    ),
                                    if (badge != null)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: colors.secondary.withValues(
                                            alpha: 0.14,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            999,
                                          ),
                                        ),
                                        child: Text(
                                          badge!,
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                                color: colors.secondary,
                                                fontWeight: FontWeight.w700,
                                              ),
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Placeholder — not yet implemented',
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: colors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(subtitle, style: theme.textTheme.bodyMedium),
                      if (extraAction != null) ...[
                        const SizedBox(height: 16),
                        extraAction!,
                      ],
                    ],
                  ),
                ),
              ),
              if (links.isNotEmpty) ...[
                const SizedBox(height: 16),
                for (final link in links) ...[
                  Card(
                    child: ListTile(
                      leading: Icon(link.icon, color: colors.primary),
                      title: Wrap(
                        spacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(link.title),
                          if (link.badge != null)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: colors.secondary.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                link.badge!,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colors.secondary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                        ],
                      ),
                      subtitle: Text(link.subtitle),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: onNavigate == null
                          ? null
                          : () => onNavigate!(link.route),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}
