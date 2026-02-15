import 'package:cine_reel/common/managers/loggers.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/models/continue_watching_episode.dart';
import 'package:cine_reel/utilities/const_res.dart';

class ContinueWatchingService {
  static const String _storageKey = "continueWatchingList";

  static Future<void> saveEpisode(ContinueWatchingEpisode episode) async {
    final list = await getEpisodes();

    // Remove same dramaId so only one entry per drama
    list.removeWhere((e) => e.drama?.id == episode.drama?.id);

    // Add new one at front
    list.insert(0, episode);

    final trimmed = list.take(Limits.continueWatchingMaxCount).toList();

    final encoded = trimmed.map((e) => e.toJson()).toList();
    await SessionManager.shared.setValue(_storageKey, encoded);
  }

  static Future<List<ContinueWatchingEpisode>> getEpisodes() async {
    final raw = SessionManager.shared.getValue(_storageKey);
    if (raw is List) {
      return raw.whereType<Map<String, dynamic>>().map((e) => ContinueWatchingEpisode.fromJson(e)).toList();
    }
    return [];
  }

  static Future<void> removeEpisode(int episodeId) async {
    final list = await getEpisodes();
    list.removeWhere((e) => e.episode?.id == episodeId);
    await SessionManager.shared.setValue(_storageKey, list.map((e) => e.toJson()).toList());
  }

  static Future<void> clearAll() async {
    await SessionManager.shared.setValue(_storageKey, []);
  }

  static listenContinueWatching(Function(List<ContinueWatchingEpisode> value) onValue) {
    SessionManager.shared.listenValue(_storageKey, (value) {
      if (value is List) {
        try {
          final episodes = value
              .whereType<Map<String, dynamic>>() // make sure each item is a Map
              .map((e) => ContinueWatchingEpisode.fromJson(e))
              .toList();
          onValue(episodes);
        } catch (e, st) {
          Loggers.error("listenContinueWatching parse error: $e\n$st");
          onValue([]);
        }
      } else {
        onValue([]);
      }
    });
  }
}
