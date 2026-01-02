import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../injection/service_locator.dart';
import '../../data/models/hotel_model.dart';
import '../../data/repository/home_repository.dart';

class HomeNotifier extends AsyncNotifier<List<HotelModel>> {
  HomeRepository get _repo => sl<HomeRepository>();

  int _limit = 3;
  int _offset = 0;
  bool _hasMore = true;
  String choosenCity = 'Cairo';
  late int _maxOffset; // أقصى offset
  @override
  Future<List<HotelModel>> build() async {
    _offset = 0;
    _hasMore = true;

    final result = await _repo.getHotelsRaw(
      locationKey: getCityCode(choosenCity),
      limit: _limit,
      offset: _offset,
    );

    final totalCount = result['result']['total_count'] ?? 0;
    _maxOffset = (totalCount / _limit).ceil() - 1;

    final hotels =
        (result['result']['list'] as List)
            .map((e) => HotelModel.fromJson(e))
            .toList();

    _offset += 1;
    if (_offset > _maxOffset) _hasMore = false;

    return hotels;
  }

  Future<void> refreshHotels() async {
    print('choosenCity: $choosenCity');
    state = const AsyncLoading();
    _offset = 0;
    _hasMore = true;
    state = await AsyncValue.guard(() async {
      final hotels = await _repo.getHotels(
        locationKey: getCityCode(choosenCity),
        limit: _limit,
        offset: _offset,
      );
      _offset += 1;
      if (_offset > _maxOffset) _hasMore = false;
      return hotels;
    });
  }

  Future<void> loadMoreHotels() async {
    if (!_hasMore || state.isLoading) return;

    state = await AsyncValue.guard(() async {
      final currentHotels = state.value ?? [];

      final newHotels = await _repo.getHotels(
        locationKey: getCityCode(choosenCity),
        limit: _limit,
        offset: _offset,
      );

      if (newHotels.isEmpty) {
        _hasMore = false;
        return currentHotels;
      }
      final hotelsToAdd =
          newHotels
              .where(
                (h) => !currentHotels.any((existing) => existing.key == h.key),
              )
              .toList();

      _offset += 1;
      if (_offset > _maxOffset || hotelsToAdd.isEmpty) _hasMore = false;

      return [...currentHotels, ...hotelsToAdd];
    });
  }

  String getCityCode(String cityName) {
    switch (cityName) {
      case 'Cairo':
        return 'g294201';
      case 'Alexandria':
        return 'g295398';
      case 'Giza':
        return 'g294202';
      case 'Luxor':
        return 'g294205';
      case 'Aswan':
        return 'g294204';
      case 'Hurghada':
        return 'g297549';
      case 'Sharm El Sheikh':
        return 'g297555';
      case 'Marsa Matruh': // مرسى مطروح
        return 'g424910';
      case 'El Gouna': // الجونة
        return 'g297548';
      case 'Dahab':
        return 'g297547';
      case 'Port Said': // بورسعيد
        return 'g297543';
      case 'Ras Sedr': // راس صدر
        return 'g297544';
      case 'Ras El Bar': // راس البر
        return 'g1509050';
      case 'Marsa Alam': // مرسى علم
        return 'g311425';
      case 'Ain Sukhna':
        return 'g938947';
      default:
        return 'g294201'; // Cairo كافتراضي
    }
  }
}
