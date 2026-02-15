import '../../model/doctor.dart';

abstract class DoctorsStates{}

class DoctorsInitial extends DoctorsStates{}
class DoctorsLoading extends DoctorsStates{}
class DoctorsLoaded extends DoctorsStates{
  final List<Doctor> doctors;

  DoctorsLoaded(this.doctors);
}
class DoctorsError extends DoctorsStates{
  final String message;

  DoctorsError(this.message);
}