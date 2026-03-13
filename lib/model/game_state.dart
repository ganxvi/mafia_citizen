import 'dart:math';
import 'role.dart';

class GameState {
  final int totalPlayers;
  final int mafiaCount;
  final List<Role> assignedRoles;
  int currentPlayerIndex;

  GameState({
    required this.totalPlayers,
    required this.mafiaCount,
    required this.assignedRoles,
    this.currentPlayerIndex = 0,
  });

  static GameState create({
    required int totalPlayers,
    required int mafiaCount,
  }) {
    List<Role> roles = [];

    // Add mafia roles
    for (int i = 0; i < mafiaCount; i++) {
      roles.add(Role.mafia);
    }

    // Add special roles if enough players
    int remaining = totalPlayers - mafiaCount;
    if (remaining > 2) {
      roles.add(Role.detective);
      remaining--;
    }
    if (remaining > 2) {
      roles.add(Role.doctor);
      remaining--;
    }

    // Fill rest with civilians
    for (int i = 0; i < remaining; i++) {
      roles.add(Role.civilian);
    }

    // Shuffle
    roles.shuffle(Random());

    return GameState(
      totalPlayers: totalPlayers,
      mafiaCount: mafiaCount,
      assignedRoles: roles,
    );
  }

  Role get currentRole => assignedRoles[currentPlayerIndex];
  bool get isLastPlayer => currentPlayerIndex == totalPlayers - 1;
  int get playersRemaining => totalPlayers - currentPlayerIndex;

  void nextPlayer() {
    if (!isLastPlayer) currentPlayerIndex++;
  }
}