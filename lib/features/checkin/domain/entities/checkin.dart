import 'package:equatable/equatable.dart';

enum CheckInStatus { done, partial, skip }

class CheckIn extends Equatable {
  final String id;
  final String userId;
  final String goalId;
  final CheckInStatus status;
  final String? note;
  final DateTime date;
  final bool usedGraceDay;

  const CheckIn({
    required this.id,
    required this.userId,
    required this.goalId,
    required this.status,
    this.note,
    required this.date,
    this.usedGraceDay = false,
  });

  @override
  List<Object?> get props => [id, userId, goalId, status, note, date, usedGraceDay];
}
