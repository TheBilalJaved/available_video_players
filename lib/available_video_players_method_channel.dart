import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'available_video_players_platform_interface.dart';

/// An implementation of [AvailableVideoPlayersPlatform] that uses method channels.
class MethodChannelAvailableVideoPlayers extends AvailableVideoPlayersPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('available_video_players');

  @override
  Future<List<Map<String, dynamic>>> getInstalledVideoPlayers() async {
    final List<dynamic> result =
        await methodChannel.invokeMethod('getInstalledVideoPlayers');
    return result.cast<Map<dynamic, dynamic>>().map((app) {
      return <String, dynamic>{
        'appName': app['appName'],
        'packageName': app['packageName'],
        'icon': app['icon'],
      };
    }).toList();
  }
}
