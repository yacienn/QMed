import 'package:flutter/material.dart';
import 'package:quiz/feature/leaderboard/domain/entities/leaderboard_entry.dart';
import 'package:quiz/feature/leaderboard/domain/usecases/load_leaderboard.dart';

class LeaderboardVm extends ChangeNotifier {
  LeaderboardVm({required LoadLeaderboard loadLeaderboard}) : _loadLeaderboard = loadLeaderboard;
  static const int topCount = 15;
  final LoadLeaderboard _loadLeaderboard;

  bool isLoading = false;
  String? errorMessage;
  List<LeaderboardEntry> entries = [];

  Future<void> load() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      entries = await _loadLeaderboard(limit: topCount);
    } catch (_) {
      errorMessage = 'Could not load the leaderboard. Check your connection and try again.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
