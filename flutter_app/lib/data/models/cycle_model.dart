import 'package:equatable/equatable.dart';

class CycleData extends Equatable {
  final String userName;
  final String dateString;
  final int cycleDay;
  final String phaseName;
  final String fertilityStatus;
  final int periodInDays;
  final Insight insight;
  final Recommendation recommendation;
  final List<String> feelingOptions;
  final List<String> symptomOptions;

  const CycleData({
    required this.userName,
    required this.dateString,
    required this.cycleDay,
    required this.phaseName,
    required this.fertilityStatus,
    required this.periodInDays,
    required this.insight,
    required this.recommendation,
    required this.feelingOptions,
    required this.symptomOptions,
  });

  @override
  List<Object?> get props => [
        userName,
        dateString,
        cycleDay,
        phaseName,
        fertilityStatus,
        periodInDays,
        insight,
        recommendation,
        feelingOptions,
        symptomOptions,
      ];
}

class Insight extends Equatable {
  final String title;
  final String description;

  const Insight({required this.title, required this.description});

  @override
  List<Object?> get props => [title, description];
}

class Recommendation extends Equatable {
  final String title;
  final String subtitle;
  final String imageUrl;

  const Recommendation({
    required this.title,
    required this.subtitle,
    this.imageUrl = '',
  });

  @override
  List<Object?> get props => [title, subtitle, imageUrl];
}
