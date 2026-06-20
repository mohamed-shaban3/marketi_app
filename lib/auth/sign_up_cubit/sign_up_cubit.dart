import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:marketi_nti/core/networking/api_consumer.dart';
import 'package:marketi_nti/core/networking/handle_error.dart';
import 'package:meta/meta.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit({required this.apiConsumer}) : super(SignUpInitial());

final ApiConsumer apiConsumer;

 Future<void> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName
  }) async {
   try {
   emit(SignUpLoading());
    await apiConsumer.post(
     url: 'auth/register',
     data: {
      "email": email,
      "password": password,
       "firstName": firstName,
       "lastName": lastName,
       },
   );
   emit(SignUpSuccess());
   } on DioException catch (e) {
      emit(SignUpFailure(errorMessage: handleError(e).toString()));
   }
  }

  Future<void> verifyEmail({required String email, required String otp}) async {
  emit(VerifyEmailLoading());
  try {
  
    await apiConsumer.post(
      url: 'auth/verify-email',
      data: {
        "email": email,
        "otp": otp,
      },
    );
    emit(VerifyEmailSuccess());
  } on DioException catch (e) {
    emit(VerifyEmailFailure(errorMessage: handleError(e).toString()));
  }
}

}