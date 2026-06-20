import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; 
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marketi_nti/favorites_view/favorites_cubit.dart';
import 'package:marketi_nti/home/models/product_model.dart';
import 'package:marketi_nti/cart/cubit/cart_cubit.dart'; 

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.index,
    required this.productModel,
  });
  final int index;
  final ProductModel productModel;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // لجعل النصوص تبدأ من اليسار بشكل متناسق
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(14.r)),
                child: Image.network(
                  productModel.thumbnail ??
                      'https://blocks.astratic.com/img/general-img-landscape.png',
                  height: 120.h,
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
              ),
              Positioned(
                top: 4.r,
                right: 4.r,
                child: CircleAvatar(
                  backgroundColor: Colors.white.withOpacity(0.9),
                  radius: 16.r,
                  child: BlocBuilder<FavoritesCubit, List<ProductModel>>(
                    builder: (context, favoritesList) {
                      final bool isFav = context.read<FavoritesCubit>().isFavorite(productModel);

                      return IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: () {
                          context.read<FavoritesCubit>().toggleFavorite(productModel);
                        },
                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: Colors.red,
                          size: 20, 
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            child: Text(
              productModel.title ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // 🌟 التعديل الجديد: صف يحتوي على السعر وزر الإضافة (+)
          Padding(
            padding: EdgeInsets.only(left: 8.w, right: 4.w, bottom: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // السعر
                Text(
                  productModel.price == null ? '' : '${productModel.price} EGP',
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.blue.shade700,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                
                // ➕ زرار علامة الزائد الأزرق دائرى صغير
                GestureDetector(
                  onTap: () {
                    context.read<CartCubit>().addToCart(productModel);

                    // رسالة تأكيد خفيفة أسفل الشاشة
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${productModel.title} added to cart! 🛒'),
                        backgroundColor: Colors.blue,
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.all(6.w),
                    decoration: const BoxDecoration(
                      color: Colors.blue, // اللون الأزرق للزرار
                      shape: BoxShape.circle, // شكل دائري محترف
                    ),
                    child: Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 18.w, // حجم علامة الـ +
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}