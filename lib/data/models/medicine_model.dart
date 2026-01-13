import 'package:hive/hive.dart';

part 'medicine_model.g.dart';

@HiveType(typeId: 0)
class MedicineModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String dose;

  @HiveField(3)
  String time; // Format: "HH:mm"

  @HiveField(4)
  int hour;

  @HiveField(5)
  int minute;

  MedicineModel({
    required this.id,
    required this.name,
    required this.dose,
    required this.time,
    required this.hour,
    required this.minute,
  });

  int compareTime(MedicineModel other) {
    if (hour != other.hour) {
      return hour.compareTo(other.hour);
    }
    return minute.compareTo(other.minute);
  }

  @override
  String toString() {
    return 'Medicine: $name, Dose: $dose, Time: $time';
  }
}
