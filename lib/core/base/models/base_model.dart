abstract class BaseModel {
  BaseModel();

  /// Helper: get String safely
  String safeString(dynamic value, [String defaultValue = ""]) {
    if (value == null) return defaultValue;
    if (value is String) return value;
    return value.toString();
  }

  /// Helper: get int safely
  int safeInt(dynamic value, [int defaultValue = 0]) {
    if (value == null) return defaultValue;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? defaultValue;
    return defaultValue;
  }

  /// Helper: get double safely
  double safeDouble(dynamic value, [double defaultValue = 0.0]) {
    if (value == null) return defaultValue;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? defaultValue;
    return defaultValue;
  }

  /// Helper: get list of strings safely
  List<String> safeStringList(dynamic value) {
    if (value == null) return [];
    if (value is List) {
      return value.map((e) => e.toString()).toList();
    }
    return [];
  }

  /// Helper: get list of any model safely
  List<T> safeList<T>(dynamic value, T Function(dynamic) mapper) {
    if (value == null) return [];
    if (value is List) {
      return value.map((e) => mapper(e)).toList();
    }
    return [];
  }
}
