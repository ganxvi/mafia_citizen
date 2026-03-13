import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import 'player_setup.dart';
import 'rules_reavel.dart';
import 'roles_screen.dart';

class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({super.key});

  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late List<Animation<double>> _buttonAnims;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _buttonAnims = List.generate(
      3,
      (i) => Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: _animController,
          curve: Interval(0.3 + i * 0.15, 0.7 + i * 0.15,
              curve: Curves.easeOut),
        ),
      ),
    );

    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _navigate(Widget screen) {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MafiaBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              children: [
                const SizedBox(height: 32),

                // Top Banner
                FadeTransition(
                  opacity: Tween<double>(begin: 0, end: 1).animate(
                    CurvedAnimation(
                        parent: _animController,
                        curve: const Interval(0, 0.4)),
                  ),
                  child: Column(
                    children: [
                      const MafiaLogo(size: 110),
                      const SizedBox(height: 16),
                      const SectionTitle(text: 'MAFIA', fontSize: 42),
                      const SizedBox(height: 6),
                      Text(
                        'Daily Delights & Citizen Game',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 13,
                          fontStyle: FontStyle.italic,
                          color: AppTheme.cardBeige.withOpacity(0.75),
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const GoldDivider(),
                    ],
                  ),
                ),

                const Spacer(),

                // Buttons
                _buildAnimatedButton(
                  index: 0,
                  label: 'PLAY',
                  icon: Icons.play_arrow_rounded,
                  onTap: () => _navigate(const PlayerSetupScreen()),
                ),
                const SizedBox(height: 16),
                _buildAnimatedButton(
                  index: 1,
                  label: 'RULES',
                  icon: Icons.menu_book_rounded,
                  onTap: () => _navigate(const RulesScreen()),
                ),
                const SizedBox(height: 16),
                _buildAnimatedButton(
                  index: 2,
                  label: 'ROLES',
                  icon: Icons.people_alt_rounded,
                  onTap: () => _navigate(const RolesScreen()),
                ),

                const Spacer(),

                // Footer
                Text(
                  '✦  A Social Deduction Game  ✦',
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 11,
                    color: AppTheme.gold.withOpacity(0.5),
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedButton({
    required int index,
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return AnimatedBuilder(
      animation: _buttonAnims[index],
      builder: (_, child) => Transform.translate(
        offset: Offset(0, 40 * (1 - _buttonAnims[index].value)),
        child: Opacity(opacity: _buttonAnims[index].value, child: child),
      ),
      child: GoldButton(
        label: label,
        icon: icon,
        onTap: onTap,
        height: 64,
        fontSize: 20,
      ),
    );
  }
}