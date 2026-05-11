import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:my_restaurant_app/data/api/api_service.dart';
import 'package:my_restaurant_app/data/models/restaurant.dart';
import 'package:my_restaurant_app/provider/restaurant_provider.dart';
import 'package:my_restaurant_app/utils/result_state.dart';

import 'restaurant_provider_test.mocks.dart';

@GenerateMocks([ApiService])
void main() {
  late MockApiService mockApiService;
  late RestaurantProvider restaurantProvider;

  setUp(() {
    mockApiService = MockApiService();
  });

  // dummy data
  final testRestaurantList = [
    Restaurant(
      id: 'rqdv5juczeskfw1e867',
      name: 'Melting Pot',
      description: 'Lorem ipsum',
      pictureId: '14',
      city: 'Medan',
      rating: 4.2,
    ),
  ];

  group('RestaurantProvider Tests', () {
    test('1. Memastikan state awal provider harus didefinisikan (Loading)', () {
      when(mockApiService.getList()).thenAnswer((_) async => []);

      restaurantProvider = RestaurantProvider(apiService: mockApiService);

      expect(restaurantProvider.state, isA<LoadingState<List<Restaurant>>>());
    });

    test(
      '2. Memastikan harus mengembalikan daftar restoran ketika API berhasil',
      () async {
        when(
          mockApiService.getList(),
        ).thenAnswer((_) async => testRestaurantList);

        restaurantProvider = RestaurantProvider(apiService: mockApiService);

        await restaurantProvider.fetchRestaurants();

        expect(restaurantProvider.state, isA<LoadedState<List<Restaurant>>>());

        final state = restaurantProvider.state as LoadedState<List<Restaurant>>;
        expect(state.data, equals(testRestaurantList));
      },
    );

    test(
      '3. Memastikan harus mengembalikan kesalahan ketika pengambilan data API gagal',
      () async {
        when(mockApiService.getList()).thenThrow(Exception('No Internet'));

        restaurantProvider = RestaurantProvider(apiService: mockApiService);

        await restaurantProvider.fetchRestaurants();

        expect(restaurantProvider.state, isA<ErrorState<List<Restaurant>>>());
      },
    );
  });
}
