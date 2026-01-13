import 'package:get/get.dart';
import '../modules/home/home_binding.dart';
import '../modules/home/home_view.dart';
import '../modules/add_medicine/add_medicine_binding.dart';
import '../modules/add_medicine/add_medicine_view.dart';

class AppPages {
  static const HOME = '/';
  static const ADD_MEDICINE = '/add-medicine';

  static final routes = [
    GetPage(
      name: HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: ADD_MEDICINE,
      page: () => const AddMedicineView(),
      binding: AddMedicineBinding(),
    ),
  ];
}
