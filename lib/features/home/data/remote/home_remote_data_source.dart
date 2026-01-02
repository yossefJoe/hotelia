import '../../../../core/global_imports.dart';
import '../models/hotel_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<HotelModel>> getHotels({
    required String locationKey, 
    int limit, 
    int offset
  });

  // دالة جديدة ترجع JSON كامل
  Future<Map<String, dynamic>> getHotelsRaw({
    required String locationKey,
    int limit,
    int offset,
  });
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final Dio dio;

  HomeRemoteDataSourceImpl(this.dio);

  @override
  Future<List<HotelModel>> getHotels({
    required String locationKey,
    int limit = 10,
    int offset = 0,
  }) async {
    try {
      final response = await dio.get(
        '/list',
        queryParameters: {'location_key': locationKey, 'limit': limit , 'offset': offset},
      );

      final rawData = response.data;
      if (rawData is Map && rawData['result'] != null) {
        final list = rawData['result']['list'] as List;
        return list.map((e) => HotelModel.fromJson(e)).toList();
      } else {
        return [];
      }
    } on DioException catch (e) {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  // الدالة الجديدة
  @override
  Future<Map<String, dynamic>> getHotelsRaw({
    required String locationKey,
    int limit = 10,
    int offset = 0,
  }) async {
    try {
      final response = await dio.get(
        '/list',
        queryParameters: {'location_key': locationKey, 'limit': limit , 'offset': offset},
      );
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }
}
