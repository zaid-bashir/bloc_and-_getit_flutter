import 'package:bloc_getit_demo/Bloc/counter_event.dart';
import 'package:bloc_getit_demo/Bloc/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// CounterBloc Class Will Manage The Business Logic Of The Events
// Of The Application And Connects Events With States.

class CounterBloc extends Bloc<CounterEvent,CounterState>{

  // Initial State Of The CounterBloc Will Be CounterState With Counter Value 0 as initialisation.
  CounterBloc():super(CounterState(0)){

    // Event Handler For Increment Event
    on<Increment>((event,emit){
      emit(CounterState(state.counter+1));
    });

    // Event Handler For Decrement Event
    on<Decrement>((event,emit){
      emit(CounterState(state.counter-1));
    });
  }
}