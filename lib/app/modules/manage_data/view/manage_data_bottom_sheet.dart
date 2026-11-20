import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../controller/manage_data_controller.dart';

class ManageDataBottomSheet extends StatelessWidget {
  const ManageDataBottomSheet({super.key});

  /// Opens the Manage Data bottom sheet.
  static Future<void> show([BuildContext? context]) async {
    if (!Get.isRegistered<ManageDataController>()) {
      Get.put(ManageDataController());
    }

    final ctx = context ?? Get.context;
    if (ctx == null) return;

    await showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (_) => const ManageDataBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<ManageDataController>()
        ? Get.find<ManageDataController>()
        : Get.put(ManageDataController());

    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(20, 28, 20, 24 + bottomInset),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Red bin icon from assets/icons/bin.png
                Center(
                  child: Image.asset(
                    'assets/icons/bin.png',
                    width: 88,
                    height: 88,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.delete_outline_rounded,
                      size: 64,
                      color: Color(0xFFEF4444),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Title
                Text(
                  'delete_data_confirm_title'.tr,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1E293B),
                    height: 1.3,
                  ),
                ),

                const SizedBox(height: 12),

                // Description
                Text(
                  'delete_data_description'.tr,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                    height: 1.45,
                  ),
                ),

                const SizedBox(height: 22),

                // Text field: Enter "Delete"
                Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFFE5E7EB),
                      width: 1.3,
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  alignment: Alignment.centerLeft,
                  child: TextField(
                    controller: controller.textController,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF18181B),
                    ),
                    cursorColor: AppColors.appPrimaryColor,
                    decoration: InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                      hintText: 'enter_delete_hint'.tr,
                      hintStyle: GoogleFonts.plusJakartaSans(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF9CA3AF),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                // Action buttons: Confirm & No
                Row(
                  children: [
                    // Confirm button (disabled until exact 'Delete' is typed)
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: Obx(() {
                          final isDelete = controller.canConfirm.value;
                          return ElevatedButton(
                            onPressed: isDelete ? controller.onConfirmDelete : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFEDEDED),
                              disabledBackgroundColor: const Color(0xFFEDEDED),
                              foregroundColor: isDelete
                                  ? const Color(0xFF1E293B)
                                  : const Color(0xFFB0B0B0),
                              disabledForegroundColor: const Color(0xFFB0B0B0),
                              elevation: 0,
                              shadowColor: Colors.transparent,
                              surfaceTintColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'confirm'.tr,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: isDelete
                                    ? const Color(0xFF1E293B)
                                    : const Color(0xFFB0B0B0),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),

                    const SizedBox(width: 12),

                    // No button (vibrant pink)
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: controller.onCancel,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.appPrimaryColor,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shadowColor: Colors.transparent,
                            surfaceTintColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'no'.tr,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
