import '../../model/appointment_model.dart';

abstract class AppointmentEvent {}

class BookAppointmentSubmitted extends AppointmentEvent {
  final Appointment request;

  BookAppointmentSubmitted(this.request);
}
