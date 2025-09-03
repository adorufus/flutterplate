import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oneklik/constants/oneklik_colors.dart';
import 'package:oneklik/core/app_routes.dart';
import 'package:oneklik/modules/auth/controllers/login_controller.dart';
import 'package:oneklik/modules/dev_settings/controllers/dev_mode_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    int tapCount = 0;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Banner
            Container(
              width: ScreenUtil().screenWidth,
              decoration: BoxDecoration(color: OneclickColors.darkRed),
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

                  // NIP TextField - Connected to controller
                  Obx(
                        () =>
                        TextField(
                          controller: controller.nipController,
                          decoration: InputDecoration(
                            labelText: 'NIP/NRP',
                            hintText: 'Masukkan NIP atau NRP',
                            border: OutlineInputBorder(),
                            errorText:
                            controller.identifierText.value.isNotEmpty &&
                                !controller.isNipValid.value
                                ? 'NIP must be at least 8 characters'
                                : null,
                            suffixIcon: controller.isNipValid.value
                                ? Icon(Icons.check_circle, color: Colors.green)
                                : controller.identifierText.value.isNotEmpty
                                ? Icon(Icons.error, color: Colors.red)
                                : null,
                          ),
                          keyboardType: TextInputType.text,
                        ),
                  ),

                  SizedBox(height: 16.h),

                  // Password TextField - Connected to controller
                  Obx(
                        () =>
                        TextField(
                          controller: controller.passwordController,
                          obscureText: !controller.isPasswordVisible.value,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            hintText: 'Masukkan password',
                            border: OutlineInputBorder(),
                            errorText:
                            controller.passwordText.value.isNotEmpty &&
                                !controller.isPasswordValid.value
                                ? 'Password must be at least 6 characters'
                                : null,
                            suffixIcon: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (controller.isPasswordValid.value)
                                  Icon(Icons.check_circle, color: Colors.green),
                                IconButton(
                                  icon: Icon(
                                    controller.isPasswordVisible.value
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                  onPressed: controller
                                      .togglePasswordVisibility,
                                ),
                              ],
                            ),
                          ),
                        ),
                  ),

                  SizedBox(height: 8.h),

                  Row(
                    children: [
                      Obx(
                            () =>
                            Checkbox(
                              activeColor: OneclickColors.darkBlue,
                              value: controller.rememberMe.value,
                              onChanged: (v) => controller.toggleRememberMe(),
                              materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                            ),
                      ),
                      Text('Ingatkan saya', style: TextStyle(fontSize: 13.sp)),
                      Spacer(),
                      GestureDetector(
                        onTap: controller.onForgotPassword,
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

                  SizedBox(height: 16.h),

                  // Error message display
                  Obx(
                        () =>
                    controller.errorMessage.value.isNotEmpty
                        ? Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(12.w),
                      margin: EdgeInsets.only(bottom: 16.h),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: Colors.red.shade200),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.error_outline,
                            color: Colors.red,
                            size: 20.sp,
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: Text(
                              controller.errorMessage.value,
                              style: TextStyle(
                                color: Colors.red.shade700,
                                fontSize: 12.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                        : SizedBox(),
                  ),

                  // Login Button - Reactive
                  Obx(
                        () =>
                        SizedBox(
                          width: ScreenUtil().screenWidth,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                              controller.isFormValid &&
                                  !controller.isLoading.value
                                  ? OneclickColors.darkBlue
                                  : Colors.grey.shade300,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                            onPressed:
                            controller.isFormValid &&
                                !controller.isLoading.value
                                ? controller.onLogin
                                : null,
                            child: controller.isLoading.value
                                ? SizedBox(
                              height: 20.h,
                              width: 20.w,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                                : Text(
                              'Masuk',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14.sp,
                              ),
                            ),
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
                        onTap: () {
                          // Navigate to sign up
                          Get.toNamed(AppRoutes.registerPath);
                        },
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

                  // Debug info (remove in production)
                  GetX<DevModeController>(builder: (devController) {
                    return devController.showDebugInfo.value ? Column(
                      children: [
                        SizedBox(
                            height: 24.h)
                        ,
                        Container(
                          padding: EdgeInsets.all(12.w),
                          width: ScreenUtil().screenWidth,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Debug Info:',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                'NIP: "${controller.identifierText.value}" (${controller.identifierText.value.length} chars)',
                              ),
                              Text(
                                'Password: "${controller.passwordText.value}" (${controller.passwordText.value.length} chars)',
                              ),
                              Text('NIP Valid: ${controller.isNipValid.value}'),
                              Text(
                                'Password Valid: ${controller.isPasswordValid.value}',
                              ),
                              Text('Form Valid: ${controller.isFormValid}'),
                              Text('Loading: ${controller.isLoading.value}'),
                            ],
                          ),
                        )
                      ],
                    ) : Container();
                  }),
                  // Expanded(child: SizedBox()),
                  SizedBox(
                    width: ScreenUtil().screenWidth,
                    child: Center(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          tapCount++;

                          if (tapCount == 5) {
                            tapCount = 0;
                            Get.toNamed(AppRoutes.devSettingsPath);
                          }
                        },
                        child: Text("Versi aplikasi: 1.0.0"),
                      ),
                    ),
                  ),
                ],
              ),
            ),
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
