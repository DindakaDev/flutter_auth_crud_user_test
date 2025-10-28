import 'package:auth_crud_user/core/errors/app_exception.dart';
import 'package:dio/dio.dart';

class ErrorMapper {
  static AppException fromStatusCode(int? statusCode, {String? message}) {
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

  static AppException fromException(Object e) {
    if (e is AppException) return e;

    if (e is DioException) {
      final statusCode = e.response?.statusCode;
      final data = e.response?.data;
      String? message;

      if (data is Map && data['message'] != null) {
        message = data['message'].toString();
      } else if (e.message != null) {
        message = e.message;
      }

      if (statusCode == null) {
        if (e.type == DioExceptionType.connectionTimeout ||
            e.type == DioExceptionType.receiveTimeout) {
          return AppException(message: "Tiempo de espera agotado, intenta nuevamente.");
        }
        if (e.type == DioExceptionType.connectionError) {
          return AppException(message: "Sin conexión a internet o servidor no disponible.");
        }
        return AppException(message: "Error de red desconocido.");
      }

      return fromStatusCode(statusCode, message: message);
    }

    return AppException(
      message: "Error desconocido: ${e.toString()}",
    );
  }
}
