import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../model/role.dart';
import '../widgets/shared_widgets.dart';

class RolesScreen extends StatelessWidget {
  const RolesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final roles = Role.allRoles;

    return Scaffold(
      body: MafiaBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Row(
                  children: [
                    const MafiaBackButton(),
                    const Expanded(
                      child: Center(
                          child: SectionTitle(text: 'ROLES', fontSize: 26)),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: GoldDivider(),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: roles.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (_, i) => _RoleInfoCard(role: roles[i]),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleInfoCard extends StatefulWidget {
  final Role role;
  const _RoleInfoCard({required this.role});

  @override
  State<_RoleInfoCard> createState() => _RoleInfoCardState();
}

class _RoleInfoCardState extends State<_RoleInfoCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final role = widget.role;
    final bool isDark = role.type != RoleType.civilian;

    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: role.cardColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
            BoxShadow(
              color: role.accentColor.withOpacity(0.2),
              blurRadius: 12,
            ),
          ],
          border: Border.all(
            color: role.accentColor.withOpacity(0.4),
            width: 1.5,
          ),
        ),
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Emoji badge
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: role.accentColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                        color: role.accentColor.withOpacity(0.4), width: 1),
                  ),
                  child: Center(
                    child: Text(role.emoji,
                        style: const TextStyle(fontSize: 26)),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        role.title,
                        style: TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: role.accentColor,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        role.subtitle,
                        style: TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 13,
                          fontStyle: FontStyle.italic,
                          color: isDark
                              ? Colors.white60
                              : AppTheme.blackText.withOpacity(0.55),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  _expanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: role.accentColor.withOpacity(0.7),
                ),
              ],
            ),
            if (_expanded) ...[
              const SizedBox(height: 14),
              Container(
                height: 1,
                color: role.accentColor.withOpacity(0.2),
              ),
              const SizedBox(height: 12),
              Text(
                role.description,
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 13,
                  height: 1.6,
                  color: isDark
                      ? Colors.white70
                      : AppTheme.blackText.withOpacity(0.75),
                ),
              ),
              const SizedBox(height: 12),
              ...role.abilities.map((ability) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: [
                        Text('✦',
                            style: TextStyle(
                                color: role.accentColor, fontSize: 10)),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            ability,
                            style: TextStyle(
                              fontFamily: 'Georgia',
                              fontSize: 12,
                              color: isDark
                                  ? Colors.white60
                                  : AppTheme.blackText.withOpacity(0.65),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
            ],
          ],
        ),
      ),
    );
  }
}