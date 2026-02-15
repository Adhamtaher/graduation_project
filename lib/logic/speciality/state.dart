import '../../model/speciality_model.dart';

abstract class SpecialityState {}

class SpecialityInitial extends SpecialityState{}

class SpecialityLoading extends SpecialityState {}

class SpecialityLoaded extends SpecialityState {
  final List<Speciality> list;
  SpecialityLoaded(this.list);
}

class SpecialityError extends SpecialityState {
  final String message;
  SpecialityError(this.message);
}
