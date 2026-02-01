import 'package:get/get.dart';
import 'package:reservasi_futsal/app/data/model/field_model.dart';
import 'package:reservasi_futsal/app/data/repository/field_repository.dart';

class HomeController extends GetxController {
  final FieldRepository _fieldRepository = Get.find<FieldRepository>();

  final isLoading = false.obs;
  final featuredFields = <Field>[].obs;
  final availableFields = <Field>[].obs;
  final selectedIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadFields();
  }

  Future<void> loadFields() async {
    isLoading.value = true;
    try {
      print('🔄 HomeController: Fetching fields from API...');
      final fields = await _fieldRepository.getFields();
      print('✅ HomeController: Got ${fields.length} fields from API');
      availableFields.assignAll(fields);
      featuredFields.assignAll(fields.take(3).toList());
    } catch (e) {
      print('❌ HomeController: Failed to fetch fields - $e');
      _loadDummyFields();
    } finally {
      isLoading.value = false;
    }
  }

  void _loadDummyFields() {
    featuredFields.value = [
      Field(
        id: '1',
        name: 'Futsal Arena A',
        imageUrl:
            'https://images.unsplash.com/photo-1575361204480-aadea25e6e68?w=800',
        size: '48 x 25',
        pricePerHour: 150000,
        isAvailable: true,
      ),
      Field(
        id: '2',
        name: 'Futsal Arena B',
        imageUrl:
            'https://images.unsplash.com/photo-1431324155629-1a6deb1dec8d?w=800',
        size: '40 x 20',
        pricePerHour: 120000,
        isAvailable: true,
      ),
      Field(
        id: '3',
        name: 'Futsal Arena C',
        imageUrl:
            'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=800',
        size: '35 x 18',
        pricePerHour: 100000,
        isAvailable: false,
      ),
    ];

    availableFields.value = [
      Field(
        id: '1',
        name: 'Futsal Arena - A',
        imageUrl:
            'https://images.unsplash.com/photo-1575361204480-aadea25e6e68?w=400',
        size: '25 x 15',
        pricePerHour: 150000,
        isAvailable: true,
      ),
      Field(
        id: '2',
        name: 'Futsal Arena - B',
        imageUrl:
            'https://images.unsplash.com/photo-1431324155629-1a6deb1dec8d?w=400',
        size: '25 x 15',
        pricePerHour: 150000,
        isAvailable: false,
      ),
      Field(
        id: '3',
        name: 'Futsal Arena - C',
        imageUrl:
            'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=400',
        size: '20 x 12',
        pricePerHour: 100000,
        isAvailable: true,
      ),
    ];
  }

  String formatPrice(double price) {
    return 'Rp ${price.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}/Jam';
  }
}
