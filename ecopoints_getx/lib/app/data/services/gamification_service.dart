import 'package:get_storage/get_storage.dart';
import '../models/badge.dart';

class GamificationService {
  final _box = GetStorage();

  int get streak => _box.read<int>('streak') ?? 0;
  int get bestStreak => _box.read<int>('bestStreak') ?? 0;
  String get lastDay => _box.read<String>('lastDay') ?? '';

  void registerActivityForToday() {
    final today = _todayIso();
    if (lastDay == today) return;

    if (lastDay.isEmpty) {
      _box.write('streak', 1);
    } else {
      final d = DateTime.parse(_normalizeIso(lastDay));
      final diff = DateTime.now()
          .difference(DateTime(d.year, d.month, d.day))
          .inDays;
      final newStreak = (diff == 1) ? streak + 1 : 1;
      _box.write('streak', newStreak);
      if (newStreak > bestStreak) _box.write('bestStreak', newStreak);
    }
    _box.write('lastDay', today);
  }

  String _todayIso() {
    final n = DateTime.now();
    return '${n.year}-${n.month}-${n.day}';
    // formato simple y consistente con el resto del proyecto
  }

  String _normalizeIso(String s) {
    final p = s.split('-').map(int.parse).toList();
    return '${p[0]}-${p[1]}-${p[2]}';
  }

  List<Badge> computeBadges({required int totalPoints}) {
    final unlocked = <Badge>[];
    final s = streak;
    final b = bestStreak;

    final list = <Badge>[
      Badge(
        id: 'streak7',
        title: '7 Días Verdes',
        description: 'Completa 7 días seguidos reciclando',
      ),
      Badge(
        id: 'streak14',
        title: '14 Días Verdes',
        description: 'Completa 14 días seguidos',
      ),
      Badge(
        id: 'points500',
        title: 'Eco-Pro',
        description: 'Acumula 500 puntos',
      ),
      Badge(
        id: 'points1000',
        title: 'Eco-Líder',
        description: 'Acumula 1000 puntos',
      ),
    ];

    for (final bd in list) {
      bool unlock = false;
      if (bd.id == 'streak7' && b >= 7) unlock = true;
      if (bd.id == 'streak14' && b >= 14) unlock = true;
      if (bd.id == 'points500' && totalPoints >= 500) unlock = true;
      if (bd.id == 'points1000' && totalPoints >= 1000) unlock = true;

      if (unlock) {
        bd.unlocked = true;
        bd.unlockedAtIso = _todayIso();
        unlocked.add(bd);
      }
    }
    return unlocked;
  }
}
