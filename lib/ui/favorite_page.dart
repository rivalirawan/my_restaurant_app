import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/api/api_service.dart';
import '../data/models/restaurant.dart';
import '../provider/database_provider.dart';
import '../provider/detail_provider.dart';
import '../utils/result_state.dart';
import '../widgets/restaurant_card.dart';
import 'detail_page.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Restoran Favorit')),
      body: Consumer<DatabaseProvider>(
        builder: (context, provider, child) {
          final state = provider.state;

          return RefreshIndicator(
            onRefresh: () async {
              await provider.getFavorites();
            },
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                if (state is LoadingState<List<Restaurant>>)
                  const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (state is ErrorState<List<Restaurant>>)
                  SliverFillRemaining(child: Center(child: Text(state.message)))
                else if (state is LoadedState<List<Restaurant>>)
                  if (state.data.isEmpty)
                    const SliverFillRemaining(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.favorite_border,
                              size: 64,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 16),
                            Text(
                              'Belum ada restoran favorit.',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final restaurant = state.data[index];
                        return RestaurantCard(
                          restaurant: restaurant,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ChangeNotifierProvider(
                                  create: (_) =>
                                      DetailProvider(apiService: ApiService())
                                        ..fetchDetail(restaurant.id),
                                  child: DetailPage(restaurant: restaurant),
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
    );
  }
}
