import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../model/game_state.dart';
import '../model/role.dart';
import '../widgets/shared_widgets.dart';
import 'main_menu.dart';

class RoleRevealScreen extends StatefulWidget {
  final GameState gameState;
  const RoleRevealScreen({super.key, required this.gameState});

  @override
  State<RoleRevealScreen> createState() => _RoleRevealScreenState();
}

class _RoleRevealScreenState extends State<RoleRevealScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _flipController;
  late Animation<double> _flipAnim;
  bool _revealed = false;
  bool _isFlipping = false;

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _flipAnim = Tween<double>(begin: 0, end: pi).animate(
      CurvedAnimation(parent: _flipController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  Future<void> _tapCard() async {
    if (_isFlipping) return;
    _isFlipping = true;

    if (!_revealed) {
      await _flipController.forward();
      setState(() => _revealed = true);
    } else {
      // Flip back, move to next player
      await _flipController.reverse();
      setState(() => _revealed = false);

      if (widget.gameState.isLastPlayer) {
        _showGameStartDialog();
      } else {
        widget.gameState.nextPlayer();
        setState(() {});
      }
    }
    _isFlipping = false;
  }

  void _showGameStartDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: BeigeCard(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🎭', style: TextStyle(fontSize: 48)),
              const SizedBox(height: 16),
              const SectionTitle(
                text: 'ALL ROLES\nASSIGNED!',
                color: AppTheme.bgDarkRed,
                fontSize: 22,
              ),
              const SizedBox(height: 12),
              Text(
                'The game can now begin.\nGood luck, citizens!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 14,
                  color: AppTheme.blackText.withOpacity(0.7),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              GoldButton(
                label: 'PLAY AGAIN',
                onTap: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const MainMenuScreen()),
                    (_) => false,
                  );
                },
                height: 52,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gs = widget.gameState;
    final playerNum = gs.currentPlayerIndex + 1;
    final role = gs.currentRole;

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
                        child: SectionTitle(text: 'ROLES', fontSize: 22),
                      ),
                    ),
                    // Player counter badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: AppTheme.gold.withOpacity(0.4), width: 1),
                      ),
                      child: Text(
                        '$playerNum/${gs.totalPlayers}',
                        style: const TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 13,
                          color: AppTheme.gold,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const GoldDivider(),
                const Spacer(),

                // Title
                Text(
                  'PLAYER $playerNum',
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 13,
                    letterSpacing: 3,
                    color: AppTheme.gold.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _revealed ? '' : 'CLICK FOR YOUR ROLE',
                  style: const TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1,
                  ),
                ),
                if (_revealed)
                  Text(
                    _revealed ? 'TAP AGAIN WHEN DONE' : '',
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.6),
                      letterSpacing: 1,
                    ),
                  ),

                const SizedBox(height: 32),

                // Flip card
                GestureDetector(
                  onTap: _tapCard,
                  child: AnimatedBuilder(
                    animation: _flipAnim,
                    builder: (_, __) {
                      final angle = _flipAnim.value;
                      final showFront = angle < pi / 2;

                      return Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.identity()
                          ..setEntry(3, 2, 0.001)
                          ..rotateY(angle),
                        child: showFront
                            ? _CardFront()
                            : Transform(
                                alignment: Alignment.center,
                                transform: Matrix4.identity()..rotateY(pi),
                                child: _CardBack(role: role),
                              ),
                      );
                    },
                  ),
                ),

                const Spacer(),

                // Progress dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(gs.totalPlayers, (i) {
                    final bool done = i < gs.currentPlayerIndex;
                    final bool current = i == gs.currentPlayerIndex;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: current ? 20 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: done
                            ? AppTheme.gold
                            : current
                                ? AppTheme.goldLight
                                : Colors.white.withOpacity(0.2),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 28),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CardFront extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 340,
      decoration: BoxDecoration(
        color: AppTheme.cardBeige,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: AppTheme.gold.withOpacity(0.2),
            blurRadius: 20,
          ),
        ],
        border: Border.all(color: AppTheme.gold.withOpacity(0.4), width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Pattern decoration
          const Text('✦  ✦  ✦', style: TextStyle(color: AppTheme.gold, fontSize: 14)),
          const SizedBox(height: 20),
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.bgDarkRed.withOpacity(0.1),
              border:
                  Border.all(color: AppTheme.gold.withOpacity(0.5), width: 2),
            ),
            child: const Center(
              child: Text('🎭', style: TextStyle(fontSize: 44)),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'TAP TO REVEAL',
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.bgDarkRed,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'your secret role',
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 13,
              fontStyle: FontStyle.italic,
              color: AppTheme.bgDarkRed.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 20),
          const Text('✦  ✦  ✦', style: TextStyle(color: AppTheme.gold, fontSize: 14)),
        ],
      ),
    );
  }
}

class _CardBack extends StatelessWidget {
  final Role role;
  const _CardBack({required this.role});

  @override
  Widget build(BuildContext context) {
    final bool isDark = role.type != RoleType.civilian;

    return Container(
      width: double.infinity,
      height: 340,
      decoration: BoxDecoration(
        color: role.cardColor,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: role.accentColor.withOpacity(0.25),
            blurRadius: 20,
          ),
        ],
        border: Border.all(color: role.accentColor.withOpacity(0.5), width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '✦  ✦  ✦',
            style: TextStyle(color: role.accentColor, fontSize: 14),
          ),
          const SizedBox(height: 20),
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: role.accentColor.withOpacity(0.15),
              border: Border.all(
                  color: role.accentColor.withOpacity(0.5), width: 2),
            ),
            child: Center(
              child: Text(role.emoji, style: const TextStyle(fontSize: 44)),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            role.title,
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: role.accentColor,
              letterSpacing: 4,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            role.subtitle,
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 15,
              fontStyle: FontStyle.italic,
              color: isDark ? Colors.white60 : AppTheme.bgDarkRed.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            '✦  ✦  ✦',
            style: TextStyle(color: role.accentColor, fontSize: 14),
          ),
        ],
      ),
    );
  }
}