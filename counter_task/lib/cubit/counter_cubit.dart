import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterInitial());

  int count = 0;

  increment() {
    count++;
    emit(CounterUpdate(count));
  }

  decrement() {
    count--;
    emit(CounterUpdate(count));
  }

  reset() {
    count = 0;
    emit(CounterUpdate(count));
  }
}
