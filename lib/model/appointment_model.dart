class Appointment {
  final int doctorId;
  final String startTime;

  Appointment({
    required this.doctorId,
    required this.startTime,
  });

  Map<String, dynamic> toJson() {
    return {
      "doctor_id": doctorId,
      "start_time": startTime,
    };
  }
}
