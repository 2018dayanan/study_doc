import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class NearbyBooksScreen extends StatelessWidget {
  const NearbyBooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data for demonstration
    final List<Map<String, dynamic>> nearbyBooks = [
      {
        'title': 'The Great Gatsby',
        'price': '\$12.99',
        'image': 'https://images.unsplash.com/photo-1543005128-d39e5033c5e0?q=80&w=3087&auto=format&fit=crop',
        'isFavorite': false,
      },
      {
        'title': 'To Kill a Mockingbird',
        'price': '\$15.50',
        'image': 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?q=80&w=3087&auto=format&fit=crop',
        'isFavorite': true,
      },
      {
        'title': '1984',
        'price': '\$10.00',
        'image': 'https://images.unsplash.com/photo-1541963463532-d68292c34b19?q=80&w=3088&auto=format&fit=crop',
        'isFavorite': false,
      },
      {
        'title': 'The Catcher in the Rye',
        'price': '\$11.25',
        'image': 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=2998&auto=format&fit=crop',
        'isFavorite': false,
// ... and more mocks
      },
       {
        'title': 'The Hobbit',
        'price': '\$14.99',
        'image': 'https://images.unsplash.com/photo-1621351111082-990793618491?q=80&w=3031&auto=format&fit=crop',
        'isFavorite': true,
      },
      {
        'title': 'Brave New World',
        'price': '\$13.40',
        'image': 'https://images.unsplash.com/photo-1532012197267-da84d127e765?q=80&w=3087&auto=format&fit=crop',
        'isFavorite': false,
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              'Books Near You',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Discover great reads in your neighborhood',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.68,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: nearbyBooks.length,
                itemBuilder: (context, index) {
                  return _BookCard(book: nearbyBooks[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookCard extends StatelessWidget {
  final Map<String, dynamic> book;

  const _BookCard({required this.book});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Section
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    image: DecorationImage(
                      image: NetworkImage(book['image']),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(
                        book['isFavorite'] ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        color: book['isFavorite'] ? Colors.red : AppColors.textSecondary,
                        size: 20,
                      ),
                      onPressed: () {
                        // Toggle favorite
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Info Section
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book['title'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    book['price'],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
