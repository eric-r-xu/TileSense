import 'dart:async';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';

import 'audio_assets.dart';

/// Native playback keeps effects independent of the serial voice channel.
class AudioBackend {
  AudioBackend();

  AudioPlayer? _effectsPlayer;
  AudioPlayer? _voicePlayer;
  AudioPlayer get _effects => _effectsPlayer ??=
      AudioPlayer(playerId: 'tilesense-sfx')..setReleaseMode(ReleaseMode.stop);
  AudioPlayer get _voice =>
      _voicePlayer ??= AudioPlayer(playerId: 'tilesense-voice')
        ..setReleaseMode(ReleaseMode.stop);
  StreamSubscription<void>? _voiceCompleteSub;

  // Only the voice player requests Android audio focus. Effects mix with it.
  static final _mixEffects = AudioContext(
    android: const AudioContextAndroid(audioFocus: AndroidAudioFocus.none),
  );
  Future<AudioPool>? _discardPool;
  bool get _usesDiscardPool => Platform.isAndroid || Platform.isIOS;

  Future<AudioPool> _loadDiscardPool() async {
    try {
      return await AudioPool.create(
        source: AssetSource(discardSoundAsset),
        audioContext: Platform.isAndroid ? _mixEffects : null,
        minPlayers: 2,
        maxPlayers: 2,
      );
    } catch (_) {
      _discardPool = null;
      rethrow;
    }
  }

  Future<void> preload(Iterable<String> paths) async {
    if (_usesDiscardPool && paths.contains(discardSoundAsset)) {
      try {
        await (_discardPool ??= _loadDiscardPool());
      } catch (_) {
        // Preloading is best effort. Playback retries on the next discard.
      }
    }
  }

  /// Native apps are not subject to browser autoplay policy.
  void unlock() {}

  /// Browser-only recovery hook; native audio lifecycle is unchanged.
  void recoverAfterForeground() {}

  Future<void> playEffect(String path, {required double volume}) async {
    if (_usesDiscardPool && path == discardSoundAsset) {
      final pool = await (_discardPool ??= _loadDiscardPool());
      await pool.start(volume: volume);
      return;
    }
    await _effects.play(
      AssetSource(path),
      volume: volume,
      ctx: Platform.isAndroid ? _mixEffects : null,
    );
  }

  Future<void> startVoice(
    String path, {
    required double volume,
    required void Function() onEnded,
  }) async {
    await _voiceCompleteSub?.cancel();
    _voiceCompleteSub = _voice.onPlayerComplete.listen((_) {
      final subscription = _voiceCompleteSub;
      _voiceCompleteSub = null;
      // ignore: discarded_futures
      subscription?.cancel();
      onEnded();
    });
    await _voice.play(AssetSource(path), volume: volume);
  }

  Future<void> dispose() async {
    await _voiceCompleteSub?.cancel();
    await Future.wait([
      if (_discardPool case final pool?) pool.then((p) => p.dispose()),
      if (_effectsPlayer != null) _effectsPlayer!.dispose(),
      if (_voicePlayer != null) _voicePlayer!.dispose(),
    ]);
  }
}
