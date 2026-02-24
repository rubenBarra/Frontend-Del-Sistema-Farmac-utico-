/*import 'package:dio/dio.dart';
import 'package:flutter_application_1/core/errors/exceptions.dart';
import 'package:flutter_application_1/core/network/dio_client.dart';
import 'package:flutter_application_1/core/config/app_config.dart';

class GraphQLClient {
  final DioClient dioClient;
  GraphQLClient() : dioClient = DioClient(baseUrl: AppConfig.graphqlEndpoint);
   
  Future<Map<String, dynamic>> mutation(String mutation, {Map<String, dynamic>? variables,required String rootField,}) async {
    try {
      final response = await dioClient.dio.post(
        "",
        data: {
          "query": mutation,
          "variables": variables ?? {},
        },
      );
      return _handleResponse(response.data, rootField);
    } on DioException catch (e) {
      // Errores específicos de Dio (conexión, timeout, etc.)

      if (e.type == DioExceptionType.connectionTimeout) {
        throw ConnectionException("Tiempo de conexión agotado");
      } else if (e.type == DioExceptionType.receiveTimeout) {
        throw ConnectionException("Tiempo de respuesta agotado");
      } else if (e.type == DioExceptionType.connectionError) {
        throw ConnectionException("No se pudo conectar al servidor. Verifique que esté corriendo.");
      } else if (e.type == DioExceptionType.badResponse) {
        throw ConnectionException("Respuesta inválida del servidor (${e.response?.statusCode})");
      }
      
      throw ConnectionException("Error de red: ${e.message}");
      
    } catch (e) {
      // Cualquier otro error inesperado
      throw ConnectionException("Error inesperado: ${e.toString()}");
    }
  }

  Future<dynamic> query(String query, {Map<String, dynamic>? variables, required String rootField,}) async {
    try {
      final response = await dioClient.dio.post(
        "",
        data: {
          "query": query,
          "variables": variables ?? {},
        },
      );
      return _handleResponse(response.data, rootField);
      
    } on DioException catch (e) {
      
      if (e.type == DioExceptionType.connectionTimeout) {
        throw ConnectionException("Tiempo de conexión agotado");
      } else if (e.type == DioExceptionType.receiveTimeout) {
        throw ConnectionException("Tiempo de respuesta agotado");
      } else if (e.type == DioExceptionType.connectionError) {
        throw ConnectionException("No se pudo conectar al servidor. Verifique que esté corriendo.");
      } else if (e.type == DioExceptionType.badResponse) {
        throw ConnectionException("Respuesta inválida del servidor (${e.response?.statusCode})");
      }
      
      throw ConnectionException("Error de red: ${e.message}");
      
    } on BusinessException {
      rethrow;
      
    } on ServerException {
      rethrow;
      
    } catch (e) {
      throw ConnectionException("Error inesperado: ${e.toString()}");
    }
  }

  /// Procesa la respuesta GraphQL.
  /// Aquí se maneja:
  /// - errores GraphQL
  /// - errores de negocio (success == false)
  /// - respuestas vacías
  /// - datos correctos
  dynamic _handleResponse( dynamic apiResponse, String rootField,) {
    // Validar que la respuesta no sea nula
    if (apiResponse == null) { throw ServerException("Respuesta nula del servidor");}

    // Validar que sea un Map
    if (apiResponse is! Map<String, dynamic>) {throw ServerException("Respuesta inválida: no es un objeto JSON");}

    final api = apiResponse as Map<String, dynamic>;

    // 1. Errores técnicos de GraphQL
    if (api["errors"] != null) {
      final msg = api["errors"][0]["message"] ?? "Error desconocido";
      throw ServerException(msg);
    }

    // 2. Validar que exista "data"
    if (!api.containsKey("data")) { throw ServerException("La respuesta no contiene el campo 'data'");}

    final data = api["data"];
    
    if (data == null) { throw ServerException("El campo 'data' es nulo");}

    // 3. Validar que el campo raíz exista (rootField)
    if (data is! Map<String, dynamic>) {
      throw ServerException("El campo 'data' no es un objeto válido");
    }

    if (!data.containsKey(rootField)) {
      throw ServerException("No se encontró el campo '$rootField'");
    }

    final responseData = data[rootField];

    // 4. Errores de negocio (success == false)
    if (responseData is Map && responseData.containsKey("success")) {
      if (responseData["success"] == false) {
        final message = responseData["message"] ?? "Error de negocio";
        final errors = responseData["errors"];
        List<String>? errorList;
        if (errors != null) {
          if (errors is List) {
            errorList = errors.map((e) => e.toString()).toList();
          } else {
            errorList = [errors.toString()];
          }
        }
        throw BusinessException(message, details: errorList);
      }
    }
    return responseData;
  }
}*/