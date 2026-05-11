import 'package:flutter/material.dart';
import 'package:my_restaurant_app/widgets/review_form_dialog.dart';
import 'package:provider/provider.dart';

import '../data/api/api_service.dart';
import '../data/models/restaurant.dart';
import '../data/models/restaurant_detail.dart';
import '../provider/database_provider.dart';
import '../provider/detail_provider.dart';
import '../utils/result_state.dart';
import '../widgets/custom_error_widget.dart';

class DetailPage extends StatelessWidget {
  final Restaurant restaurant;

  const DetailPage({super.key, required this.restaurant});

  void _showReviewDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (contextDialog) => ReviewFormDialog(restaurant: restaurant),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          await context.read<DetailProvider>().fetchDetail(restaurant.id);
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverAppBar(
              expandedHeight: 250,
              pinned: true,
              leading: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundColor: Colors.black.withValues(alpha: 0.5),
                  child: const BackButton(color: Colors.white),
                ),
              ),
              actions: [
                Consumer<DatabaseProvider>(
                  builder: (context, dbProvider, child) {
                    final state = dbProvider.state;
                    bool isFavorite = false;

                    if (state is LoadedState<List<Restaurant>>) {
                      isFavorite = state.data.any((r) => r.id == restaurant.id);
                    }

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CircleAvatar(
                        backgroundColor: Colors.black.withValues(alpha: 0.5),
                        child: IconButton(
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? Colors.red : Colors.white,
                          ),
                          onPressed: () {
                            if (isFavorite) {
                              dbProvider.removeFavorite(restaurant.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Dihapus dari Favorit'),
                                ),
                              );
                            } else {
                              dbProvider.addFavorite(restaurant);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Ditambahkan ke Favorit'),
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    );
                  },
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  restaurant.name,
                  style: const TextStyle(color: Colors.white),
                ),
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Hero(
                      tag: restaurant.id,
                      child: Image.network(
                        '${ApiService.baseUrl}/images/large/${restaurant.pictureId}',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[300],
                            child: const Icon(
                              Icons.broken_image,
                              size: 100,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 60,
                        color: Colors.black.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Consumer<DetailProvider>(
                builder: (context, provider, _) {
                  final state = provider.state;

                  if (state is LoadingState<RestaurantDetail>) {
                    return const Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  } else if (state is ErrorState<RestaurantDetail>) {
                    return CustomErrorWidget(
                      message: state.message,
                      icon: Icons.wifi_off_rounded,
                    );
                  } else if (state is LoadedState<RestaurantDetail>) {
                    final detail = state.data;
                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.location_on, color: Colors.red),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '${detail.address}, ${detail.city}',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.orange),
                              const SizedBox(width: 8),
                              Text(detail.rating.toString()),
                            ],
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Deskripsi',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(detail.description),
                          const SizedBox(height: 16),
                          const Text(
                            'Menu Makanan',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Wrap(
                            spacing: 8.0,
                            children: detail.menus.foods
                                .map((food) => Chip(label: Text(food.name)))
                                .toList(),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Menu Minuman',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Wrap(
                            spacing: 8.0,
                            children: detail.menus.drinks
                                .map((drink) => Chip(label: Text(drink.name)))
                                .toList(),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Ulasan Pelanggan',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add_comment),
                                onPressed: () => _showReviewDialog(context),
                              ),
                            ],
                          ),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: detail.customerReviews.length,
                            itemBuilder: (context, index) {
                              final review = detail.customerReviews[index];
                              return Card(
                                child: ListTile(
                                  title: Text(review.name),
                                  subtitle: Text(review.review),
                                  trailing: Text(
                                    review.date,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
