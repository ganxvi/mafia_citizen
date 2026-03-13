import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../model/game_state.dart';
import '../widgets/shared_widgets.dart';
import 'role_reavel.dart';

class PlayerSetupScreen extends StatefulWidget {
  const PlayerSetupScreen({super.key});

  @override
  State<PlayerSetupScreen> createState() => _PlayerSetupScreenState();
}

class _PlayerSetupScreenState extends State<PlayerSetupScreen> {
  int _playerCount = 6;
  int _mafiaCount = 2;
  String? _error;

  int get _maxMafia => (_playerCount / 2).floor() - 1;

  void _validate() {
    setState(() {
      if (_mafiaCount >= (_playerCount / 2)) {
        _error = 'Mafia must be fewer than half the players';
      } else if (_playerCount < 4) {
        _error = 'Need at least 4 players';
      } else {
        _error = null;
      }
    });
  }

  void _continue() {
    _validate();
    if (_error != null) return;

    final game = GameState.create(
      totalPlayers: _playerCount,
      mafiaCount: _mafiaCount,
    );

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RoleRevealScreen(gameState: game)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MafiaBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 16),
                Row(
                  children: [
                    const MafiaBackButton(),
                    const Expanded(
                      child: Center(
                        child: SectionTitle(text: 'SETUP', fontSize: 26),
                      ),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
                const SizedBox(height: 8),
                const GoldDivider(),
                const Spacer(),

                // Player count card
                BeigeCard(
                  child: Column(
                    children: [
                      _buildCounterRow(
                        label: 'How many players?',
                        emoji: '👥',
                        value: _playerCount,
                        min: 4,
                        max: 20,
                        onChanged: (v) {
                          setState(() {
                            _playerCount = v;
                            if (_mafiaCount > _maxMafia) {
                              _mafiaCount = _maxMafia.clamp(1, 99);
                            }
                          });
                          _validate();
                        },
                      ),
                      const SizedBox(height: 16),
                      Container(
                        height: 1,
                        color: AppTheme.gold.withOpacity(0.2),
                      ),
                      const SizedBox(height: 16),
                      _buildCounterRow(
                        label: 'How many mafias?',
                        emoji: '🔫',
                        value: _mafiaCount,
                        min: 1,
                        max: _maxMafia.clamp(1, 99),
                        onChanged: (v) {
                          setState(() => _mafiaCount = v);
                          _validate();
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Role distribution preview
                _buildRolePreview(),

                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.red.withOpacity(0.4)),
                    ),
                    child: Text(
                      _error!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.red,
                        fontFamily: 'Georgia',
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],

                const Spacer(),

                GoldButton(
                  label: 'CONTINUE',
                  icon: Icons.arrow_forward_rounded,
                  onTap: _continue,
                  height: 64,
                  fontSize: 20,
                ),
                const SizedBox(height: 28),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCounterRow({
    required String label,
    required String emoji,
    required int value,
    required int min,
    required int max,
    required ValueChanged<int> onChanged,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(
                fontFamily: 'Georgia',
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AppTheme.blackText,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _CounterButton(
              icon: Icons.remove,
              onTap: value > min ? () => onChanged(value - 1) : null,
            ),
            Container(
              width: 80,
              alignment: Alignment.center,
              child: Text(
                '$value',
                style: const TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.bgDarkRed,
                ),
              ),
            ),
            _CounterButton(
              icon: Icons.add,
              onTap: value < max ? () => onChanged(value + 1) : null,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRolePreview() {
    int detectives = _playerCount - _mafiaCount > 3 ? 1 : 0;
    int doctors = _playerCount - _mafiaCount > 4 ? 1 : 0;
    int civilians = _playerCount - _mafiaCount - detectives - doctors;

    return BeigeCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            'ROLE DISTRIBUTION',
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              color: AppTheme.blackText.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _RoleBadge(emoji: '👤', label: 'Civilian', count: civilians),
              _RoleBadge(emoji: '🔫', label: 'Mafia', count: _mafiaCount),
              if (detectives > 0)
                _RoleBadge(emoji: '🔍', label: 'Detective', count: detectives),
              if (doctors > 0)
                _RoleBadge(emoji: '💊', label: 'Doctor', count: doctors),
            ],
          ),
        ],
      ),
    );
  }
}

class _CounterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _CounterButton({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: onTap != null
              ? AppTheme.bgDarkRed
              : AppTheme.bgDarkRed.withOpacity(0.3),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppTheme.gold.withOpacity(onTap != null ? 0.6 : 0.2),
            width: 1.5,
          ),
        ),
        child: Icon(
          icon,
          color: onTap != null
              ? AppTheme.gold
              : AppTheme.gold.withOpacity(0.3),
          size: 22,
        ),
      ),
    );
  }
}

class _RoleBadge extends StatelessWidget {
  final String emoji;
  final String label;
  final int count;

  const _RoleBadge({
    required this.emoji,
    required this.label,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 22)),
        const SizedBox(height: 4),
        Text(
          '$count',
          style: const TextStyle(
            fontFamily: 'Georgia',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTheme.bgDarkRed,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Georgia',
            fontSize: 10,
            color: AppTheme.blackText.withOpacity(0.5),
          ),
        ),
      ],
    );
  }
}