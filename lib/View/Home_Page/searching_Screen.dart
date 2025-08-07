import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
 import 'package:com.apnaecom/Controller/ProductsProvider/ProductSearchingProvider/ProductSearchProvider.dart';
import 'package:com.apnaecom/View/Apps_Logo/ImageUrl.dart';
import 'package:com.apnaecom/View/Home_Page/Home_Page.dart';

import '../../Controller/ProductsProvider/WishlistProvider/FavoriteProvider.dart';
import 'Products_Page/ProductDetails_Screen.dart';

class SearchScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final searchProvider = Provider.of<SearchProvider>(context);

    return Scaffold(
      appBar: AppBar(

        title: Text('Product Search'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search for products...',
                suffixIcon: Icon(Icons.search),
              ),
              onChanged: (query) {
                searchProvider.searchProducts(query);
              },
            ),
          ),
          if (searchProvider.isLoading)
            CircularProgressIndicator(),
          if (!searchProvider.isLoading && searchProvider.searchResults.isEmpty)
            Text('No product found'),
          if (!searchProvider.isLoading && searchProvider.searchResults.isNotEmpty)
            Expanded(
              child: ListView.builder(
                itemCount: searchProvider.searchResults.length,
                itemBuilder: (context, index) {
                  final product = searchProvider.searchResults[index];
                  return ListTile(
                    title: Text(product['title']),
                    subtitle: Text('Amount: ${product['amount']}'),
                    onTap: () {
                      // Pass the full product details to the detail screen
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailScreen(product: product),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class ProductDetailScreen extends StatelessWidget {
  final Map<String, dynamic> product;

  ProductDetailScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: (){
              Navigator.pop(context);
             // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Home_Screen()));
            }, icon: Icon(Icons.arrow_back_ios_new),
        ),
        title: Text(product['title']),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: GestureDetector(
            onTap: () {
              // Navigate to the next page (e.g., another detailed screen)
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetail_Screen(productId: product['id'], fullGalleryUrls: [],),
                ),
              );
            },
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                        child: product['feature_image'] != null &&
                            product['feature_image'].isNotEmpty
                            ? Image.network(
                          "$ImageBaseUrl${product['feature_image']}",
                          height: 120,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 100,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.grey[400],
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(12),
                                  topLeft: Radius.circular(12),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  'No Image',
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          },
                        )
                            : Container(
                          height: 120,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.grey[400],
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(12),
                              topLeft: Radius.circular(12),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'No Image',
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Favorite Icon in top-right corner
                      Positioned(
                        top: 8,
                        right: 8,
                        child: GestureDetector(
                          onTap: () async {
                            bool success = await Provider.of<FavoriteProvider>(
                                context, listen: false)
                                .toggleFavorite(product['id']);

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(success
                                    ? 'Added to favorites!'
                                    : 'Failed to add to favorites!'),
                              ),
                            );
                          },
                          child: Consumer<FavoriteProvider>(
                            builder: (context, favoriteProvider, child) {
                              return Icon(
                                favoriteProvider.isFavorite(product['id'])
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                size: 24,
                                color: favoriteProvider.isFavorite(product['id'])
                                    ? Colors.red
                                    : Colors.grey,
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Container(
                    padding: EdgeInsets.only(left: 12, right: 12, top: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product['title'] ?? 'No Title',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              '₹${product['amount']}',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              '₹${product['mrp']}',
                              style: TextStyle(
                                fontSize: 12,
                                decoration: TextDecoration.lineThrough,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
                        Text(
                          "🚚 Free Delivery",
                          style: TextStyle(fontSize: 12, color: Colors.blue),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
