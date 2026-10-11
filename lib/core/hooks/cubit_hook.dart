// Custom hook to get the Cubit instance
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

T useCubit<T extends Cubit<Object>>() {
  return BlocProvider.of<T>(useContext());
}

// Custom hook to listen to Cubit state changes
D useCubitState<C extends Cubit<D>, D>() {
  final context = useContext();
  final cubit = BlocProvider.of<C>(context);
  return useStream(cubit.stream, initialData: cubit.state).data as D;
}
