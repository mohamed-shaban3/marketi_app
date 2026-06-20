import 'package:flutter_bloc/flutter_bloc.dart';

class NavigationCubit extends Cubit<int> {
  NavigationCubit() : super(0); // 0 تعني أن الصفحة الافتتاحية هي Home

  // دالة لتغيير الصفحة بناءً على الـ Index
  void changeTab(int index) => emit(index);
}