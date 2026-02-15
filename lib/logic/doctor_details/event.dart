abstract class DoctorDetailsEvent{}

class GetDoctorDetails extends DoctorDetailsEvent{
  final int doctorId;

  GetDoctorDetails(this.doctorId);
}