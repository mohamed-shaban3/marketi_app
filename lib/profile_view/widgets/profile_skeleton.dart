import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileSkeleton extends StatelessWidget {
  const ProfileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Skeleton للصورة الشخصية
        CircleAvatar(radius: 50.r, backgroundColor: Colors.grey.shade300),
        SizedBox(height: 20.h),
        
        // Skeleton للكروت
        ...List.generate(2, (index) => Card(
          margin: EdgeInsets.symmetric(vertical: 8.h),
          child: ListTile(
            leading: Icon(Icons.circle, color: Colors.grey.shade300),
            title: Container(height: 10.h, width: 50.w, color: Colors.grey.shade300),
            subtitle: Container(height: 15.h, color: Colors.grey.shade300),
          ),
        )),
      ],
    );
  }
}