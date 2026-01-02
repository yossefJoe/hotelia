import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hotelia/core/global_imports.dart';
import 'package:path_provider/path_provider.dart';

class HelperMethods {
  HelperMethods._();

  // ======== Date & Time ========
  static Future<String?> selectDate(
    BuildContext context,
    String? currentDateStr,
  ) async {
    DateTime now = DateTime.now();
    DateTime initialDate =
        currentDateStr != null && currentDateStr.isNotEmpty
            ? DateTime.tryParse(currentDateStr) ?? now
            : now;

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1940, 1),
      lastDate: now,
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            hintColor: AppColors.grey,
            colorScheme: const ColorScheme.light(primary: AppColors.primary),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      return "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
    }
    return currentDateStr;
  }

  static Future<String?> selectTime(
    BuildContext context,
    String? currentTimeStr,
  ) async {
    TimeOfDay initialTime;
    if (currentTimeStr != null && currentTimeStr.isNotEmpty) {
      final parts = currentTimeStr.split(":");
      if (parts.length == 2) {
        initialTime = TimeOfDay(
          hour: int.tryParse(parts[0]) ?? 12,
          minute: int.tryParse(parts[1]) ?? 0,
        );
      } else {
        initialTime = TimeOfDay.now();
      }
    } else {
      initialTime = TimeOfDay.now();
    }

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(primary: AppColors.primary),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final hour = picked.hour.toString().padLeft(2, '0');
      final minute = picked.minute.toString().padLeft(2, '0');
      return "$hour:$minute";
    }
    return currentTimeStr;
  }

  // ======== Image Picker ========
  static Future<File?> pickImage({required bool fromCamera}) async {
    final picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(
      source: fromCamera ? ImageSource.camera : ImageSource.gallery,
      imageQuality: 85,
    );
    if (pickedFile != null) return File(pickedFile.path);
    return null;
  }

  static Future<String> saveImagePermanently(File image) async {
    final appDir = await getApplicationDocumentsDirectory();
    final fileName = image.path.split('/').last;
    final savedImage = await image.copy('${appDir.path}/$fileName');
    return savedImage.path;
  }

static Future<Map<String, String>?> getCountryAndCity() async {
  // أولًا: جلب الموقع الحالي
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) return null;

  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) return null;
  }
  if (permission == LocationPermission.deniedForever) return null;

  Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high);

  // ثانيًا: تحويل الإحداثيات لعنوان
  List<Placemark> placemarks =
      await placemarkFromCoordinates(position.latitude, position.longitude);

  if (placemarks.isEmpty) return null;

  final place = placemarks.first;

  return {
    "country": place.country ?? "",
    "city": place.locality ?? "",
    "state": place.administrativeArea ?? "", // لو عايز المحافظة
  };
}
}
