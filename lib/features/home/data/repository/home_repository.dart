import '../models/hotel_model.dart';
import '../remote/home_remote_data_source.dart';

abstract class HomeRepository {
  Future<List<HotelModel>> getHotels({
    required String locationKey,
    int limit,
    int offset,
  });
  Future<Map<String, dynamic>> getHotelsRaw({
    required String locationKey,
    int limit,
    int offset,
  });
}

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<HotelModel>> getHotels({
    required String locationKey,
    int limit = 10,
    int offset = 0,
  }) {
    return remoteDataSource.getHotels(
      locationKey: locationKey,
      limit: limit,
      offset: offset,
    );
  }

  @override
  Future<Map<String, dynamic>> getHotelsRaw({
    required String locationKey,
    int limit = 10,
    int offset = 0,
  }) {
    return remoteDataSource.getHotelsRaw(
      locationKey: locationKey,
      limit: limit,
      offset: offset,
    );
  }
}
