import 'package:flutter_test/flutter_test.dart';
import 'package:available_video_players/available_video_players.dart';
import 'package:available_video_players/available_video_players_platform_interface.dart';
import 'package:available_video_players/available_video_players_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockAvailableVideoPlayersPlatform
    with MockPlatformInterfaceMixin
    implements AvailableVideoPlayersPlatform {
  @override
  Future<List<Map<String, dynamic>>> getInstalledVideoPlayers() =>
      Future.value([
        {'appName': 'VLC', 'packageName': 'org.videolan.vlc', 'icon': null},
      ]);
}

void main() {
  final AvailableVideoPlayersPlatform initialPlatform =
      AvailableVideoPlayersPlatform.instance;

  test('$MethodChannelAvailableVideoPlayers is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelAvailableVideoPlayers>());
  });

  test('getInstalledVideoPlayers', () async {
    MockAvailableVideoPlayersPlatform fakePlatform =
        MockAvailableVideoPlayersPlatform();
    AvailableVideoPlayersPlatform.instance = fakePlatform;

    final players = await AvailableVideoPlayers.getInstalledVideoPlayers();
    expect(players, hasLength(1));
    expect(players.first.appName, 'VLC');
    expect(players.first.packageName, 'org.videolan.vlc');
  });
}
