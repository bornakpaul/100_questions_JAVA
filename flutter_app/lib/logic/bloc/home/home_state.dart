import 'package:equatable/equatable.dart';
import '../../../data/models/cycle_model.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final CycleData cycleData;
  final String? selectedFeeling;
  final List<String> selectedSymptoms;

  const HomeLoaded({
    required this.cycleData,
    this.selectedFeeling,
    this.selectedSymptoms = const [],
  });

  HomeLoaded copyWith({
    CycleData? cycleData,
    String? selectedFeeling,
    List<String>? selectedSymptoms,
  }) {
    return HomeLoaded(
      cycleData: cycleData ?? this.cycleData,
      selectedFeeling: selectedFeeling ?? this.selectedFeeling,
      selectedSymptoms: selectedSymptoms ?? this.selectedSymptoms,
    );
  }

  @override
  List<Object?> get props => [cycleData, selectedFeeling, selectedSymptoms];
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}
