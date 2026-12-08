import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:journi/core/providers/database_provider.dart';
import 'package:journi/features/diary/data/diary_repository.dart';

final diaryRepositoryProvider = Provider<DiaryRepository>(
  (ref) => DiaryRepository(ref.watch(databaseProvider)),
);
