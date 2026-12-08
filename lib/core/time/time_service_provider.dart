import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:journi/core/time/time_service.dart';

final timeServiceProvider = Provider((ref) => TimeService());

final currentDateProvider = StateProvider<DateTime>((ref) {
  final timeService = ref.read(timeServiceProvider);
  return timeService.getToday();
});
