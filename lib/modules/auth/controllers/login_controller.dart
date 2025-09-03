import 'package:flutter/material.dart';
import 'package:oneklik/app_controller.dart';
import 'package:oneklik/core/services/secure_storage_service.dart';
import 'package:oneklik/modules/dev_settings/controllers/dev_mode_controller.dart';
import 'package:oneklik/remote/repositories/auth_repository.dart';
import 'package:get/get.dart';
import 'package:oneklik/core/app_routes.dart';
import 'package:oneklik/core/services/firebase/firebase_analytic_service.dart';
import 'package:oneklik/core/services/local_storage_service.dart';

class LoginController extends GetxController {
  final AuthRepository authRepository;
  final AppController appController;
  final DevModeController devModeController;

  final FirebaseAnalyticService analyticService =
      Get.find<FirebaseAnalyticService>();
  final LocalStorageService localStorageService =
      Get.find<LocalStorageService>();
  final SecureStorageService secureStorageService = Get.find<SecureStorageService>();

  LoginController(
    this.authRepository,
    this.appController,
    this.devModeController,
  );

  // TextEditingControllers
  final TextEditingController nipController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Reactive variables
  final RxBool isPasswordVisible = false.obs;
  final RxBool isNipValid = false.obs;
  final RxBool isPasswordValid = false.obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxBool rememberMe = false.obs;

  // Reactive text values (optional - for easier access)
  final RxString identifierText = ''.obs;
  final RxString passwordText = ''.obs;

  // Computed reactive variables
  bool get isFormValid => isNipValid.value && isPasswordValid.value;

  RxBool get canLogin =>
      (isNipValid.value && isPasswordValid.value && !isLoading.value).obs;

  @override
  void onInit() {
    super.onInit();
    _setupTextListeners();
  }

  void _setupTextListeners() {
    // NIP field listener
    nipController.addListener(() {
      final text = nipController.text.trim();
      identifierText.value = text;
      isNipValid.value = _validateNip(text);
      _clearErrorMessage();
    });

    // Password field listener
    passwordController.addListener(() {
      final text = passwordController.text;
      passwordText.value = text;
      isPasswordValid.value = _validatePassword(text);
      _clearErrorMessage();
    });
  }

  // Validation methods
  bool _validateNip(String nip) {
    // Add your NIP validation logic here
    return nip.isNotEmpty && nip.length >= 8; // Example: minimum 8 characters
  }

  bool _validatePassword(String password) {
    // Add your password validation logic here
    return password.isNotEmpty &&
        password.length >= 6; // Example: minimum 6 characters
  }

  void _clearErrorMessage() {
    if (errorMessage.value.isNotEmpty) {
      errorMessage.value = '';
    }
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleRememberMe() {
    rememberMe.value = !rememberMe.value;
  }

  void clearForm() {
    nipController.clear();
    passwordController.clear();
    errorMessage.value = '';
  }

  void onLogin() async {
    if (!isFormValid) {
      errorMessage.value = 'Please fill in all required fields correctly';
      return;
    }

    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await authRepository.onLogin({"identifier": identifierText.value, "password": passwordText.value});

      response.fold(
        (error) {
          //handled on the dio interceptor
          print(error);
        },
        (data) async {
          // Log analytics
          analyticService.logEvent('login', parameters: {'method': 'email'});

          // Save token
          await secureStorageService.storeAccessToken(data['access_token']);
          await secureStorageService.storeRefreshToken(data['refresh_token']);
          await secureStorageService.storeUserId(data['user']['id']);
          await secureStorageService.storeUserRole(data['user']['role']);
          await secureStorageService.storeUserNipNrp(data['user']['nip_nrp']);
          await secureStorageService.storeUserEmail(data['user']['email']);
          await secureStorageService.storeUserName(data['user']['name']);
          await secureStorageService.storeLoginStatus(data['user']['status']);

          appController.setIsGuest(false);

          // Navigate to dashboard
          Get.offAllNamed(AppRoutes.dashboardPath);
        },
      );
    } catch (e) {
      errorMessage.value = 'Login failed: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  // Method to handle forgot password
  void onForgotPassword() {
    // Navigate to forgot password screen
    // Get.toNamed(AppRoutes.forgotPasswordPath);
  }

  @override
  void onClose() {
    nipController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
