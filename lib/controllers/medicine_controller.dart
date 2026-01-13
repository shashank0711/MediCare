import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../data/models/medicine_model.dart';
import '../services/notification_service.dart';

class MedicineController extends GetxController {
  final Box<MedicineModel> _medicineBox = Hive.box<MedicineModel>('medicines');
  final NotificationService _notificationService = NotificationService();
  final RxList<MedicineModel> medicines = <MedicineModel>[].obs;

  final nameController = TextEditingController();
  final doseController = TextEditingController();
  final selectedTime = Rx<TimeOfDay?>(null);

  void clearForm() {
    nameController.clear();
    doseController.clear();
    selectedTime.value = null;
  }

  @override
  void onClose() {
    nameController.dispose();
    doseController.dispose();
    super.onClose();
  }


  @override
  void onInit() {
    super.onInit();
    loadMedicines();
  }


  void loadMedicines() {
    medicines.value = _medicineBox.values.toList();
    sortMedicinesByTime();
  }

  void sortMedicinesByTime() {
    medicines.sort((a, b) => a.compareTime(b));
  }


  Future<void> addMedicine(MedicineModel medicine) async {
    try {

      await _medicineBox.put(medicine.id, medicine);

      await _notificationService.scheduleMedicineReminder(
        id: medicine.id.hashCode,
        medicineName: medicine.name,
        dose: medicine.dose,
        hour: medicine.hour,
        minute: medicine.minute,
      );

      loadMedicines();

      Get.showSnackbar(
        GetSnackBar(
          message: 'Medicine added successfully!',
          icon: const Icon(Icons.check_circle, color: Colors.white, size: 20),
          backgroundColor: const Color(0xFF00BFA5),
          duration: const Duration(seconds: 2),
          borderRadius: 12,
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          snackPosition: SnackPosition.TOP,
        ),
      );
    } catch (e) {
      Get.showSnackbar(
        GetSnackBar(
          message: 'Failed to add medicine',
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

  Future<void> deleteMedicine(String id) async {
    try {
      await _notificationService.cancelNotification(id.hashCode);

      await _medicineBox.delete(id);

      loadMedicines();

      Get.showSnackbar(
        GetSnackBar(
          message: 'Medicine removed',
          icon: const Icon(Icons.delete_outline, color: Colors.white, size: 20),
          backgroundColor: const Color(0xFF00BFA5),
          duration: const Duration(seconds: 2),
          borderRadius: 12,
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          snackPosition: SnackPosition.TOP,
        ),
      );
    } catch (e) {
      Get.showSnackbar(
        GetSnackBar(
          message: 'Failed to delete medicine',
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

  String formatTime(int hour, int minute) {
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    final displayMinute = minute.toString().padLeft(2, '0');
    return '$displayHour:$displayMinute $period';
  }

  bool get isEmpty => medicines.isEmpty;
}