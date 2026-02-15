import '../../model/doctor.dart';

abstract class DoctorDetailsStates{}

class DoctorDetailsInitial extends DoctorDetailsStates{}
class DoctorDetailsLoading extends DoctorDetailsStates{}
class DoctorDetailsLoaded extends DoctorDetailsStates{
  final Doctor doctor;

  DoctorDetailsLoaded(this.doctor);
}
class DoctorDetailsError extends DoctorDetailsStates{
  final String message;

  DoctorDetailsError(this.message);
}