import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marketi_nti/auth/widgets/custom_button.dart';
import 'package:marketi_nti/home/widgets/custom_app_bar.dart';
import 'package:marketi_nti/profile_view/cubit/profile_cubit.dart';
import 'package:marketi_nti/profile_view/widgets/profile_info_card.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: customAppBar(context),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 80,
              backgroundColor: Colors.blue.shade50,
            backgroundImage: const AssetImage('assets/images/profile.jpg',
            ),
            ),
            SizedBox(height: 80.h),
            BlocConsumer<ProfileCubit, ProfileState>(
              listener: (context, state) {
                if (state is ProfileLogoutSuccess) {
                  Navigator.pushNamedAndRemoveUntil(context, '/signIn', (route) => false);
                }
              },
              builder: (context, state) {
                if (state is ProfileLoading) {
                  return Skeletonizer(
                    enabled: true,
                    child: Column(
                      children: [
                        ProfileInfoCard(
                          icon: Icons.person_outline,
                          title: "Full Name",
                          value: "",
                        ),
                        ProfileInfoCard(
                          icon: Icons.email_outlined,
                          title: "Email",
                          value: "",
                        ),
                        SizedBox(height: 50.h),
                        ProfileInfoCard(
                          icon: Icons.logout,
                          title: "Log Out",
                          value: "",  
                        ),
                      ],
                    ),
                  );
                } else if (state is ProfileSuccess) {
                  return Column(
                    children: [
                      ProfileInfoCard(
                        icon: Icons.person_outline,
                        title: "Full Name",
                        value: state.profileViewDataModel.fullName ?? "",
                      ),
                      ProfileInfoCard(
                        icon: Icons.email_outlined,
                        title: "Email",
                        value: state.profileViewDataModel.email ?? "",
                      ),

                      SizedBox(height: 50.h),

                      CustomButton(
                        color: Colors.red.shade400,
                        text: "Log Out", 
                        ontap: () {
                          context.read<ProfileCubit>().logOut(context);
                        },
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.logout, color: Colors.white),
                            SizedBox(width: 10),
                            Text(
                              "Log Out",
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                } else if (state is ProfileFailure) {
                  return Center(child: Text(state.errorMessage));
                } else {
                  return const Text('No user info available');
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}