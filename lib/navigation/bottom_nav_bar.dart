import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketi_nti/cart/cart_view.dart';
import 'package:marketi_nti/favorites_view/favorites_view.dart';
import 'package:marketi_nti/home/home_view.dart';
import 'package:marketi_nti/navigation/navigation_cubit.dart';
import 'package:marketi_nti/profile_view/profile_view.dart';


class BottomNavBar extends StatelessWidget {
  BottomNavBar({super.key});

  final List<Widget> _pages = [
     HomeView(),
     CartView(),
     FavoritesView(),
     ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NavigationCubit(),
      child: BlocBuilder<NavigationCubit, int>(
        builder: (context, currentIndex) {
          return Scaffold(
            bottomNavigationBar: BottomNavigationBar(
              onTap: (value) {
                // استدعاء الكيوبت لتغيير الصفحة عند الضغط الأسفل
                context.read<NavigationCubit>().changeTab(value);
              },
              selectedItemColor: Colors.blue,
              currentIndex: currentIndex,
              unselectedItemColor: Colors.grey,
              backgroundColor: Colors.white,
              type: BottomNavigationBarType.fixed,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
                BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
              ],
            ),
            body: _pages[currentIndex],
          );
        },
      ),
    );
  }
}