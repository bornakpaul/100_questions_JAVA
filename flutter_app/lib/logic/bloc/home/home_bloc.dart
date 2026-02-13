import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/cycle_repository.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final CycleRepository repository;

  HomeBloc({required this.repository}) : super(HomeLoading()) {
    on<LoadHomeData>(_onLoadHomeData);
    on<UpdateFeeling>(_onUpdateFeeling);
    on<ToggleSymptom>(_onToggleSymptom);
  }

  Future<void> _onLoadHomeData(
    LoadHomeData event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      final data = await repository.fetchCycleData();
      emit(HomeLoaded(cycleData: data));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  void _onUpdateFeeling(
    UpdateFeeling event,
    Emitter<HomeState> emit,
  ) {
    final state = this.state;
    if (state is HomeLoaded) {
      emit(state.copyWith(selectedFeeling: event.feeling));
    }
  }

  void _onToggleSymptom(
    ToggleSymptom event,
    Emitter<HomeState> emit,
  ) {
    final state = this.state;
    if (state is HomeLoaded) {
      final currentSymptoms = List<String>.from(state.selectedSymptoms);
      if (currentSymptoms.contains(event.symptom)) {
        currentSymptoms.remove(event.symptom);
      } else {
        currentSymptoms.add(event.symptom);
      }
      emit(state.copyWith(selectedSymptoms: currentSymptoms));
    }
  }
}
