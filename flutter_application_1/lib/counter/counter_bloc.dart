import 'package:bloc/bloc.dart';
import 'counter_event.dart';

class CounterState {
  final int count;
  final String tileTitle;
  final String infoText;

  const CounterState({
    required this.count,
    required this.tileTitle,
    required this.infoText,
  });

  factory CounterState.initial() => const CounterState(
        count: 0,
        tileTitle: 'Botón de prendido y apagado',
        infoText: 'Veces que se apretó el botón',
      );

  CounterState copyWith({
    int? count,
    String? tileTitle,
    String? infoText,
  }) {
    return CounterState(
      count: count ?? this.count,
      tileTitle: tileTitle ?? this.tileTitle,
      infoText: infoText ?? this.infoText,
    );
  }
}

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState.initial()) {
    on<CounterIncremented>((event, emit) {
      emit(state.copyWith(
        count: state.count + 1,
        tileTitle: 'Botón presionado',
        infoText: 'Aumentando',
      ));
    });

    on<CounterDecremented>((event, emit) {
      emit(state.copyWith(
        count: state.count - 1,
        tileTitle: 'Botón presionado',
        infoText: 'Disminuyendo',
      ));
    });

    on<CounterReset>((event, emit) {
      emit(CounterState.initial());
    });
  }
}
