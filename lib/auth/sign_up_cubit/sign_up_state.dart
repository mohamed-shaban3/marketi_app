part of 'sign_up_cubit.dart';

@immutable
sealed class SignUpState {}

final class SignUpInitial extends SignUpState {}

final class SignUpLoading extends SignUpState {}

final class SignUpSuccess extends SignUpState {}

final class SignUpFailure extends SignUpState {
  final String errorMessage;

  SignUpFailure({required this.errorMessage});
}

final class VerifyEmailLoading extends SignUpState {}

final class VerifyEmailSuccess extends SignUpState {}

final class VerifyEmailFailure extends SignUpState {
  final String errorMessage;
  VerifyEmailFailure({required this.errorMessage});
}