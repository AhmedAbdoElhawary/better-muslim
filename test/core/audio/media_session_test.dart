import 'package:audio_service/audio_service.dart';
import 'package:better_muslim/core/audio/media_session.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final session = MediaSession.instance;
  final calls = <String>[];
  MediaButtons buttons(String name, {bool skips = false}) => (
    play: () async => calls.add('$name play'),
    pause: () async => calls.add('$name pause'),
    stop: () async => calls.add('$name stop'),
    next: skips ? () async => calls.add('$name next') : null,
    previous: skips ? () async => calls.add('$name previous') : null,
  );
  void publish(Object owner, String name, {required bool playing, bool skips = false}) =>
      session.publish(
        owner,
        buttons: buttons(name, skips: skips),
        item: (id: name, title: name, artist: ''),
        processing: AudioProcessingState.ready,
        playing: playing,
      );

  setUp(calls.clear);

  test(
    'the latest to play owns the buttons, the one before pausing after never hides it',
    () async {
      final (quran, dua) = (Object(), Object());
      publish(quran, 'quran', playing: true, skips: true);
      publish(dua, 'dua', playing: true);
      publish(quran, 'quran', playing: false, skips: true);

      expect(session.mediaItem.value?.id, 'dua');
      expect(session.playbackState.value.controls, [MediaControl.pause]);
      await session.pause();
      expect(calls, ['dua pause']);
    },
  );

  test('the quran keeps previous and next around pause', () async {
    publish(Object(), 'quran', playing: true, skips: true);

    expect(session.playbackState.value.controls, [
      MediaControl.skipToPrevious,
      MediaControl.pause,
      MediaControl.skipToNext,
    ]);
    await session.skipToNext();
    expect(calls, ['quran next']);
  });
}
