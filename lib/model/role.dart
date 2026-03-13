import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum RoleType { civilian, mafia, detective, doctor }

class Role {
  final RoleType type;
  final String title;
  final String subtitle;
  final String description;
  final Color cardColor;
  final Color accentColor;
  final String emoji;
  final List<String> abilities;

  const Role({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.cardColor,
    required this.accentColor,
    required this.emoji,
    required this.abilities,
  });

  static const Role civilian = Role(
    type: RoleType.civilian,
    title: 'CIVILIAN',
    subtitle: 'Find The Mafia',
    description:
        'You are an innocent citizen. Work with others to identify and eliminate the Mafia before they outnumber you.',
    cardColor: AppTheme.cardBeige,
    accentColor: AppTheme.civilianGold,
    emoji: '👤',
    abilities: [
      'Vote during the day phase',
      'Discuss and deduce with others',
      'Eliminate suspects by majority vote',
    ],
  );

  static const Role mafia = Role(
    type: RoleType.mafia,
    title: 'MAFIA',
    subtitle: 'Stay Hidden Shhh!!!',
    description:
        'You are part of the secret Mafia. Eliminate civilians at night while pretending to be innocent during the day.',
    cardColor: Color(0xFF2A0A0A),
    accentColor: AppTheme.gold,
    emoji: '🔫',
    abilities: [
      'Eliminate one player each night',
      'Know who your fellow Mafia are',
      'Deceive others during discussions',
    ],
  );

  static const Role detective = Role(
    type: RoleType.detective,
    title: 'DETECTIVE',
    subtitle: 'Investigate players each night',
    description:
        'You are a skilled investigator. Each night, choose one player to investigate and learn if they are Mafia.',
    cardColor: Color(0xFF0A1A2A),
    accentColor: AppTheme.gold,
    emoji: '🔍',
    abilities: [
      'Investigate one player each night',
      'Learn if target is Mafia or not',
      'Guide the group with your findings',
    ],
  );

  static const Role doctor = Role(
    type: RoleType.doctor,
    title: 'DOCTOR',
    subtitle: 'Protect one player each night',
    description:
        'You are a trusted doctor. Each night, choose one player to save. If Mafia targets them, they survive.',
    cardColor: Color(0xFF0A2A1A),
    accentColor: AppTheme.gold,
    emoji: '💊',
    abilities: [
      'Protect one player each night',
      'Can protect yourself once',
      'Saved players survive Mafia attacks',
    ],
  );

  static List<Role> get allRoles => [civilian, mafia, detective, doctor];

  Color get textColor {
    if (type == RoleType.civilian) return AppTheme.blackText;
    return Colors.white;
  }
}