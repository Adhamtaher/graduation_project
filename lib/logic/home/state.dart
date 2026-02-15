import '../../model/doctor.dart';

abstract class HomeState {}

class HomeInitial extends HomeState{}

class HomeLoading extends HomeState{}

class HomeLoaded extends HomeState{
  final List<Doctor> doctors;

  HomeLoaded(this.doctors);
}

class HomeError extends HomeState{
  final String message;

  HomeError(this.message);
}
