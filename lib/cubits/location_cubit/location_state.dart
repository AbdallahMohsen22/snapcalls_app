import 'package:equatable/equatable.dart';

abstract class LocationState extends Equatable {
  const LocationState();

  @override
  List<Object?> get props => [];
}

class LocationInitial extends LocationState {
  const LocationInitial();
}

class LocationLoading extends LocationState {
  const LocationLoading();
}

class LocationLoaded extends LocationState {

  const LocationLoaded({required this.location});
  final String location;

  @override
  List<Object?> get props => [location];
}

class LocationError extends LocationState {

  const LocationError(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}
