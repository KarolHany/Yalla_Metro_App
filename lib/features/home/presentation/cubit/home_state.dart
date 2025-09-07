part of 'home_cubit.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final String nearestStation;
  final double lat;
  final double lng;
  final double distance;

  const HomeLoaded({
    required this.nearestStation,
    required this.lat,
    required this.lng,
    required this.distance,
  });

  @override
  List<Object> get props => [nearestStation, lat, lng, distance];
}

class HomePlaceFound extends HomeState {
  final String nearestStation;
  final double lat;
  final double lng;
  final double distance;
    final String placeName;

  const HomePlaceFound({
    required this.nearestStation,
    required this.lat,
    required this.lng,
    required this.distance,
    required this.placeName
  });

  @override
  List<Object> get props => [nearestStation, lat, lng, distance , placeName];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}
