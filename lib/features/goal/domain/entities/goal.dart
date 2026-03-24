import 'package:equatable/equatable.dart';
import 'milestone.dart';

enum GoalStatus { active, completed, archived }

class Goal extends Equatable {
  final String id;
  final String userId;
  final String title;
  final String originalInput;
  final List<Milestone> milestones;
  final GoalStatus status;
  final int totalWeeks;
  final DateTime createdAt;
  final DateTime? completedAt;

  const Goal({
    required this.id,
    required this.userId,
    required this.title,
    required this.originalInput,
    required this.milestones,
    this.status = GoalStatus.active,
    required this.totalWeeks,
    required this.createdAt,
    this.completedAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        title,
        originalInput,
        milestones,
        status,
        totalWeeks,
        createdAt,
        completedAt
      ];
}
