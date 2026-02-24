import 'package:dio/dio.dart';
import '../Dio/dio_client.dart';
import '../Errors/exceptions.dart';

class GraphqlService {
  final DioClient _dioClient;

  GraphqlService(this._dioClient);

  Future<dynamic> query(
    String query, {
    Map<String, dynamic>? variables,
    required String rootField,
  }) async {
    return _execute("query", query, variables, rootField);
  }

  Future<dynamic> mutation(String mutation, {Map<String, dynamic>? variables, required String rootField,}) async {
    return _execute("mutation", mutation, variables, rootField);
  }

  Future<dynamic> _execute(
    String type,
    String document,
    Map<String, dynamic>? variables,
    String rootField,
  ) async {
    try {
      final response = await _dioClient.dio.post(
        '',
        data: {
          'query': document,
          'variables': variables ?? {},
        },
      );

      return _handleResponse(response.data, rootField);
    } on DioException catch (e) {
      _handleDioError(e);
    } catch (e) {
      throw ConnectionException("Error inesperado: ${e.toString()}");
    }
  }

  dynamic _handleResponse(dynamic responseData, String rootField) {
    if (responseData == null) throw ServerException("Respuesta nula del servidor");

    final Map<String, dynamic> data = responseData as Map<String, dynamic>;

    // Errores técnicos de GraphQL
    if (data.containsKey('errors')) {
      final message = data['errors'][0]['message'] ?? "Error desconocido en GraphQL";
      throw ServerException(message);
    }

    final result = data['data']?[rootField];
    if (result == null) {
      throw ServerException("No se encontró el campo raíz: $rootField");
    }

    // Manejo opcional de lógica de negocio (si el backend devuelve success: false)
    if (result is Map && result.containsKey('success') && result['success'] == false) {
      throw BusinessException(
        result['message'] ?? "Error de operación",
        details: result['errors'] is List ? List<String>.from(result['errors']) : null,
      );
    }

    return result;
  }

  void _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        throw ConnectionException("Tiempo de conexión agotado");
      case DioExceptionType.receiveTimeout:
        throw ConnectionException("Tiempo de respuesta agotado");
      case DioExceptionType.connectionError:
        throw ConnectionException("No hay conexión a internet");
      case DioExceptionType.badResponse:
        throw ServerException("Error del servidor: ${e.response?.statusCode}");
      default:
        throw ConnectionException("Error de red: ${e.message}");
    }
  }
}
