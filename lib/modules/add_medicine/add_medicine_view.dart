import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/medicine_controller.dart';
import '../../data/models/medicine_model.dart';

class AddMedicineView extends GetView<MedicineController> {
  const AddMedicineView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MedicineController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          'Add Medicine',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Icon Header
            Center(
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00BFA5), Color(0xFF009688)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF009688).withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.medication,
                  size: 40,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Enter Medicine Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D3748),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // Medicine Name Field
            _buildInputLabel('Medicine Name'),
            const SizedBox(height: 8),
            TextField(
              controller: controller.nameController,
              style: const TextStyle(fontSize: 15),
              decoration: InputDecoration(
                hintText: 'e.g., Aspirin, Vitamin D',
                hintStyle: TextStyle(fontSize: 14, color: Colors.grey[400]),
                prefixIcon: const Icon(Icons.medication_liquid, color: Color(0xFF009688), size: 22),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[200]!),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[200]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF009688), width: 2),
                ),
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 18),

            // Dose Field
            _buildInputLabel('Dose'),
            const SizedBox(height: 8),
            TextField(
              controller: controller.doseController,
              style: const TextStyle(fontSize: 15),
              decoration: InputDecoration(
                hintText: 'e.g., 500mg, 2 tablets',
                hintStyle: TextStyle(fontSize: 14, color: Colors.grey[400]),
                prefixIcon: const Icon(Icons.medical_information, color: Color(0xFF009688), size: 22),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[200]!),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[200]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF009688), width: 2),
                ),
              ),
            ),
            const SizedBox(height: 18),

            // Time Picker
            _buildInputLabel('Time'),
            const SizedBox(height: 8),
            Obx(() => InkWell(
              onTap: () => _selectTime(context, controller.selectedTime),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: controller.selectedTime.value == null
                        ? Colors.grey[200]!
                        : const Color(0xFF009688),
                    width: controller.selectedTime.value == null ? 1 : 2,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      color: controller.selectedTime.value == null
                          ? Colors.grey[400]
                          : const Color(0xFFFF9800),
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      controller.selectedTime.value == null
                          ? 'Select Time'
                          : _formatTimeOfDay(controller.selectedTime.value!),
                      style: TextStyle(
                        fontSize: 15,
                        color: controller.selectedTime.value == null
                            ? Colors.grey[400]
                            : const Color(0xFF2D3748),
                        fontWeight: controller.selectedTime.value == null
                            ? FontWeight.normal
                            : FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.grey[400],
                      size: 20,
                    ),
                  ],
                ),
              ),
            )),
            const SizedBox(height: 28),

            // Save Button
            Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF9800), Color(0xFFFF6F00)],
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF9800).withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: () => _saveMedicine(
                  controller.nameController,
                  controller.doseController,
                  controller.selectedTime,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Save Medicine',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),


          ],
        ),
      ),
    );
  }

  Widget _buildInputLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Color(0xFF2D3748),
      ),
    );
  }

  Future<void> _selectTime(
      BuildContext context,
      Rx<TimeOfDay?> selectedTime,
      ) async {
    FocusScope.of(context).unfocus();

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: controller.selectedTime.value ?? TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF009688),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      controller.selectedTime.value = picked;
    }
  }


  String _formatTimeOfDay(TimeOfDay time) {
    final hour = time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '${hour == 0 ? 12 : hour}:$minute $period';
  }

  void _saveMedicine(
      TextEditingController nameController,
      TextEditingController doseController,
      Rx<TimeOfDay?> selectedTime,
      ) {
    if (nameController.text.trim().isEmpty) {
      _showErrorSnackbar('Please enter medicine name');
      return;
    }

    if (controller.doseController.text.trim().isEmpty) {
      _showErrorSnackbar('Please enter dose information');
      return;
    }

    if (controller.selectedTime.value == null) {
      _showErrorSnackbar('Please select a time');
      return;
    }

    final time = controller.selectedTime.value!;
    final medicine = MedicineModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: nameController.text.trim(),
      dose: controller.doseController.text.trim(),
      time: '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
      hour: time.hour,
      minute: time.minute,
    );

    controller.addMedicine(medicine);
    controller.clearForm();
    Get.back();
  }

  void _showErrorSnackbar(String message) {
    Get.showSnackbar(
      GetSnackBar(
        message: message,
        icon: const Icon(Icons.error_outline, color: Colors.white, size: 20),
        backgroundColor: Colors.red[400]!,
        duration: const Duration(seconds: 2),
        borderRadius: 12,
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        snackPosition: SnackPosition.TOP,
      ),
    );
  }
}