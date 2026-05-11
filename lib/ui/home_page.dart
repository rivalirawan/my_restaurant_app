import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/api/api_service.dart';
import '../data/models/restaurant.dart';
import '../provider/detail_provider.dart';
import '../provider/restaurant_provider.dart';
import '../utils/result_state.dart';
import '../widgets/custom_error_widget.dart';
import '../widgets/restaurant_card.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Restaurant App')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari restoran',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                context.read<RestaurantProvider>().searchRestaurants(value);
              },
            ),
          ),
          Expanded(
            child: Consumer<RestaurantProvider>(
              builder: (context, provider, _) {
                final state = provider.state;

                return RefreshIndicator(
                  onRefresh: () async {
                    final query = _searchController.text;
                    if (query.isNotEmpty) {
                      context.read<RestaurantProvider>().searchRestaurants(
                        query,
                      );
                    } else {
                      context.read<RestaurantProvider>().searchRestaurants('');
                    }
                    await Future.delayed(const Duration(seconds: 1));
                  },
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      if (state is LoadingState<List<Restaurant>>)
                        const SliverFillRemaining(
                          child: Center(child: CircularProgressIndicator()),
                        )
                      else if (state is ErrorState<List<Restaurant>>)
                        SliverFillRemaining(
                          child: CustomErrorWidget(
                            message: state.message,
                            icon: Icons.signal_wifi_off,
                          ),
                        )
                      else if (state is LoadedState<List<Restaurant>>)
                        SliverList(
                          delegate: SliverChildBuilderDelegate((
                            context,
                            index,
                          ) {
                            final restaurant = state.data[index];
                            return RestaurantCard(
                              restaurant: restaurant,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        ChangeNotifierProvider(
                                          create: (_) => DetailProvider(
                                            apiService: ApiService(),
                                          )..fetchDetail(restaurant.id),
                                          child: DetailPage(
                                            restaurant: restaurant,
                                          ),
                                        ),
                                  ),
                                );
                              },
                            );
                          }, childCount: state.data.length),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
