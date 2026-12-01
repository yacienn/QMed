import '../entities/leaderboard_entry.dart';
import '../repositories/leaderboard_repository.dart';

class LoadLeaderboard {
  const LoadLeaderboard(this._repository);
  final LeaderboardRepository _repository;
  Future<List<LeaderboardEntry>> call({int limit = 15}) => _repository.fetch(limit: limit.clamp(1, 100).toInt());
}
