import 'package:cine_reel/models/drama_model/drama.dart';

class ContinueWatchingEpisode {
  final Drama? drama;
  final Episode? episode;
  final Duration position;
  final Duration duration;

  ContinueWatchingEpisode({required this.drama, required this.episode, required this.position, required this.duration});

  double get progress => duration.inMilliseconds > 0 ? position.inMilliseconds / duration.inMilliseconds : 0.0;

  Map<String, dynamic> toJson() => {
    "drama": drama?.toJson(),
    "episode": episode?.toJson(),
    "position": position.inMilliseconds,
    "duration": duration.inMilliseconds,
  };

  factory ContinueWatchingEpisode.fromJson(Map<String, dynamic> json) {
    return ContinueWatchingEpisode(
      drama: json["drama"] == null ? null : Drama.fromJson(json["drama"]),
      episode: json["episode"] == null ? null : Episode.fromJson(json["episode"]),
      position: Duration(milliseconds: json["position"] ?? 0),
      duration: Duration(milliseconds: json["duration"] ?? 0),
    );
  }
}
