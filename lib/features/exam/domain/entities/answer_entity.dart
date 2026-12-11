import 'package:equatable/equatable.dart';

class AnswerEntity extends Equatable {
  final String key;
  final String answer;

  const AnswerEntity({
    required this.key,
    required this.answer,
  });


  @override
  List<Object?> get props => [key, answer];
}
