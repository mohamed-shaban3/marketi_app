import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marketi_nti/cart/cubit/cart_cubit.dart';
import 'package:marketi_nti/cart/models/cart_item_model.dart';
import 'package:marketi_nti/core/app_colors.dart';
import 'package:marketi_nti/navigation/navigation_cubit.dart'; // الـ Cubit

// أضفنا BuildContext context هنا
AppBar customAppBar(BuildContext context) {
  return AppBar(
    leadingWidth: 200.w,
    leading: Row(
      children: [
        const SizedBox(width: 20),
        Container(
          width: 48.w,
          height: 48.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.darkBlue200, width: 4),
          ),
          child: const CircleAvatar(
            radius: 20,
            backgroundImage: AssetImage('assets/images/profile.jpg'),
          ),
        ),
        SizedBox(width: 10.w),
        Text(
          'Hi, Mohamed',
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w500),
        ),
      ],
    ),
    actions: [
      // زر الـ Cart مع الـ Badge الأزرق الأنيق التفاعلي
      IconButton(
        onPressed: () {
          // الاندفاع إلى صفحة السلة (رقم 1 في قائمة الـ Tabs)
          context.read<NavigationCubit>().changeTab(1);
        },
        icon: BlocBuilder<CartCubit, List<CartItemModel>>(
          builder: (context, cartList) {
            return Badge(
              backgroundColor: Colors.blue,
              label: Text(
                cartList.length.toString(), //  يعرض العدد الحقيقي للمنتجات في السلة!
                style: const TextStyle(color: Colors.white, fontSize: 10),
              ),
              child: Icon(Icons.shopping_cart_outlined, color: Colors.blue, size: 26.w),
            );
          },
        ),
      ),
      // زر الإشعارات الأصلي الخاص بك
      Padding(
        padding: const EdgeInsets.only(right: 14.0),
        child: IconButton(
          onPressed: () {},
          icon: Image.asset(
            'assets/images/icons/Icon_awesome-bell.png',
            width: 24.w,
            height: 24.h,
          ),
        ),
      ),
    ],
  );
}
