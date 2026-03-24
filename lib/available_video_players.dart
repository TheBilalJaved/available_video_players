import 'available_video_players_platform_interface.dart';

class AvailableVideoPlayers {
  /// Get installed video players via the platform interface.
  static Future<List<VideoPlayerApp>> getInstalledVideoPlayers() async {
    final result =
        await AvailableVideoPlayersPlatform.instance.getInstalledVideoPlayers();
    return result.map<VideoPlayerApp>((app) {
      return VideoPlayerApp(
        appName: app['appName'],
        packageName: app['packageName'],
        icon: app['icon'] as String?,
      );
    }).toList();
  }
}

class VideoPlayerApp {
  final String appName;
  final String packageName;
  final String? icon; // Base64 encoded icon

  VideoPlayerApp({required this.appName, required this.packageName, this.icon});
}
