import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_app/data/repositories/cycle_repository.dart';
import 'package:flutter_app/logic/bloc/home/home_bloc.dart';
import 'package:flutter_app/logic/bloc/home/home_event.dart';
import 'package:flutter_app/logic/bloc/home/home_state.dart';

void main() {
  group('HomeBloc', () {
    late CycleRepository cycleRepository;

    setUp(() {
      cycleRepository = CycleRepository();
    });

    test('initial state is HomeLoading', () {
      expect(HomeBloc(repository: cycleRepository).state, HomeLoading());
    });

    blocTest<HomeBloc, HomeState>(
      'emits [HomeLoading, HomeLoaded] when LoadHomeData is added',
      build: () => HomeBloc(repository: cycleRepository),
      act: (bloc) => bloc.add(LoadHomeData()),
      wait: const Duration(seconds: 1), // Wait for repository delay
      expect: () => [
        HomeLoading(),
        isA<HomeLoaded>(),
      ],
    );
  });
}
