import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class LoadHomeData extends HomeEvent {}

class UpdateFeeling extends HomeEvent {
  final String feeling;
  const UpdateFeeling(this.feeling);

  @override
  List<Object> get props => [feeling];
}

class ToggleSymptom extends HomeEvent {
  final String symptom;
  const ToggleSymptom(this.symptom);

  @override
  List<Object> get props => [symptom];
}
