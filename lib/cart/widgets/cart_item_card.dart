import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marketi_nti/cart/cubit/cart_cubit.dart';
import 'package:marketi_nti/cart/models/cart_item_model.dart';

class CartItemCard extends StatelessWidget {
  final CartItemModel cartItem;

  const CartItemCard({super.key, required this.cartItem});

  @override
  Widget build(BuildContext context) {
    final product = cartItem.product;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          // 1. صورة المنتج مع حواف دائرية خلفية خفيفة
          Container(
            width: 80.w,
            height: 80.h,
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Image.network(
              product.thumbnail ?? '',
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported),
            ),
          ),
          SizedBox(width: 12.w),

          // 2. تفاصيل المنتج (الاسم والسعر والتحكم بالكمية)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.title ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: Colors.black),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Price: ${product.price} EGP',
                  style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade600, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 8.h),
                
                // التحكم بالكمية وحذف المنتج السفلي
                Row(
                  children: [
                    // زرار سلة المهملات للحذف
                    IconButton(
                      onPressed: () {
                        context.read<CartCubit>().removeFromCart(product.id!);
                      },
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const Spacer(),
                    
                    // كونتينر التحكم بالكمية (- 1 +)
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              context.read<CartCubit>().decrementQuantity(product.id!);
                            },
                            icon: const Icon(Icons.remove, size: 16, color: Colors.blue),
                            padding: EdgeInsets.symmetric(horizontal: 8.w),
                            constraints: const BoxConstraints(),
                          ),
                          Text(
                            '${cartItem.quantity}',
                            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: Colors.black),
                          ),
                          IconButton(
                            onPressed: () {
                              context.read<CartCubit>().incrementQuantity(product.id!);
                            },
                            icon: const Icon(Icons.add, size: 16, color: Colors.blue),
                            padding: EdgeInsets.symmetric(horizontal: 8.w),
                            constraints: const BoxConstraints(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}