

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:marketi_nti/Marketi_nti_app.dart';
import 'package:marketi_nti/config/cache/cache_helper.dart';
import 'package:marketi_nti/core/app_observer.dart';
import 'package:marketi_nti/home/home_view.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppObserver();
  await CacheHelper.init();
  runApp(MarketiNtiApp());
}
