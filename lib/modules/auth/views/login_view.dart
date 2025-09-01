import 'package:flutter_screenutil/flutter_screenutil.dart';

// import 'package:oneklik/core/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:oneklik/constants/oneklik_colors.dart';
import 'package:oneklik/modules/auth/controllers/auth_controller.dart';

class LoginView extends GetView<AuthController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Banner
              Container(
                width: ScreenUtil().screenWidth,
                decoration: BoxDecoration(color: OneclickColors.darkGreen),
                padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 24.h),
                child: SafeArea(
                  child: Column(
                    spacing: 20.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundImage: AssetImage(
                          'assets/images/logo/badiklat.png',
                        ),
                        radius: 50.r,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          _LogoCircle('assets/images/matra/bela-negara.png'),
                          SizedBox(width: 8.w),
                          _LogoCircle(
                            'assets/images/matra/manajemen-pertahanan.png',
                          ),
                          SizedBox(width: 8.w),
                          _LogoCircle('assets/images/matra/bahasa.png'),
                          SizedBox(width: 8.w),
                          _LogoCircle('assets/images/matra/tekfunghan.png'),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        'One Klik Pusdiklat',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 33.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 32.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sign in',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    TextField(
                      decoration: InputDecoration(
                        labelText: 'NIP/NRP',
                        hintText: 'Masukkan NIP atau NRP',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.text,
                    ),
                    SizedBox(height: 16.h),
                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Password',
                        hintText: 'Masukkan password',
                        border: OutlineInputBorder(),
                        suffixIcon: Icon(Icons.visibility_off),
                      ),
                      obscureText: true,
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Checkbox(
                          value: false,
                          onChanged: (v) {},
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        Text('Ingatkan saya', style: TextStyle(fontSize: 13.sp)),
                        Spacer(),
                        GestureDetector(
                          onTap: () {},
                          child: Text(
                            'Lupa Password?',
                            style: TextStyle(
                              color: OneclickColors.darkBlue,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    SizedBox(
                      width: ScreenUtil().screenWidth,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: OneclickColors.darkBlue,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          controller.onLogin();
                        },
                        child: Text(
                          'Masuk',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Belum Punya Akun? ',
                          style: TextStyle(fontSize: 13.sp),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Text(
                            'Sign Up',
                            style: TextStyle(
                              color: OneclickColors.darkBlue,
                              fontWeight: FontWeight.bold,
                              fontSize: 13.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                )
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
    );
  }
}

class _LogoCircle extends StatelessWidget {
  final String asset;

  const _LogoCircle(this.asset);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 30.r,
      backgroundColor: Colors.white,
      backgroundImage: AssetImage(asset),
    );
  }
}
