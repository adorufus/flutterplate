import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oneklik/modules/auth/widgets/nip_nrp_input_field.dart';

class RegisterController extends GetxController {
  // Text Controllers
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController nrpNipController = TextEditingController();

  // Observable variables for form validation
  final RxString fullNameText = ''.obs;
  final RxString emailText = ''.obs;
  final RxString phoneText = ''.obs;
  final RxString nrpNipText = ''.obs;

  // Validation states
  final RxBool isFullNameValid = false.obs;
  final RxBool isEmailValid = false.obs;
  final RxBool isPhoneValid = false.obs;
  final RxBool isNrpNipValid = false.obs;

  // Form selections
  final RxString selectedGender = 'Laki - laki'.obs;
  final RxString selectedRole = 'Siswa'.obs;
  final RxString selectedAngkatan = ''.obs;
  final RxString selectedPangkat = ''.obs;
  final RxString selectedCorps = ''.obs;
  final RxString selectedGolongan = ''.obs;
  final RxString selectedTipeUnitKerja = ''.obs;
  final RxString selectedUnitKerja = ''.obs;
  final RxString selectedTipeJabatan = ''.obs;
  final RxString selectedJabatan = ''.obs;

  // Loading state
  final RxBool isLoading = false.obs;

  // NIP/NRP validation states
  final Rx<NipNrpState> nipNrpState = NipNrpState.defaultState.obs;
  final RxBool isCheckingNipNrp = false.obs;
  final RxString nipNrpErrorMessage = ''.obs;
  final RxString nipNrpSuccessMessage = ''.obs;

  // Error message
  final RxString errorMessage = ''.obs;

  // Country code for phone
  final RxString selectedCountryCode = '+62'.obs;

  @override
  void onInit() {
    super.onInit();
    
    // Listen to text changes for validation
    fullNameController.addListener(() {
      fullNameText.value = fullNameController.text;
      validateFullName();
    });

    emailController.addListener(() {
      emailText.value = emailController.text;
      validateEmail();
    });

    phoneController.addListener(() {
      phoneText.value = phoneController.text;
      validatePhone();
    });

    nrpNipController.addListener(() {
      nrpNipText.value = nrpNipController.text;
      validateNrpNip();
    });
  }

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    nrpNipController.dispose();
    super.onClose();
  }

  void validateFullName() {
    isFullNameValid.value = fullNameText.value.length >= 3;
  }

  void validateEmail() {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    isEmailValid.value = emailRegex.hasMatch(emailText.value);
  }

  void validatePhone() {
    isPhoneValid.value = RegExp(r'^[0-9]+$').hasMatch(phoneText.value) && phoneText.value.length >= 8;
  }

  void validateNrpNip() {
    isNrpNipValid.value = nrpNipText.value.length >= 8;
    
    // Reset NIP/NRP state when text changes
    if (nipNrpState.value != NipNrpState.defaultState) {
      nipNrpState.value = NipNrpState.defaultState;
      nipNrpErrorMessage.value = '';
      nipNrpSuccessMessage.value = '';
    }
  }

  bool get isFormValid {
    return isFullNameValid.value &&
           isEmailValid.value &&
           isNrpNipValid.value &&
           selectedAngkatan.value.isNotEmpty &&
           selectedTipeUnitKerja.value.isNotEmpty &&
           selectedTipeJabatan.value.isNotEmpty;
  }
  
  bool get isPangkat {
    return selectedAngkatan.value == "TNI AD" || selectedAngkatan.value == "TNI AL" || selectedAngkatan.value == "TNI AU";
  }

  void setGender(String gender) {
    selectedGender.value = gender;
  }

  void setRole(String role) {
    selectedRole.value = role;
  }

  void setAngkatan(String angkatan) {
    selectedAngkatan.value = angkatan;
  }

  void setPangkat(String pangkat) {
    selectedPangkat.value = pangkat;
  }

  void setCorps(String corps) {
    selectedCorps.value = corps;
  }

  void setGolongan(String golongan) {
    selectedGolongan.value = golongan;
  }

  void setTipeUnitKerja(String tipeUnitKerja) {
    selectedTipeUnitKerja.value = tipeUnitKerja;
  }

  void setUnitKerja(String unitKerja) {
    selectedUnitKerja.value = unitKerja;
  }

  void setTipeJabatan(String tipeJabatan) {
    selectedTipeJabatan.value = tipeJabatan;
  }

  void setJabatan(String jabatan) {
    selectedJabatan.value = jabatan;
  }

  void onRegister() {
    if (!isFormValid) {
      errorMessage.value = 'Please fill all required fields correctly';
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    // TODO: Implement actual registration logic
    Future.delayed(Duration(seconds: 2), () {
      isLoading.value = false;
      // Navigate to login or dashboard
      Get.back();
    });
  }

  void onBack() {
    Get.back();
  }

  void checkNipNrp() async {
    if (nrpNipText.value.isEmpty) {
      nipNrpErrorMessage.value = 'Masukkan NRP atau NIP terlebih dahulu';
      nipNrpState.value = NipNrpState.invalidState;
      return;
    }

    if (nrpNipText.value.length < 8) {
      nipNrpErrorMessage.value = 'NRP/NIP harus minimal 8 karakter';
      nipNrpState.value = NipNrpState.invalidState;
      return;
    }

    isCheckingNipNrp.value = true;
    nipNrpErrorMessage.value = '';
    nipNrpSuccessMessage.value = '';

    try {
      // Simulate API call delay
      await Future.delayed(Duration(seconds: 2));
      
      // Simulate API response - you can replace this with actual API call
      bool isValid = await _validateNipNrpWithAPI(nrpNipText.value);
      
      if (isValid) {
        nipNrpState.value = NipNrpState.validState;
        nipNrpSuccessMessage.value = 'Sudah terverifikasi SIMPEG';
        isNrpNipValid.value = true;
      } else {
        nipNrpState.value = NipNrpState.invalidState;
        nipNrpErrorMessage.value = 'NIP/NRP tidak ditemukan dalam sistem SIMPEG';
        isNrpNipValid.value = false;
      }
    } catch (e) {
      nipNrpState.value = NipNrpState.invalidState;
      nipNrpErrorMessage.value = 'Terjadi kesalahan saat memverifikasi NIP/NRP';
      isNrpNipValid.value = false;
    } finally {
      isCheckingNipNrp.value = false;
    }
  }

  Future<bool> _validateNipNrpWithAPI(String nipNrp) async {
    // TODO: Replace with actual API call to SIMPEG
    // For now, simulate validation logic
    // You can implement actual API call here
    
    // Simulate some validation rules
    if (nipNrp.length < 8) return false;
    
    // Simulate API response - replace with actual API call
    // Example: return await simpegService.validateNipNrp(nipNrp);
    
    // For demo purposes, consider NIP/NRP as valid if it contains only numbers and has length >= 8
    return RegExp(r'^\d{8,}$').hasMatch(nipNrp);
  }
}