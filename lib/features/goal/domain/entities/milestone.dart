import 'package:equatable/equatable.dart';

class Milestone extends Equatable {
  final String id;
  final String goalId;
  final int weekNumber;
  final String title;
  final String description;
  final String successCriteria;
  final bool isCompleted;
  final DateTime? weekStartDate;

  const Milestone({
    required this.id,
    required this.goalId,
    required this.weekNumber,
    required this.title,
    required this.description,
    required this.successCriteria,
    this.isCompleted = false,
    this.weekStartDate,
  });

  @override
  List<Object?> get props => [
        id,
        goalId,
        weekNumber,
        title,
        description,
        successCriteria,
        isCompleted,
        weekStartDate
      ];
}
