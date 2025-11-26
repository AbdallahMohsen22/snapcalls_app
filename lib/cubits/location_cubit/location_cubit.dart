import 'package:bloc/bloc.dart';
import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/core/service/location_service.dart';
import 'package:snapcalls_app/cubits/location_cubit/location_state.dart';

class LocationCubit extends Cubit<LocationState> {
  LocationCubit() : super(const LocationInitial());

  final LocationService _locationService = di<LocationService>();

  Future<void> getLocation() async {
    emit(const LocationLoading());

    try {
      final cached = await CacheHelper.getData(CacheConstants.userLocation);

      if (cached != null && cached is String && cached.isNotEmpty) {
        emit(LocationLoaded(location: cached));
        return;
      }

      final location = await _locationService.getReadableLocation();
      await CacheHelper.setData(CacheConstants.userLocation, location);

      emit(LocationLoaded(location: location));
    } catch (e) {
      emit(LocationError("Unable to get location: $e"));
    }
  }
}
