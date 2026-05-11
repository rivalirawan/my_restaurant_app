import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/api/api_service.dart';
import '../data/models/restaurant.dart';
import '../provider/database_provider.dart';
import '../utils/result_state.dart';

class RestaurantCard extends StatelessWidget {
  final Restaurant restaurant;
  final VoidCallback onTap;

  const RestaurantCard({
    super.key,
    required this.restaurant,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: 8.0,
      ),
      onTap: onTap,
      leading: Hero(
        tag: restaurant.id,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            '${ApiService.baseUrl}/images/small/${restaurant.pictureId}',
            width: 80,
            height: 80,
            fit: BoxFit.cover,
            errorBuilder: (ctx, error, stackTrace) => const Icon(Icons.error),
          ),
        ),
      ),
      title: Text(
        restaurant.name,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.location_on, size: 16, color: Colors.grey),
              const SizedBox(width: 4),
              // Perbaikan: Tambahkan Expanded agar nama kota tidak overflow
              Expanded(
                child: Text(restaurant.city, overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
          Row(
            children: [
              const Icon(Icons.star, size: 16, color: Colors.orange),
              const SizedBox(width: 4),
              Text(restaurant.rating.toString()),
            ],
          ),
        ],
      ),
      trailing: Consumer<DatabaseProvider>(
        builder: (context, provider, child) {
          final state = provider.state;
          bool isFavorite = false;

          if (state is LoadedState<List<Restaurant>>) {
            isFavorite = state.data.any((r) => r.id == restaurant.id);
          }

          return IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.grey,
            ),
            onPressed: () {
              if (isFavorite) {
                provider.removeFavorite(restaurant.id);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${restaurant.name} dihapus dari Favorit'),
                    duration: const Duration(seconds: 1),
                  ),
                );
              } else {
                provider.addFavorite(restaurant);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${restaurant.name} ditambahkan ke Favorit'),
                    duration: const Duration(seconds: 1),
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }
}
