import 'dart:developer';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketi_nti/cart/cubit/cart_cubit.dart';
import 'package:marketi_nti/config/cache/cache_constants.dart';
import 'package:marketi_nti/config/cache/cache_helper.dart';
import 'package:marketi_nti/core/networking/api_consumer.dart';
import 'package:marketi_nti/core/networking/handle_error.dart';
import 'package:marketi_nti/favorites_view/favorites_cubit.dart';
import 'package:marketi_nti/profile_view/models/profile_view_data_model.dart';
import 'package:meta/meta.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({required this.apiConsumer}) : super(ProfileInitial());
  final ApiConsumer apiConsumer;

  Future<void> getCurruntUserInfo() async {
    if (state is ProfileSuccess) return;
    try {
      emit(ProfileLoading());
      String? token = await CacheHelper.getSecureData(
        key: CacheConstants.accessToken,
      );

      Response response = await apiConsumer.get(token: token!, url: '/auth/me');

      ProfileViewDataModel profileViewDataModel = ProfileViewDataModel.fromJson(
        response.data,
      );
      emit(ProfileSuccess(profileViewDataModel: profileViewDataModel));

      log(profileViewDataModel.fullName!);
    } on DioException catch (e) {
      String errorMessage = handleError(e);
      emit(ProfileFailure(errorMessage: errorMessage));
      // TODO
    }
  }

  Future<void> logOut(BuildContext context) async {
    // 1. مسح البيانات من الكاش
    await CacheHelper.clearAllData();
    if (!context.mounted) return;
    context.read<FavoritesCubit>().resetFavorites();
    context.read<CartCubit>().resetCart();
    emit(ProfileLogoutSuccess());
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/signIn', // تأكد من مطابقة اسم المسار عندك
      (route) => false,
    );
  }

}