import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:reservasi_futsal/app/data/model/field_model.dart';

class FieldDetailController extends GetxController {
  late Field field;

  final durationHours = 1.obs;
  final selectedStartTime = '19:00'.obs;
  final selectedDate = Rxn<DateTime>();

  @override
  void onInit() {
    super.onInit();
    // Set default to tomorrow
    selectedDate.value = DateTime.now().add(const Duration(days: 1));
  }

  final times = const [
    '17:00',
    '18:00',
    '19:00',
    '20:00',
    '21:00',
    '22:00',
    '23:00',
    '00:00',
  ];

  List<String> get galleryUrls => [
    field.imageUrl,
    'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=400',
    'https://images.unsplash.com/photo-1431324155629-1a6deb1dec8d?w=400',
  ];

  void setField(Field f) {
    field = f;
  }

  void incrementDuration() {
    durationHours.value++;
  }

  void decrementDuration() {
    if (durationHours.value > 1) {
      durationHours.value--;
    }
  }

  void selectTime(String time) {
    selectedStartTime.value = time;
  }

  Future<void> pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate:
          selectedDate.value ?? DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF0D1B3E),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Color(0xFF0D1B3E),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      selectedDate.value = picked;
    }
  }

  String formatDate(DateTime? date) {
    if (date == null) return 'Pilih Tanggal';
    return DateFormat('dd MMM yyyy').format(date);
  }

  String getIsoDate() {
    return selectedDate.value?.toIso8601String() ??
        DateTime.now().toIso8601String();
  }
}
