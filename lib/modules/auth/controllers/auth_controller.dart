import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:oneklik/remote/repositories/auth_repository.dart';
import 'package:get/get.dart';
import 'package:oneklik/core/app_routes.dart';
import 'package:oneklik/core/services/firebase/firebase_analytic_service.dart';
import 'package:oneklik/core/services/local_storage_service.dart';

class AuthController extends GetxController {
  final AuthRepository authRepository;

  final FirebaseAnalyticService analyticService =
  Get.find<FirebaseAnalyticService>();
  final LocalStorageService localStorageService =
  Get.find<LocalStorageService>();

  AuthController(this.authRepository);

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
  final RxString nipText = ''.obs;
  final RxString passwordText = ''.obs;

  // Computed reactive variables
  bool get isFormValid => isNipValid.value && isPasswordValid.value;
  RxBool get canLogin => (isNipValid.value && isPasswordValid.value && !isLoading.value).obs;

  @override
  void onInit() {
    super.onInit();
    _setupTextListeners();
  }

  void _setupTextListeners() {
    // NIP field listener
    nipController.addListener(() {
      final text = nipController.text.trim();
      nipText.value = text;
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
    return password.isNotEmpty && password.length >= 6; // Example: minimum 6 characters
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

      // final response = await authRepository.onLogin();

      // Log analytics
      analyticService.logEvent('login', parameters: {'method': 'email'});

      // Save token
      await localStorageService.saveAny("mock_token", "MockTOken212020102");

      // Navigate to dashboard
      Get.offAllNamed(
          AppRoutes.dashboardPath,
          arguments: {'is_skip_auth': false}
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

// Example usage in Login Widget
class LoginWidget extends StatelessWidget {
  final AuthController controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // NIP TextField
            Obx(() => TextField(
              controller: controller.nipController,
              decoration: InputDecoration(
                labelText: 'NIP',
                border: OutlineInputBorder(),
                errorText: controller.nipText.value.isNotEmpty && !controller.isNipValid.value
                    ? 'NIP must be at least 8 characters'
                    : null,
                suffixIcon: controller.isNipValid.value
                    ? Icon(Icons.check, color: Colors.green)
                    : null,
              ),
            )),

            SizedBox(height: 16),

            // Password TextField
            Obx(() => TextField(
              controller: controller.passwordController,
              obscureText: !controller.isPasswordVisible.value,
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
                errorText: controller.passwordText.value.isNotEmpty && !controller.isPasswordValid.value
                    ? 'Password must be at least 6 characters'
                    : null,
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (controller.isPasswordValid.value)
                      Icon(Icons.check, color: Colors.green),
                    IconButton(
                      icon: Icon(
                        controller.isPasswordVisible.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: controller.togglePasswordVisibility,
                    ),
                  ],
                ),
              ),
            )),

            SizedBox(height: 16),

            // Error message
            Obx(() => controller.errorMessage.value.isNotEmpty
                ? Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.red.shade200),
              ),
              child: Text(
                controller.errorMessage.value,
                style: TextStyle(color: Colors.red),
              ),
            )
                : SizedBox(),
            ),

            SizedBox(height: 24),

            // Login Button
            Obx(() => SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: controller.isFormValid && !controller.isLoading.value
                    ? controller.onLogin
                    : null,
                child: controller.isLoading.value
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text('Login'),
              ),
            )),

            // Character counts (for debugging/info)
            Obx(() => Text(
              'NIP: ${controller.nipText.value.length} chars, '
                  'Password: ${controller.passwordText.value.length} chars',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            )),
          ],
        ),
      ),
    );
  }
}