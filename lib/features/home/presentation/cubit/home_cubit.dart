// features/home/cubit/home_cubit.dart
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:metro_app/features/home/data/models/station_lat_long.dart';
import 'package:http/http.dart' as http;

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  // Fixed coordinates with actual Cairo metro station locations
  final List<Station> stations = [
    // Line 1 (Helwan - El Marg)
    Station(name: 'Helwan', lat: 29.8419, lng: 31.3000),
    Station(name: 'Ain Helwan', lat: 29.8550, lng: 31.3083),
    Station(name: 'Helwan University', lat: 29.8683, lng: 31.3167),
    Station(name: 'Wadi Hof', lat: 29.8817, lng: 31.3250),
    Station(name: 'Hadayek Helwan', lat: 29.8950, lng: 31.3333),
    Station(name: 'El-Maasara', lat: 29.9083, lng: 31.3417),
    Station(name: 'Tora El-Asmant', lat: 29.9217, lng: 31.3500),
    Station(name: 'Kozzika', lat: 29.9350, lng: 31.3583),
    Station(name: 'Tora El-Balad', lat: 29.9483, lng: 31.3667),
    Station(name: 'Sakanat El-Maadi', lat: 29.9617, lng: 31.3750),
    Station(name: 'Maadi', lat: 29.9750, lng: 31.3833),
    Station(name: 'Hadayek El-Maadi', lat: 29.9883, lng: 31.3917),
    Station(name: 'Dar El-Salam', lat: 30.0017, lng: 31.4000),
    Station(name: 'El-Zahraa', lat: 30.0150, lng: 31.4083),
    Station(name: 'Mar Girgis', lat: 30.0283, lng: 31.4167),
    Station(name: 'El-Malek El-Saleh', lat: 30.0417, lng: 31.4250),
    Station(name: 'Al-Sayeda Zeinab', lat: 30.0550, lng: 31.4333),
    Station(name: 'Saad Zaghloul', lat: 30.0683, lng: 31.4417),
    Station(name: 'Sadat', lat: 30.0444, lng: 31.2356), // Tahrir Square
    Station(name: 'Nasser', lat: 30.0500, lng: 31.2500), // Ramses Square
    Station(name: 'Orabi', lat: 30.0556, lng: 31.2583),
    Station(name: 'Al-Shohadaa', lat: 30.0611, lng: 31.2667),
    Station(name: 'Ghamra', lat: 30.0667, lng: 31.2750),
    Station(name: 'El-Demerdash', lat: 30.0722, lng: 31.2833),
    Station(name: 'Manshiet El-Sadr', lat: 30.0778, lng: 31.2917),
    Station(name: 'Kobri El-Qobba', lat: 30.0833, lng: 31.3000),
    Station(name: 'Hammamat El-Qobba', lat: 30.0889, lng: 31.3083),
    Station(name: 'Saray El-Qobba', lat: 30.0944, lng: 31.3167),
    Station(name: 'Hadayeq El-Zaitoun', lat: 30.1000, lng: 31.3250),
    Station(name: 'Helmeyet El-Zaitoun', lat: 30.1056, lng: 31.3333),
    Station(name: 'El-Matareyya', lat: 30.1111, lng: 31.3417),
    Station(name: 'Ain Shams', lat: 30.1167, lng: 31.3500),
    Station(name: 'Ezbet El-Nakhl', lat: 30.1222, lng: 31.3583),
    Station(name: 'El-Marg', lat: 30.1278, lng: 31.3667),
    Station(name: 'New El-Marg', lat: 30.1333, lng: 31.3750),

    // Line 2 (Shobra - El Mounib)
    Station(name: 'Shubra El-Kheima', lat: 30.1278, lng: 31.2417),
    Station(name: 'Kolleyyet El-Zeraa', lat: 30.1167, lng: 31.2500),
    Station(name: 'El-Mezallat', lat: 30.1056, lng: 31.2583),
    Station(name: 'El-Khalafawy', lat: 30.0944, lng: 31.2667),
    Station(name: 'St. Teresa', lat: 30.0833, lng: 31.2750),
    Station(name: 'Rod El-Farag', lat: 30.0722, lng: 31.2833),
    Station(name: 'Massara', lat: 30.0611, lng: 31.2917),
    Station(name: 'Al-Shohadaa', lat: 30.0611, lng: 31.2667), // Already listed
    Station(name: 'Ataba', lat: 30.0500, lng: 31.2583),
    Station(name: 'Mohamed Naguib', lat: 30.0444, lng: 31.2417),
    Station(name: 'Opera', lat: 30.0389, lng: 31.2333),
    Station(name: 'Dokki', lat: 30.0333, lng: 31.2167),
    Station(name: 'Bohooth', lat: 30.0278, lng: 31.2083),
    Station(name: 'Cairo University', lat: 30.0222, lng: 31.2000),
    Station(name: 'Faisal', lat: 30.0167, lng: 31.1917),
    Station(name: 'Giza', lat: 30.0111, lng: 31.1833),
    Station(name: 'Omm El-Misryeen', lat: 30.0056, lng: 31.1750),
    Station(name: 'Sakiat Mekki', lat: 30.0000, lng: 31.1667),
    Station(name: 'El-Mounib', lat: 29.9944, lng: 31.1583),

    // Line 3 (Attaba - Airport)
    Station(name: 'Attaba', lat: 30.0500, lng: 31.2583), // Already listed
    Station(name: 'Bab El-Shaaria', lat: 30.0556, lng: 31.2667),
    Station(name: 'El-Geish', lat: 30.0611, lng: 31.2750),
    Station(name: 'Abdou Pasha', lat: 30.0667, lng: 31.2833),
    Station(name: 'Abbassiya', lat: 30.0722, lng: 31.2917),
    Station(name: 'Cairo Fair', lat: 30.0778, lng: 31.3000),
    Station(name: 'Cairo Stadium', lat: 30.0833, lng: 31.3083),
    Station(name: 'Koleyet El-Banat', lat: 30.0889, lng: 31.3167),
    Station(name: 'Al-Ahram', lat: 30.0944, lng: 31.3250),
    Station(name: 'Haroun', lat: 30.0389, lng: 31.2083), // Dokki area
  ];

  Future<void> getNearestStation() async {
    emit(HomeLoading());
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        emit(HomeError('Location services are disabled.'));
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          emit(HomeError('Location permissions are denied'));
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        emit(HomeError('Location permissions are permanently denied'));
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      Station nearest = findNearestStation(position);
      double distance = Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        nearest.lat,
        nearest.lng,
      ) / 1000;

      emit(
        HomeLoaded(
          nearestStation: nearest.name,
          lat: nearest.lat,
          lng: nearest.lng,
          distance: distance, 
        ),
      );
    } catch (e) {
      emit(HomeError('Could not get location: ${e.toString()}'));
    }
  }

  Station findNearestStation(Position position) {
    Station nearest = stations.first;
    double minDistance = double.maxFinite;

    for (var station in stations) {
      final distance = Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        station.lat,
        station.lng,
      );

      if (distance < minDistance) {
        minDistance = distance;
        nearest = station;
      }
    }
    return nearest;
  }

  Future<void> findNearestStationFromPlace(String placeName) async {
    if (placeName.isEmpty) {
      emit(HomeError('Please enter a place name'));
      return;
    }

    emit(HomeLoading());
    try {
      final locations = await locationFromAddress(placeName);

      if (locations.isEmpty) {
        emit(HomeError('Could not find location for: $placeName'));
        return;
      }

      final location = locations.first;
      final nearest = findNearestStation(
        Position(
          latitude: location.latitude,
          longitude: location.longitude,
          timestamp: DateTime.now(),
          accuracy: 0,
          altitude: 0,
          heading: 0,
          speed: 0,
          speedAccuracy: 0,
          altitudeAccuracy: 0,
          headingAccuracy: 0,
        ),
      );
      
      double distance = Geolocator.distanceBetween(
        location.latitude,
        location.longitude,
        nearest.lat,
        nearest.lng,
      ) / 1000;

      emit(
        HomePlaceFound(
          lat: location.latitude,
          lng: location.longitude,
          nearestStation: nearest.name,
          distance: distance,
          placeName: placeName,
        ),
      );
    } on NoResultFoundException {
      emit(HomeError('No results found for: $placeName'));
    } catch (e) {
      emit(HomeError('Could not find location: ${e.toString()}'));
    }
  }
}