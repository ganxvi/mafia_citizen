import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class RulesScreen extends StatelessWidget {
  const RulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MafiaBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Row(
                  children: [
                    const MafiaBackButton(),
                    const Expanded(
                      child: Center(child: SectionTitle(text: 'RULES', fontSize: 26)),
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

              // Rules cards
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: const [
                    _RuleCard(
                      number: '01',
                      title: 'How It Works',
                      icon: '🎯',
                      description:
                          'Players are secretly assigned roles: Mafia, Civilian, Detective, or Doctor. The Mafia tries to eliminate Civilians, while Citizens try to find and vote out the Mafia.',
                    ),
                    SizedBox(height: 14),
                    _RuleCard(
                      number: '02',
                      title: 'Night Phase',
                      icon: '🌙',
                      description:
                          'Everyone closes their eyes. The Moderator wakes up each special role one at a time — Mafia chooses a victim, Detective investigates, Doctor saves someone.',
                    ),
                    SizedBox(height: 14),
                    _RuleCard(
                      number: '03',
                      title: 'Day Discussion',
                      icon: '☀️',
                      description:
                          'Everyone opens their eyes. The Moderator announces what happened during the night. Players discuss, debate, and argue about who the Mafia could be.',
                    ),
                    SizedBox(height: 14),
                    _RuleCard(
                      number: '04',
                      title: 'Voting',
                      icon: '🗳️',
                      description:
                          'Players vote to eliminate a suspect. The player with the most votes is removed. They reveal their role. Repeat until Mafia is eliminated or outnumbers Civilians.',
                    ),
                    SizedBox(height: 14),
                    _RuleCard(
                      number: '05',
                      title: 'Winning',
                      icon: '🏆',
                      description:
                          'Civilians win by eliminating all Mafia members. Mafia wins when their numbers equal or exceed the remaining Civilians.',
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RuleCard extends StatelessWidget {
  final String number;
  final String title;
  final String icon;
  final String description;

  const _RuleCard({
    required this.number,
    required this.title,
    required this.icon,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return BeigeCard(
      padding: const EdgeInsets.all(18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Number badge
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppTheme.bgDarkRed,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppTheme.gold.withOpacity(0.5), width: 1),
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.gold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(icon, style: const TextStyle(fontSize: 18)),
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: const TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.darkRed,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 13,
                    height: 1.5,
                    color: AppTheme.blackText.withOpacity(0.75),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}