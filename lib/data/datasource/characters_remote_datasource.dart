import 'package:dio/dio.dart';
import 'package:rick_morty/core/error/exception.dart';
import 'package:rick_morty/data/models/filters/filters.dart';
import 'package:rick_morty/data/models/request_result/request_result_model.dart';

// Abstract interface that describe remote datasource
abstract interface class CharactersRemoteDatasource {
  Future<RequestResultModel> fetchCharactersPage({
    required int page,
    Filters? filters,
  });
}

// Remote datasource implementation
// for characters, locations, episodes fetching
class CharactersRemoteDatasourceImpl implements CharactersRemoteDatasource {
  CharactersRemoteDatasourceImpl({required Dio dio}) : _dio = dio;

  final Dio _dio;

  @override
  Future<RequestResultModel> fetchCharactersPage({
    required int page,
    Filters? filters,
  }) async {
    try {
      final response = await _dio.get(
        '/character',
        queryParameters: {
          'page': page,
          'name': filters?.name,
          'status': filters?.status?.name,
          'species': filters?.species,
          'type': filters?.type,
          'gender': filters?.gender?.name,
        },
      );

      // If have succeed response from API
      if (response.statusCode == 200) {
        final requestResult = RequestResultModel.fromJson(response.data);
        return requestResult;
      } else {
        // Handle non-200 status codes like a sercer exceptions
        throw ServerException(
          message: "Failed to get characters: ${response.statusMessage}",
        );
      }
    } on DioException catch (e) {
      // DioException is caught to provide more specific error types.
      // This helps in distinguishing between network issues and server errors.
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw const NetworkException();
      }
      throw ServerException(message: e.message ?? 'An unknown error occurred');
    }
  }
}
