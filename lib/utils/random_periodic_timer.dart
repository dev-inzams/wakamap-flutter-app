import 'dart:async';
import 'dart:math';
import 'dart:developer' as dev;

class RandomIntervalTimer {
  final int minMinutes;
  final int maxMinutes;
  final void Function() onTrigger;
  Timer? _timer;
  final Random _random = Random(DateTime.now().millisecondsSinceEpoch);

  RandomIntervalTimer({
    required this.minMinutes,
    required this.maxMinutes,
    required this.onTrigger,
  });

  void _startNewTimer() {
    int randomInterval =
        _random.nextInt(maxMinutes - minMinutes + 1) + minMinutes;

    _timer = Timer(Duration(minutes: randomInterval), () {
      onTrigger();
      _startNewTimer();
    });

    dev.log('Next trigger in $randomInterval minutes');
  }

  void start() {
    _startNewTimer();
  }

  void stop() {
    _timer?.cancel();
  }
}
