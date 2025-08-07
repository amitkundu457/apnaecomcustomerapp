import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:com.apnaecom/View/Apps_Logo/ImageUrl.dart';
import 'package:com.apnaecom/View/Utils/DefaultColor.dart';
import '../../Controller/ProductsProvider/WishlistProvider/FavoriteProvider.dart';

// class WishlistScreen extends StatefulWidget {
//   final int initialTabIndex;
//
//   WishlistScreen({this.initialTabIndex = 1});
//
//   @override
//   _WishlistScreenState createState() => _WishlistScreenState();
// }
//
// class _WishlistScreenState extends State<WishlistScreen> with SingleTickerProviderStateMixin {
//   TabController? _tabController;
//   bool showInStockOnly = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(
//       length: 3,
//       vsync: this,
//       initialIndex: widget.initialTabIndex,
//     );
//     Provider.of<WishlistProvider>(context, listen: false).fetchWishlist(); // Fetch wishlist on init
//   }
//
//   @override
//   void dispose() {
//     _tabController?.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       backgroundColor: Colors.grey[200],
//       appBar: AppBar(
//         //foregroundColor: Colors.white,
//         // leading: IconButton(onPressed: (){
//         //  }, icon: Icon(Icons.arrow_back_ios_new)),
//         title: Text('My Wishlist Products'),
//         bottom: TabBar(
//           controller: _tabController,
//           tabs: [
//             Tab(text: 'Wishlist'),
//             Tab(text: 'Shared'),
//             Tab(text: 'Viewed'),
//           ],
//         ),
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         children: [
//           buildWishlistUI(width),
//           Center(child: Text('Shared products will appear here.')),
//           Center(child: Text('Recently viewed products will appear here.')),
//         ],
//       ),
//     );
//   }
//
//   Widget buildWishlistUI(double width) {
//     return Consumer<WishlistProvider>(
//       builder: (context, wishlistProvider, child) {
//         var products = showInStockOnly
//             ? wishlistProvider.wishlistProducts
//             .where((product) => !product['isOutOfStock'])
//             .toList()
//             : wishlistProvider.wishlistProducts;
//
//         return Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 7.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text('Show in stock products only'),
//                   Switch(
//                     value: showInStockOnly,
//                     onChanged: (val) {
//                       setState(() {
//                         showInStockOnly = val;
//                       });
//                     },
//                   ),
//                 ],
//               ),
//             ),
//             Expanded(
//               child: GridView.builder(
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: width < 400 ? 2 : 3,
//                   mainAxisSpacing: 2,
//                   crossAxisSpacing: 0,
//                   childAspectRatio: 0.8,
//                 ),
//                 itemCount: products.length,
//                 itemBuilder: (context, index) {
//                   return WishlistCard(
//                     productName: products[index]['productName'],
//                     price: products[index]['price'],
//                     imageUrl: products[index]['imageUrl'],
//                     isOutOfStock: products[index]['isOutOfStock'],
//                   );
//                 },
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

class WishlistScreen extends StatefulWidget {
  @override
  _WishlistScreenState createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  bool showInStockOnly = false;

  @override
  void initState() {
    super.initState();
    Provider.of<WishlistProvider>(context, listen: false).fetchWishlist();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        backgroundColor: DefaultColor.mainColor,
        foregroundColor: DefaultColor.white,
        title: Text('My Wishlist Products'),
      ),
      body: buildWishlistUI(width),
    );
  }

  Widget buildWishlistUI(double width) {
    return Consumer<WishlistProvider>(
      builder: (context, wishlistProvider, child) {
        var products = showInStockOnly
            ? wishlistProvider.wishlistProducts
            .where((product) => !product['isOutOfStock'])
            .toList()
            : wishlistProvider.wishlistProducts;

        return Column(
          children: [
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 7.0),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //     children: [
            //       Text('Show in stock products only'),
            //       Switch(
            //         value: showInStockOnly,
            //         onChanged: (val) {
            //           setState(() {
            //             showInStockOnly = val;
            //           });
            //         },
            //       ),
            //     ],
            //   ),
            // ),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: width < 400 ? 2 : 3,
                  mainAxisSpacing: 2,
                  crossAxisSpacing: 0,
                  childAspectRatio: 0.8,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return WishlistCard(
                    productName: products[index]['productName'],
                    price: products[index]['price'],
                    imageUrl: products[index]['imageUrl'],
                    isOutOfStock: products[index]['isOutOfStock'],
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class WishlistCard extends StatelessWidget {
  final String productName;
  final String price;
  final String? imageUrl;
  final bool isOutOfStock;

  WishlistCard({
    required this.productName,
    required this.price,
    required this.imageUrl,
    this.isOutOfStock = false,
  });

  @override
  Widget build(BuildContext context) {
    final widthsize= MediaQuery.of(context).size;
    final heightsize= MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.only(left: 4.0,right: 4),
      child: Card(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                imageUrl == null || imageUrl!.isEmpty
                    ? Container(
                  height: 100,
                  color: Colors.red,
                  child: Center(
                    child: Text(
                      'No Image',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                )
                    : Image.network(
                  '$ImageBaseUrl${imageUrl}',
                  height: 90,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      height: 100,
                      color: Colors.grey[200],
                      child: Center(child: CircularProgressIndicator()),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                        color: Colors.grey,
                      ),
                      child: Center(
                        child: Text(
                          'Error Loading Image',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    );
                  },
                ),

                // Favorite Icon
                Positioned(
                  top: 7,
                  right: 7,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.favorite, color: Colors.red),
                  ),
                ),

                // Out of Stock Label
                if (isOutOfStock)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      color: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      child: Text(
                        'OUT OF STOCK',
                        style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(productName, style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('₹$price', style: TextStyle(color: Colors.green)),
                  //Text('$price $discount off', style: TextStyle(color: Colors.green)),
                  // Text(deliveryStatus, style: TextStyle(color: Colors.black)),
                  // Text('$rating ★ ($ratingCount)', style: TextStyle(color: Colors.black)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// class WishlistCard extends StatelessWidget {
//   final String productName;
//   final String price;
//   final String imageUrl;
//   final bool isOutOfStock;
//
//   WishlistCard({
//     required this.productName,
//     required this.price,
//     required this.imageUrl,
//     this.isOutOfStock = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Stack(
//             children: [
//               Image.network(imageUrl, height: 140, width: double.infinity, fit: BoxFit.cover),
//               if (isOutOfStock)
//                 Positioned(
//                   top: 8,
//                   left: 8,
//                   child: Container(
//                     color: Colors.white,
//                     child: Text('OUT OF STOCK', style: TextStyle(color: Colors.grey)),
//                   ),
//                 ),
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(productName, style: TextStyle(fontWeight: FontWeight.bold)),
//                 Text('₹$price', style: TextStyle(color: Colors.green)),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'dart:convert'; // For decoding the API response
// import 'package:http/http.dart' as http; // For making API requests
// import 'package:shared_preferences/shared_preferences.dart'; // For accessing customer ID from SharedPreferences
//
// import 'Profile_Screen.dart';
//
// class WishlistScreen extends StatefulWidget {
//   final int initialTabIndex;
//
//   WishlistScreen({this.initialTabIndex = 1});
//
//   @override
//   _WishlistScreenState createState() => _WishlistScreenState();
// }
//
// class _WishlistScreenState extends State<WishlistScreen> with SingleTickerProviderStateMixin {
//   TabController? _tabController;
//   bool showInStockOnly = false; // Boolean to control switch state
//   List<Map<String, dynamic>> products = []; // Updated to be fetched from the API
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(
//       length: 3,
//       vsync: this,
//       initialIndex: widget.initialTabIndex,
//     );
//     fetchWishlistData(); // Fetch wishlist data when screen loads
//   }
//
//   Future<void> fetchWishlistData() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     int? customerId = prefs.getInt('access_token'); // Fetch customerId from SharedPreferences
//
//     if (customerId != null) {
//       final url = 'https://ecom.equi.co.in/api/wishlist?customer_id=$customerId';
//       final response = await http.get(Uri.parse(url));
//
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         final List wishlist = data['wishlist'];
//
//         // Mapping API data to the format required by the UI
//         setState(() {
//           products = wishlist.map((item) {
//             final product = item['product_detail'];
//             return {
//               'productName': product['title'] ?? 'N/A',
//               'price': '₹${product['amount']}', // Show the amount as price
//               'discount': '₹${product['mrp']}', // Show the MRP as discount
//               'deliveryStatus': 'Free Delivery', // Default delivery status
//               'imageUrl': product['feature_image'] ?? 'assets/Images/default.jpg',
//               'rating': 4.0, // Placeholder rating (modify if available)
//               'ratingCount': 1000, // Placeholder rating count (modify if available)
//               'isOutOfStock': product['total_stock'] == 0,
//             };
//           }).toList();
//           isLoading = false;
//         });
//       } else {
//         // Handle API error
//         setState(() {
//           isLoading = false;
//         });
//         print('Failed to load wishlist');
//       }
//     } else {
//       print('Customer ID not found in SharedPreferences');
//     }
//   }
//
//   @override
//   void dispose() {
//     _tabController?.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//             Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(builder: (context) => Profile_Screen()),
//             );
//           },
//           icon: Icon(Icons.arrow_back_ios_new),
//         ),
//         title: Text(
//           'My Wishlist Products',
//           style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
//         ),
//         actions: [
//           Icon(Icons.search, size: 27),
//           SizedBox(width: 17),
//           Padding(
//             padding: const EdgeInsets.only(right: 7.0),
//             child: Stack(
//               children: [
//                 Icon(Icons.shopping_cart_outlined, size: 27),
//                 Positioned(
//                   right: 0,
//                   child: Container(
//                     padding: EdgeInsets.all(4),
//                     decoration: BoxDecoration(
//                       color: Colors.purple,
//                       shape: BoxShape.circle,
//                     ),
//                     child: Text(
//                       '18',
//                       style: TextStyle(color: Colors.white, fontSize: 7),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//         bottom: TabBar(
//           controller: _tabController,
//           labelColor: Colors.purple,
//           unselectedLabelColor: Colors.black,
//           indicatorColor: Colors.purple,
//           tabs: [
//             Tab(text: 'Wishlist'),
//             Tab(text: 'Shared'),
//             Tab(text: 'Viewed'),
//           ],
//         ),
//       ),
//       body: isLoading
//           ? Center(child: CircularProgressIndicator()) // Show loader when data is being fetched
//           : TabBarView(
//         controller: _tabController,
//         children: [
//           // Wishlist Tab UI
//           buildWishlistUI(width),
//
//           // Shared Tab UI
//           Center(child: Text('Shared products will appear here.')),
//
//           // Viewed Tab UI
//           Center(child: Text('Recently viewed products will appear here.')),
//         ],
//       ),
//     );
//   }
//
//   // Wishlist Tab UI
//   Widget buildWishlistUI(double width) {
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text('Show in stock products only'),
//               Switch(
//                 value: showInStockOnly,
//                 onChanged: (val) {
//                   setState(() {
//                     showInStockOnly = val; // Update the switch state
//                   });
//                 },
//               ),
//             ],
//           ),
//         ),
//         Expanded(
//           child: GridView.builder(
//             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: width < 400 ? 2 : 3, // Adjust grid columns based on screen size
//               mainAxisSpacing: 2,
//               crossAxisSpacing: 7,
//               childAspectRatio: 0.7, // Adjust card height
//             ),
//             itemCount: products.length, // Set itemCount to the length of the products list
//             itemBuilder: (context, index) {
//               return WishlistCard(
//                 productName: products[index]['productName'],
//                 price: products[index]['price'],
//                 discount: products[index]['discount'],
//                 deliveryStatus: products[index]['deliveryStatus'],
//                 imageUrl: products[index]['imageUrl'],
//                 rating: products[index]['rating'],
//                 ratingCount: products[index]['ratingCount'],
//                 isOutOfStock: products[index]['isOutOfStock'], mrp: '',
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
//
//
// class WishlistCard extends StatelessWidget {
//   final String productName;
//   final String price;
//   final String mrp;
//   final String imageUrl;
//   final bool isOutOfStock;
//
//   WishlistCard({
//     required this.productName,
//     required this.price,
//     required this.mrp,
//     required this.imageUrl,
//     this.isOutOfStock = false, required discount, required deliveryStatus, required rating, required ratingCount,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Stack(
//             children: [
//               Image.network('https://ecom.equi.co.in/storage/$imageUrl', height: 140, width: double.infinity, fit: BoxFit.cover),
//               if (isOutOfStock)
//                 Positioned(
//                   top: 8,
//                   left: 8,
//                   child: Container(
//                     color: Colors.white,
//                     child: Text('OUT OF STOCK', style: TextStyle(color: Colors.grey)),
//                   ),
//                 ),
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(productName, style: TextStyle(fontWeight: FontWeight.bold)),
//                 Text('₹$price (MRP ₹$mrp)', style: TextStyle(color: Colors.green)),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
