import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:available_video_players/available_video_players_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  MethodChannelAvailableVideoPlayers platform =
      MethodChannelAvailableVideoPlayers();
  const MethodChannel channel = MethodChannel('available_video_players');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      channel,
      (MethodCall methodCall) async {
        if (methodCall.method == 'getInstalledVideoPlayers') {
          return [
            {'appName': 'VLC', 'packageName': 'org.videolan.vlc', 'icon': null},
          ];
        }
        return null;
      },
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('getInstalledVideoPlayers', () async {
    final result = await platform.getInstalledVideoPlayers();
    expect(result, hasLength(1));
    expect(result.first['appName'], 'VLC');
    expect(result.first['packageName'], 'org.videolan.vlc');
  });
}
