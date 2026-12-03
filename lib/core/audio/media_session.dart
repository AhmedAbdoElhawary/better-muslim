import 'dart:io';

import 'package:audio_service/audio_service.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

/// what the notification's buttons call. no next and previous shows play or pause alone
typedef MediaButtons = ({
  Future<void> Function() play,
  Future<void> Function() pause,
  Future<void> Function() stop,
  Future<void> Function()? next,
  Future<void> Function()? previous,
});

/// the lock screen and the media notification, for the recitation and the duas. audio_service
/// takes one handler for the whole app, so they share it and the latest to start owns it
class MediaSession extends BaseAudioHandler {
  MediaSession._();

  static final instance = MediaSession._();

  Object? _owner;
  MediaButtons? _buttons;

  /// the app icon beside the title
  Uri? _art;

  /// once, from the app's own run, never a background engine. after the cold open's first frame,
  /// the handler keeps what was published before and hands it over
  Future<void> start({required String channel}) async {
    await AudioService.init(
      builder: () => this,
      config: AudioServiceConfig(
        androidNotificationChannelId: 'com.elhawary.bettermuslim.recitation',
        androidNotificationChannelName: channel,
        androidNotificationIcon: 'drawable/ic_notification',
      ),
    );
    _art = await _artwork();
  }

  /// audio_service reads artwork only from a file or the web. written every run, so a new icon
  /// replaces the old one
  static Future<Uri> _artwork() async {
    final data = await rootBundle.load('assets/app_icon/png/play_store_512.png');
    final file = File('${(await getApplicationSupportDirectory()).path}/recitation_art.png');
    await file.writeAsBytes(data.buffer.asUint8List(), flush: true);
    return file.uri;
  }

  /// a loading or playing owner takes over. the one it took it from pausing or stopping after
  /// would hide it, so only the owner's own pause or stop lands
  void publish(
    Object owner, {
    required MediaButtons buttons,
    required ({String id, String title, String artist})? item,
    required AudioProcessingState processing,
    required bool playing,
    Duration position = Duration.zero,
    double speed = 1,
  }) {
    final taking = playing || processing == AudioProcessingState.loading;
    if (owner != _owner && !taking) return;
    _owner = owner;
    _buttons = buttons;
    if (item != null && mediaItem.value?.id != item.id) {
      mediaItem.add(MediaItem(id: item.id, title: item.title, artist: item.artist, artUri: _art));
    }
    final skips = buttons.next != null;
    playbackState.add(
      PlaybackState(
        controls: [
          if (skips) MediaControl.skipToPrevious,
          if (playing) MediaControl.pause else MediaControl.play,
          if (skips) MediaControl.skipToNext,
        ],
        androidCompactActionIndices: skips ? const [0, 1, 2] : const [0],
        processingState: processing,
        playing: playing,
        updatePosition: position,
        speed: speed,
      ),
    );
  }

  @override
  Future<void> play() async => _buttons?.play();

  @override
  Future<void> pause() async => _buttons?.pause();

  @override
  Future<void> skipToNext() async => _buttons?.next?.call();

  @override
  Future<void> skipToPrevious() async => _buttons?.previous?.call();

  @override
  Future<void> stop() async => _buttons?.stop();
}
