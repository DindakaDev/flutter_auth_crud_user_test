// core/errors/error_mapper.dart

import 'app_exception.dart';

class ErrorMapper {
  static AppException fromStatusCode(int statusCode, {String? message}) {
    switch (statusCode) {
      case 400:
        return AppException(message: message ?? "Solicitud incorrecta (400)", statusCode: statusCode);
      case 401:
        return AppException(message: message ?? "No autorizado (401)", statusCode: statusCode);
      case 403:
        return AppException(message: message ?? "Acceso prohibido (403)", statusCode: statusCode);
      case 404:
        return AppException(message: message ?? "Recurso no encontrado (404)", statusCode: statusCode);
      case 500:
        return AppException(message: message ?? "Error interno del servidor (500)", statusCode: statusCode);

      default:
        return AppException(
          message: message ?? "Error inesperado (código $statusCode)",
          statusCode: statusCode,
        );
    }
  }

  /// Si el error viene de una excepción genérica (como en peticiones locales)
  static AppException fromException(Object e) {
    if (e is AppException) return e;

    return AppException(
      message: "Error desconocido: ${e.toString()}",
    );
  }
}
