class Doctor {
  final int id;
  final String name;
  final String phone;
  final String photo;
  final int price;
  final String specialization;
  final int specializationId;
  final String city;
  final int cityId;
  final String degree;
  final String address;

  final String? email;
  final String? gender;
  final String? description;
  final String? startTime;
  final String? endTime;

  Doctor({
    required this.id,
    required this.name,
    required this.phone,
    required this.photo,
    required this.price,
    required this.specialization,
    required this.specializationId,
    required this.city,
    required this.cityId,
    required this.degree,
    required this.address,
    this.email,
    this.gender,
    this.description,
    this.startTime,
    this.endTime,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    final specializationJson = json['specialization'];
    final cityJson = json['city'];

    return Doctor(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      photo: json['photo'] ?? '',
      price: json['appoint_price'] is int
          ? json['appoint_price']
          : int.tryParse(json['appoint_price']?.toString() ?? '0') ?? 0,
      degree: json['degree'] ?? '',
      specialization: specializationJson != null
          ? specializationJson['name'] ?? ''
          : '',
      specializationId: specializationJson != null
          ? specializationJson['id'] ?? 0
          : 0,
      city: cityJson != null ? cityJson['name'] ?? '' : '',
      cityId: cityJson != null ? cityJson['id'] ?? 0 : 0,
      address: json['address'] ?? '',
      email: json['email'],
      gender: json['gender'],
      description: json['description'],
      startTime: json['start_time'],
      endTime: json['end_time'],
    );
  }
}
