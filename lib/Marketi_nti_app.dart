import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marketi_nti/auth/email_verification_view.dart';
import 'package:marketi_nti/auth/sign_up_cubit/sign_up_cubit.dart';
import 'package:marketi_nti/auth/sign_in_cubit/sign_in_cubit.dart';
import 'package:marketi_nti/auth/sign_up_view.dart';
import 'package:marketi_nti/cart/cubit/cart_cubit.dart';
import 'package:marketi_nti/core/dark_theme.dart' as DarkTheme;
import 'package:marketi_nti/core/networking/api_consumer.dart';
import 'package:marketi_nti/favorites_view/favorites_cubit.dart';
import 'package:marketi_nti/home/cubit/products_cubit.dart';
import 'package:marketi_nti/home/home_view.dart';
import 'package:marketi_nti/navigation/bottom_nav_bar.dart';
import 'package:marketi_nti/on_boarding/on_boarding.dart';
import 'package:marketi_nti/auth/sign_in_view.dart';
import 'package:marketi_nti/profile_view/cubit/profile_cubit.dart';
import 'package:marketi_nti/profile_view/profile_view.dart';

class MarketiNtiApp extends StatelessWidget {
  const MarketiNtiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      // 🌟 التعديل الأساسي: استخدمنا الـ builder علشان نرفع الـ Cubits العامة فوق الـ MaterialApp
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            // 🌍 الـ Cubits دي بقت متاحين في أي شاشة وأي مكان في التطبيق بشكل Global
            BlocProvider(
              create: (context) => FavoritesCubit(),
            ),
            BlocProvider(
              create: (context) => CartCubit(),
            ),
          ],
          child: MaterialApp(
            darkTheme: DarkTheme.darkThemeData(),
            theme: ThemeData(
              appBarTheme: const AppBarTheme(backgroundColor: Colors.white),
            ),
            debugShowCheckedModeBanner: false,
            initialRoute: '/signIn',
            routes: {
              '/signIn': (context) => BlocProvider(
                    create: (context) => SignInCubit(apiConsumer: ApiConsumer()),
                    child: SignInView(),
                  ),
              SignUpView.routeName: (context) => BlocProvider(
                    create: (context) => SignUpCubit(apiConsumer: ApiConsumer()),
                    child: SignUpView(),
                  ),
              EmailVerificationView.routeName: (context) => BlocProvider(
                    create: (context) => SignUpCubit(apiConsumer: ApiConsumer()),
                    child: EmailVerificationView(
                      email: ModalRoute.of(context)!.settings.arguments as String,
                    ),
                  ),
              '/profile': (context) => BlocProvider(
                    create: (context) =>
                        ProfileCubit(apiConsumer: ApiConsumer())..getCurruntUserInfo(),
                    child: const ProfileView(),
                  ),
              '/onboarding': (context) => OnBoarding(),
              '/homeView': (context) => BlocProvider(
                    create: (context) => ProductsCubit()..getAllProducts(),
                    child: HomeView(),
                  ),
              '/BottomNavBar': (context) => MultiBlocProvider(
                    providers: [
                      // الـ Providers الخاصة بالشاشات الداخلية فقط يتم إنشاؤها هنا
                      BlocProvider(
                        create: (context) => ProductsCubit()..getAllProducts(),
                      ),
                      BlocProvider(
                        create: (context) => ProfileCubit(apiConsumer: ApiConsumer())..getCurruntUserInfo(),
                      ),
                      // ❌ تم حذف FavoritesCubit و CartCubit من هنا بنجاح لأنهم بقوا Global فوق
                    ],
                    child: BottomNavBar(),
                  ),
            },
          ),
        );
      },
    );
  }
}