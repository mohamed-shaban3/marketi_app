import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketi_nti/favorites_view/favorites_cubit.dart';
import 'package:marketi_nti/home/models/product_model.dart';
import 'package:marketi_nti/home/widgets/product_card.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Favorites",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: BlocBuilder<FavoritesCubit, List<ProductModel>>(
        builder: (context, favorites) {
          // إذا كانت قائمة المفضلة فارغة
          if (favorites.isEmpty) {
            return const Center(
              child: Text(
                "No Favorites Added Yet!",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),
            );
          }

          // عرض المنتجات المفضلة في شبكة متناسقة
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: favorites.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: .8, // نفس أبعاد الصفحة الرئيسية لضمان ثبات التصميم
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              return ProductCard(
                index: index, // تمرير الـ index المطلوب إجبارياً في الـ ProductCard
                productModel: favorites[index], // عرض بيانات المنتج المفضل
              );
            },
          );
        },
      ),
    );
  }
}