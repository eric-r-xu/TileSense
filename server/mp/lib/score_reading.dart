import 'dart:async';

/// The connected humans share one reading clock and one finite pause allowance
/// per result. Several simultaneous holds spend that allowance only once.
class ScoreReading {
  ScoreReading(this._readingLeft, this._holdLeft, this._changed) {
    _timer = Timer(_readingLeft, finish);
  }

  final void Function() _changed;
  Duration _readingLeft;
  Duration _holdLeft;
  final _elapsed = Stopwatch()..start();
  final _ready = <int>{};
  final _holding = <int>{};
  late Timer _timer;
  final _done = Completer<void>();
  Future<void> get done => _done.future;

  Duration _remaining(Duration budget) {
    final left = budget - _elapsed.elapsed;
    return left.isNegative ? Duration.zero : left;
  }

  Map<String, dynamic> stateFor(int seat) => {
        'ready': _ready.contains(seat),
        'holding': _holding.contains(seat),
        'paused': _holding.isNotEmpty,
        'holdMs': (_holding.isEmpty ? _holdLeft : _remaining(_holdLeft))
            .inMilliseconds,
        'readingMs':
            (_holding.isEmpty ? _remaining(_readingLeft) : _readingLeft)
                .inMilliseconds,
      };

  void setHolding(int seat, bool hold) {
    if (_done.isCompleted || _ready.contains(seat)) return;
    final wasPaused = _holding.isNotEmpty;
    if (hold) {
      if (_holdLeft <= Duration.zero || !_holding.add(seat)) return;
    } else if (!_holding.remove(seat)) {
      return;
    }
    if (wasPaused != _holding.isNotEmpty) {
      _timer.cancel();
      if (wasPaused) {
        _holdLeft = _remaining(_holdLeft);
        _timer = Timer(_readingLeft, finish);
      } else {
        _readingLeft = _remaining(_readingLeft);
        _timer = Timer(_holdLeft, () {
          _holding.clear();
          _holdLeft = Duration.zero;
          _elapsed.reset();
          _timer = Timer(_readingLeft, finish);
          _changed();
        });
      }
      _elapsed.reset();
    }
    _changed();
  }

  void ready(int seat, Iterable<int> connected) {
    if (_done.isCompleted || _ready.contains(seat)) return;
    setHolding(seat, false);
    _ready.add(seat);
    _checkReady(connected);
    if (!_done.isCompleted) _changed();
  }

  void disconnect(int seat, Iterable<int> connected) {
    _ready.remove(seat);
    setHolding(seat, false);
    _checkReady(connected);
  }

  void _checkReady(Iterable<int> connected) {
    if (connected.isNotEmpty && connected.every(_ready.contains)) finish();
  }

  void finish() {
    _timer.cancel();
    if (!_done.isCompleted) _done.complete();
  }
}
