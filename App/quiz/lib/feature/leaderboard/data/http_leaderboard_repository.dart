import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:quiz/core/api/api_config.dart';
import 'package:quiz/feature/leaderboard/domain/entities/leaderboard_entry.dart';
import 'package:quiz/feature/leaderboard/domain/repositories/leaderboard_repository.dart';

class HttpLeaderboardRepository implements LeaderboardRepository {
  HttpLeaderboardRepository({http.Client? client}) : _client = client ?? http.Client();
  final http.Client _client;

  @override
  Future<List<LeaderboardEntry>> fetch({required int limit}) async {
    final base = ApiConfig.baseUri;
    final path = '${base.path.replaceFirst(RegExp(r'/$'), '')}/leaderboard';
    final uri = base.replace(path: path, queryParameters: {'limit': '$limit'});
    final response = await _client.get(uri).timeout(const Duration(seconds: 12));
    if (response.statusCode != 200) throw const FormatException('Leaderboard request failed');
    final body = jsonDecode(response.body);
    if (body is! Map<String, dynamic> || body['leaderboard'] is! List) {
      throw const FormatException('Invalid leaderboard response');
    }
    return (body['leaderboard'] as List)
        .whereType<Map<String, dynamic>>()
        .map(LeaderboardEntry.fromJson)
        .toList(growable: false);
  }
}
