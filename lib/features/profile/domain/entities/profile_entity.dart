import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;

  final String? password;

  const ProfileEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    this.password,
  });

  @override
  List<Object?> get props => [id, firstName, lastName, email, phone, password];

  @override
  bool get stringify => false;
}
