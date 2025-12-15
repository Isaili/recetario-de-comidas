class Validators {
  static String? validateRequired(String? value, {String fieldName = 'Este campo'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName es requerido';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'El email es requerido';
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
    );

    if (!emailRegex.hasMatch(value)) {
      return 'Ingresa un email válido';
    }

    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'La contraseña es requerida';
    }

    if (value.length < 6) {
      return 'La contraseña debe tener al menos 6 caracteres';
    }

    return null;
  }

  static String? validateLength(String? value, {int min = 0, int max = 255}) {
    if (value == null) return null;

    if (value.length < min) {
      return 'Debe tener al menos $min caracteres';
    }

    if (value.length > max) {
      return 'No puede tener más de $max caracteres';
    }

    return null;
  }

  static String? validateNumber(String? value, {double? min, double? max}) {
    if (value == null || value.isEmpty) {
      return null;
    }

    final number = double.tryParse(value);
    if (number == null) {
      return 'Ingresa un número válido';
    }

    if (min != null && number < min) {
      return 'El valor mínimo es $min';
    }

    if (max != null && number > max) {
      return 'El valor máximo es $max';
    }

    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    final phoneRegex = RegExp(r'^[0-9]{10,11}$');
    if (!phoneRegex.hasMatch(value.replaceAll(RegExp(r'[\s\-\(\)]'), ''))) {
      return 'Ingresa un número de teléfono válido';
    }

    return null;
  }

  static String? validateUrl(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    final urlRegex = RegExp(
      r'^(https?:\/\/)?' // protocolo
      r'((([a-z\d]([a-z\d-]*[a-z\d])*)\.)+[a-z]{2,}|' // dominio
      r'((\d{1,3}\.){3}\d{1,3}))' // o IP
      r'(\:\d+)?' // puerto
      r'(\/[-a-z\d%_.~+]*)*' // path
      r'(\?[;&a-z\d%_.~+=-]*)?' // query string
      r'(\#[-a-z\d_]*)?$', // fragmento
      caseSensitive: false,
    );

    if (!urlRegex.hasMatch(value)) {
      return 'Ingresa una URL válida';
    }

    return null;
  }

  static String? validateListNotEmpty(List<dynamic>? list, {String fieldName = 'La lista'}) {
    if (list == null || list.isEmpty) {
      return '$fieldName no puede estar vacía';
    }
    return null;
  }
}