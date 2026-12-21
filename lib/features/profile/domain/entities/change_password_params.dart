import 'package:equatable/equatable.dart';

class ChangePasswordParams extends Equatable {
  final String oldPassword;
  final String password;
  final String rePassword;

  const ChangePasswordParams({
    required this.oldPassword,
    required this.password,
    required this.rePassword,
  });

  @override
  List<Object?> get props => [oldPassword, password, rePassword];


  @override
  bool get stringify => false;
}