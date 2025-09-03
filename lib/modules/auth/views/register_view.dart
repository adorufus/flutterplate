import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oneklik/components/custom_dropdown.dart';
import 'package:oneklik/modules/auth/widgets/nip_nrp_input_field.dart';
import 'package:oneklik/constants/oneklik_colors.dart';
import 'package:oneklik/modules/auth/controllers/register_controller.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Banner with gradient background
            Container(
              width: ScreenUtil().screenWidth,
              decoration: BoxDecoration(color: OneclickColors.darkRed),
              padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 24.h),
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Back button and title
                    GestureDetector(
                      onTap: controller.onBack,
                      child: Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 24.sp,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'Register',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'Silakan isi formulir di bawah ini untuk mendaftar user baru di Oneklik Pusdiklat',
                      style: TextStyle(color: Colors.white, fontSize: 14.sp),
                    ),
                  ],
                ),
              ),
            ),

            Flexible(
              child: SingleChildScrollView(
                child: // Form Section
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 24.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Full Name Field
                      _buildTextField(
                        controller: controller.fullNameController,
                        label: 'Nama Lengkap (dengan gelar)*',
                        hint: 'Masukkan nama lengkap',
                        validator: (value) {
                          if (controller.fullNameText.value.isNotEmpty &&
                              !controller.isFullNameValid.value) {
                            return 'Nama harus minimal 3 karakter';
                          }
                          return null;
                        },
                        suffixIcon: controller.isFullNameValid.value
                            ? Icon(Icons.check_circle, color: Colors.green)
                            : controller.fullNameText.value.isNotEmpty
                            ? Icon(Icons.error, color: Colors.red)
                            : null,
                      ),
                      SizedBox(height: 16.h),

                      // Email Field
                      _buildTextField(
                        controller: controller.emailController,
                        label: 'Email*',
                        hint: 'Masukkan email',
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (controller.emailText.value.isNotEmpty &&
                              !controller.isEmailValid.value) {
                            return 'Email tidak valid';
                          }
                          return null;
                        },
                        suffixIcon: controller.isEmailValid.value
                            ? Icon(Icons.check_circle, color: Colors.green)
                            : controller.emailText.value.isNotEmpty
                            ? Icon(Icons.error, color: Colors.red)
                            : null,
                      ),
                      SizedBox(height: 16.h),

                      // Phone Number Field
                      _buildPhoneField(),
                      SizedBox(height: 16.h),

                      // NRP/NIP Field
                      NipNrpInputField(
                        controller: controller.nrpNipController,
                        label: 'NRP / NIP',
                        hint: 'Masukkan NRP atau NIP',
                        state: controller.nipNrpState.value,
                        isLoading: controller.isCheckingNipNrp.value,
                        onCheckPressed: controller.checkNipNrp,
                        errorMessage: controller.nipNrpErrorMessage.value,
                        successMessage: controller.nipNrpSuccessMessage.value,
                      ),
                      SizedBox(height: 16.h),

                      // Gender Selection
                      _buildGenderSelection(),
                      SizedBox(height: 16.h),

                      // Role Selection
                      _buildRoleSelection(),
                      SizedBox(height: 16.h),

                      // Angkatan Dropdown
                      CustomDropdown<String>(
                        label: 'Angkatan',
                        hint: 'Pilih opsi angkatan',
                        items: [
                          'TNI AD',
                          'TNI AL',
                          'TNI AU',
                          'PNS',
                          'CPNS',
                          'KHUSUS',
                          'PPPK',
                          'PTT',
                        ],
                        selectedValue: controller.selectedAngkatan.value.isEmpty
                            ? null
                            : controller.selectedAngkatan.value,
                        onChanged: (value) =>
                            controller.setAngkatan(value ?? ''),
                        isRequired: true,
                      ),
                      if (controller.selectedAngkatan.value.isNotEmpty)
                        SizedBox(height: 16.h),
                      if (controller.isPangkat)
                        CustomDropdown<String>(
                          label: 'Pangkat',
                          hint: 'Pilih pangkat',
                          items: ['Pangkat A', 'Pangkat B', 'Pangkat C'],
                          selectedValue:
                              controller.selectedPangkat.value.isEmpty
                              ? null
                              : controller.selectedPangkat.value,
                          onChanged: (value) =>
                              controller.setPangkat(value ?? ''),
                          isRequired: true,
                        ),
                      if (!controller.isPangkat)
                        CustomDropdown<String>(
                          label: 'Golongan',
                          hint: 'Pilih golongan',
                          items: ['Golongan A', 'Golongan B', 'Golongan C'],
                          selectedValue:
                              controller.selectedGolongan.value.isEmpty
                              ? null
                              : controller.selectedPangkat.value,
                          onChanged: (value) =>
                              controller.setGolongan(value ?? ''),
                          isRequired: true,
                        ),
                      if (controller.selectedAngkatan.value.isNotEmpty)
                        SizedBox(height: 16.h),
                      if (controller.isPangkat)
                        CustomDropdown<String>(
                          label: 'Corps',
                          hint: 'Pilih corps',
                          items: ['Corps A', 'Corps B', 'Corps C'],
                          selectedValue: controller.selectedCorps.value.isEmpty
                              ? null
                              : controller.selectedCorps.value,
                          onChanged: (value) =>
                              controller.setCorps(value ?? ''),
                          isRequired: true,
                        ),
                      SizedBox(height: 16.h),

                      // Tipe Unit Kerja Dropdown
                      CustomDropdown<String>(
                        label: 'Tipe Unit Kerja',
                        hint: 'Pilih tipe unit kerja',
                        items: ['Unit Kerja Simpeg', 'Lain - lain'],
                        selectedValue:
                            controller.selectedTipeUnitKerja.value.isEmpty
                            ? null
                            : controller.selectedTipeUnitKerja.value,
                        onChanged: (value) =>
                            controller.setTipeUnitKerja(value ?? ''),
                        isRequired: true,
                      ),
                      SizedBox(height: 16.h),

                      // Unit Kerja Dropdown
                      CustomDropdown<String>(
                        label: 'Unit Kerja',
                        hint: 'Pilih unit kerja',
                        items: [
                          'Sekretaris - DPN - Dewan Pertahanan Nasional  Kemhan',
                          'Dosen Ilmu Komunikasi',
                          'Dosen Ilmu Kesejahteraan Sosial',
                        ],
                        selectedValue:
                            controller.selectedUnitKerja.value.isEmpty
                            ? null
                            : controller.selectedUnitKerja.value,
                        onChanged: (value) =>
                            controller.setUnitKerja(value ?? ''),
                        showSearchHint: true,
                        isSearchable: true,
                        searchHint: 'Cari unit kerja...',
                      ),
                      SizedBox(height: 16.h),

                      // Tipe Jabatan Dropdown
                      CustomDropdown<String>(
                        label: 'Tipe Jabatan',
                        hint: 'Pilih tipe jabatan',
                        items: [
                          'Jabatan Kepala',
                          'Jabatan Fungsional Umum / Tertentu',
                          'Lain - lain',
                        ],
                        selectedValue:
                            controller.selectedTipeJabatan.value.isEmpty
                            ? null
                            : controller.selectedTipeJabatan.value,
                        onChanged: (value) =>
                            controller.setTipeJabatan(value ?? ''),
                        isRequired: true,
                      ),
                      SizedBox(height: 16.h),

                      // Jabatan Dropdown
                      CustomDropdown<String>(
                        label: 'Pilih Jabatan',
                        hint: 'Pilih jabatan',
                        items: [
                          'Dosen Ilmu Sejarah',
                          'Dosen Ilmu Komunikasi',
                          'Dosen Ilmu Kesejahteraan Sosial',
                        ],
                        selectedValue: controller.selectedJabatan.value.isEmpty
                            ? null
                            : controller.selectedJabatan.value,
                        onChanged: (value) =>
                            controller.setJabatan(value ?? ''),
                        showSearchHint: true,
                        isSearchable: true,
                        searchHint: 'Cari jabatan...',
                      ),
                      SizedBox(height: 24.h),

                      // Error message display
                      controller.errorMessage.value.isNotEmpty
                          ? Container(
                              width: ScreenUtil().screenWidth,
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

                      // Register Button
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
                              ? controller.onRegister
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
                                  'Register',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.sp,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    Widget? suffixIcon,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red.shade300),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red.shade300),
        ),
        labelStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14.sp),
        hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14.sp),
        errorText: validator?.call(controller.text),
        suffixIcon: suffixIcon,
      ),
    );
  }

  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nomor Telp',
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            // Country code selector
            Container(
              padding: EdgeInsets.symmetric(horizontal: 19.w, vertical: 19.h),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.flag, color: Colors.red, size: 16.sp),
                  SizedBox(width: 4.w),
                  Text(
                    controller.selectedCountryCode.value,
                    style: TextStyle(fontSize: 14.sp),
                  ),
                  SizedBox(width: 4.w),
                  Icon(Icons.arrow_drop_down, size: 16.sp),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            // Phone number input
            Expanded(
              child: TextField(
                controller: controller.phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: '8XXXX',
                  hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14.sp),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red.shade300),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red.shade300),
                  ),
                  suffixIcon: controller.isPhoneValid.value
                      ? Icon(Icons.check_circle, color: Colors.green)
                      : controller.phoneText.value.isNotEmpty
                      ? Icon(Icons.error, color: Colors.red)
                      : null,
                ),
              ),
            ),
          ],
        ),
        Text(
          controller.phoneText.value.isNotEmpty &&
                          !controller.isPhoneValid.value
                      ? 'Nomor telepon harus minimal 8 digit dan hanya boleh berisi angka'
                      : 'Format: 08xxxxxxxxxx (minimal 10 digit)',
          style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade400),
        ),
      ],
    );
  }

  Widget _buildGenderSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Jenis Kelamin*',
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 8.h),
        RadioGroup<String>(
          groupValue: controller.selectedGender.value,
          onChanged: (String? value) {
            if (value != null) controller.setGender(value);
          },
          child: Column(
            children: [
              Row(
                children: [
                  Radio<String>(value: 'Laki - laki'),
                  Text('Laki - laki', style: TextStyle(fontSize: 14.sp)),
                ],
              ),
              Row(
                children: [
                  Radio<String>(value: 'Perempuan'),
                  Text('Perempuan', style: TextStyle(fontSize: 14.sp)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRoleSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Role*',
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 8.h),
        RadioGroup<String>(
          groupValue: controller.selectedRole.value,
          onChanged: (String? value) {
            if (value != null) controller.setRole(value);
          },
          child: Column(
            children: [
              Row(
                children: [
                  Radio<String>(value: 'Siswa'),
                  Text('Siswa', style: TextStyle(fontSize: 14.sp)),
                ],
              ),
              Row(
                children: [
                  Radio<String>(value: 'Widyaiswara'),
                  Text('Widyaiswara', style: TextStyle(fontSize: 14.sp)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
