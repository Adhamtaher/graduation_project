class RegisterModel {
  final String name;
  final String email;
  final String phone;
  final int gender;
  final String password;
  final String passwordConfirmation;

  final String? token;
  final String? username;
  final bool? status;
  final int? code;
  final String? message;

  RegisterModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.gender,
    required this.password,
    required this.passwordConfirmation,

    this.token,
    this.username,
    this.status,
    this.code,
    this.message,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) => RegisterModel(
    name: '',
    email: '',
    phone: '',
    gender: 0,
    password: '',
    passwordConfirmation: '',
    status: json['status'],
    code: json['code'],
    message: json['message'],
    token: json['data']?['token'],
    username: json['data']?['username'],
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'phone': phone,
    'gender': gender,
    'password': password,
    'password_confirmation': passwordConfirmation,
  };
}
