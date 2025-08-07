import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:com.apnaecom/View/Home_Page/AddToCard/Cart_Screen.dart';
import '../../../Controller/ProductsProvider/CategoryProvider/CategoryProductProvider.dart';
import '../../../Controller/ProductsProvider/WishlistProvider/FavoriteProvider.dart';
import '../../../Model/ProductModel/ProductModel.dart';
import '../../Apps_Logo/ImageUrl.dart';
import '../../Profile_Screen/Wishlist_Screen.dart';
import '../../Utils/DefaultColor.dart';
import '../Products_Page/ProductDetails_Screen.dart';

class CategorysProduct_Screen extends StatefulWidget {
  final int subCategoryId;

  const CategorysProduct_Screen({super.key, required this.subCategoryId});

  @override
  State<CategorysProduct_Screen> createState() =>
      _CategorysProduct_ScreenState();
}

class _CategorysProduct_ScreenState extends State<CategorysProduct_Screen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<CategoryProductProvider>(context, listen: false).fetchProducts(widget.subCategoryId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final widthSize = MediaQuery.of(context).size.width;
    final heightSize = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: DefaultColor.mainColor,
        foregroundColor: Colors.white,
        title: Text("CATEGORIES"),
        actions: [

          IconButton(icon: Icon(Icons.favorite_border), onPressed: () {
           // Navigator.push(context, MaterialPageRoute(builder: (context)=> WishlistScreen(initialTabIndex: 0,)));
           Navigator.push(context, MaterialPageRoute(builder: (context)=> WishlistScreen()));

          }),
          Stack(
            children: [
              IconButton(
                  icon: Icon(Icons.shopping_cart_outlined, color: Colors.white),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> Cart_Screen()));
                  }),
              // Positioned(
              //   right: 8,
              //   top: 8,
              //   child: CircleAvatar(
              //     radius: 8,
              //     backgroundColor: Colors.pink,
              //     child: Text('3',
              //         style: TextStyle(fontSize: 12, color: Colors.white)),
              //   ),
              // ),
            ],
          ),
        ],
      ),
      body: Consumer<CategoryProductProvider>(
        builder: (context, productProvider, child) {
          if (productProvider!.products.isEmpty) {
            return Center(child: CircularProgressIndicator());
          }
          return GridView.builder(
           // physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 0,
              mainAxisSpacing: 0,
              childAspectRatio: 0.8,
            ),
            itemCount: productProvider.products.length,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  final clickedProduct = productProvider.products[index];

                  // Check if product ID is valid and navigate
                  if (clickedProduct.id != null &&
                      clickedProduct.id > 0) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetail_Screen(
                          productId: clickedProduct.id, fullGalleryUrls: [],
                          // Pass product ID
                          // selectedProductList:
                          //     selectedProductList, // Pass the list with only the selected product
                        ),
                      ),
                    );
                  } else {
                    // Show an error if no valid product ID
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text(
                              'Product data is not yet available.')),
                    );
                  }
                },
                child: buildProductCard(
                    productProvider!.products[index], context),
              );
            },
          );
        },
      ),
    );
  }

  Widget buildProductCard(ProductModel product, BuildContext context) {
    return Card(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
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
                  child: product.featureImage != null &&
                          product.featureImage!.isNotEmpty
                      ? Image.network(
                          '$ImageBaseUrl${product.featureImage!}',
                          height: 110,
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
                // Favorite Icon positioned in the top-right corner
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    // Inside the buildProductCard method, update the onTap method for the favorite icon:
                    onTap: () async {
                      // Call the provider's toggleFavorite method and wait for the result
                      bool success = await Provider.of<FavoriteProvider>(
                        context,
                        listen: false,
                      ).toggleFavorite(product.id);

                      // Check if the favorite was successfully stored
                      if (success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Added to favorites!')),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text('Failed to add to favorites!')),
                        );
                      }
                    },
                    child: Consumer<FavoriteProvider>(
                      builder: (context, favoriteProvider, child) {
                        return Icon(
                          favoriteProvider.isFavorite(product.id)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          size: 24,
                          color: favoriteProvider.isFavorite(product.id)
                              ? Colors.red
                              : Colors.white,
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 4),
            Container(
              padding: EdgeInsets.only(left: 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title?.toString() ?? 'No Title',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        '₹${product.amount}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      SizedBox(width: 5),
                      Text(
                        '₹${product.mrp}',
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
    );
  }
}
