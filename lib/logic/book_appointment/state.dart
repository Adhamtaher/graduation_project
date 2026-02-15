import 'package:graduation_project/model/appointment_model.dart';

abstract class AppointmentState {}

class AppointmentInitial extends AppointmentState {}

class AppointmentLoading extends AppointmentState {}

class AppointmentLoaded extends AppointmentState {
  final Appointment appointment;

  AppointmentLoaded(this.appointment);
}

class AppointmentError extends AppointmentState {
  final String message;
  AppointmentError(this.message);
}
