import '../../features/checkin/domain/entities/checkin.dart';

class StreakInfo {
  final int currentStreak;
  final int longestStreak;
  final int graceDaysUsedThisWeek;
  final int graceDaysAllowed;

  StreakInfo({
    required this.currentStreak,
    required this.longestStreak,
    required this.graceDaysUsedThisWeek,
    this.graceDaysAllowed = 1,
  });

  bool get canUseGraceDay => graceDaysUsedThisWeek < graceDaysAllowed;
}

class StreakCalculator {
  /// Calculate streak using the Grace Day logic
  /// (1 grace day allowed per rolling 7 days)
  static StreakInfo calculate(List<CheckIn> history, DateTime today) {
    if (history.isEmpty) {
      return StreakInfo(currentStreak: 0, longestStreak: 0, graceDaysUsedThisWeek: 0);
    }

    // Sort descending by date
    var sortedHistory = List<CheckIn>.from(history)
      ..sort((a, b) => b.date.compareTo(a.date));

    int currentStreak = 0;
    int longestStreak = 0;
    int tempStreak = 0;
    
    // Simple mock logic for MVP: 
    // Normally, this checks date gaps and grace day allocations.
    // For now, if the last checkin is done/partial, streak is active.
    for (var checkin in sortedHistory) {
      if (checkin.status == CheckInStatus.done || checkin.status == CheckInStatus.partial) {
        tempStreak++;
        if (tempStreak > longestStreak) longestStreak = tempStreak;
      } else {
        if (!checkin.usedGraceDay) {
          tempStreak = 0; // Broken
        }
      }
    }

    // Calculate current streak explicitly from 'today' backwards
    DateTime checkDate = DateTime(today.year, today.month, today.day);
    int currentRun = 0;
    int graceUsed = 0;

    for (int i = 0; i < sortedHistory.length; i++) {
        var hDate = DateTime(sortedHistory[i].date.year, sortedHistory[i].date.month, sortedHistory[i].date.day);
        if (hDate.isAtSameMomentAs(checkDate) || hDate.isAtSameMomentAs(checkDate.subtract(const Duration(days: 1)))) {
            if (sortedHistory[i].status == CheckInStatus.skip && sortedHistory[i].usedGraceDay) {
              graceUsed++;
              checkDate = hDate.subtract(const Duration(days: 1));
            } else if (sortedHistory[i].status == CheckInStatus.done || sortedHistory[i].status == CheckInStatus.partial) {
              currentRun++;
              checkDate = hDate.subtract(const Duration(days: 1));
            } else {
              break; 
            }
        } else {
            // Gap found
            break;
        }
    }

    currentStreak = currentRun;

    return StreakInfo(
      currentStreak: currentStreak,
      longestStreak: longestStreak,
      graceDaysUsedThisWeek: graceUsed, // simplified
    );
  }
}
