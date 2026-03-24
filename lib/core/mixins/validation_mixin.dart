// lib/mixins/validation_mixin.dart

mixin ValidationMixin {
  // ══════════════════════════════════════════
  //  FORM FIELD VALIDATION
  // ══════════════════════════════════════════

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email kiritilmagan';
    final regex = RegExp(r'^[\w.-]+@[\w.-]+\.\w{2,}$');
    if (!regex.hasMatch(value.trim())) return 'Email noto\'g\'ri formatda';
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Parol kiritilmagan';
    if (value.length < 8) return 'Kamida 8 ta belgi bo\'lishi kerak';
    if (!value.contains(RegExp(r'[A-Z]'))) return 'Katta harf bo\'lishi kerak';
    if (!value.contains(RegExp(r'[0-9]'))) return 'Raqam bo\'lishi kerak';
    return null;
  }

  String? validateConfirmPassword(String? value, String original) {
    if (value == null || value.isEmpty) return 'Parolni tasdiqlang';
    if (value != original) return 'Parollar mos kelmadi';
    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) return 'Telefon kiritilmagan';
    final cleaned = value.replaceAll(RegExp(r'[\s\-()]'), '');
    final regex = RegExp(r'^(\+998|998|0)?[0-9]{9}$');
    if (!regex.hasMatch(cleaned)) return 'Noto\'g\'ri format (+998901234567)';
    return null;
  }

  String? validateName(String? value, {int min = 2}) {
    if (value == null || value.trim().isEmpty) return 'Ism kiritilmagan';
    if (value.trim().length < min) return 'Kamida $min ta harf kerak';
    if (value.contains(RegExp(r'[0-9]'))) return 'Ismda raqam bo\'lmasin';
    return null;
  }

  String? validateRequired(String? value, {String field = 'Maydon'}) {
    if (value == null || value.trim().isEmpty) return '$field bo\'sh bo\'lmasin';
    return null;
  }

  // ══════════════════════════════════════════
  //  BUSINESS LOGIC VALIDATION
  // ══════════════════════════════════════════

  String? validateNumber(String? value, {double? min, double? max}) {
    if (value == null || value.trim().isEmpty) return 'Raqam kiritilmagan';
    final num = double.tryParse(value);
    if (num == null) return 'Faqat raqam kiriting';
    if (min != null && num < min) return 'Qiymat $min dan katta bo\'lsin';
    if (max != null && num > max) return 'Qiymat $max dan kichik bo\'lsin';
    return null;
  }

  String? validatePrice(String? value) {
    return validateNumber(value, min: 0.01, max: 999_999_999);
  }

  String? validateDate(String? value) {
    if (value == null || value.trim().isEmpty) return 'Sana kiritilmagan';
    final date = DateTime.tryParse(value);
    if (date == null) return 'Sana formati: YYYY-MM-DD';
    return null;
  }

  String? validateDateRange(DateTime? from, DateTime? to) {
    if (from == null || to == null) return 'Ikkala sanani kiriting';
    if (to.isBefore(from)) return 'Oxirgi sana avvalgi sanadan katta bo\'lsin';
    return null;
  }

  // ══════════════════════════════════════════
  //  API RESPONSE VALIDATION
  // ══════════════════════════════════════════

  bool isApiResponseValid(Map<String, dynamic>? response) {
    if (response == null) return false;
    return response.containsKey('data') && response['data'] != null;
  }

  String getApiError(Map<String, dynamic>? response, {String fallback = 'Xatolik yuz berdi'}) {
    if (response == null) return fallback;
    return response['message']?.toString() ?? response['error']?.toString() ?? fallback;
  }

  bool isStatusSuccess(int? statusCode) {
    return statusCode != null && statusCode >= 200 && statusCode < 300;
  }

  T? safeGet<T>(Map<String, dynamic>? map, String key) {
    if (map == null || !map.containsKey(key)) return null;
    final value = map[key];
    return value is T ? value : null;
  }
}
