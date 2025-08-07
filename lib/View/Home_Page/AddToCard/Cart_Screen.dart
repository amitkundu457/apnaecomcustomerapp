// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:provider/provider.dart';
// import 'package:com.apnaecom/View/Apps_Logo/ImageUrl.dart';
// import 'package:com.apnaecom/View/Home_Page/BuyNow_Page/Order&Payment_Page/PlaceOrder_Screen.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../../Controller/Api/Api Const.dart';
// import '../../../Controller/ProductsProvider/AddToCardProvider/AddToCartProvider.dart';
// import '../../../Model/CartModel/CartSummary.dart';
// import '../../../Model/ProductDetailsModel/ProductModels.dart';
// import '../../Utils/DefaultColor.dart';
//
// class Cart_Screen extends StatefulWidget {
//   @override
//   _Cart_ScreenState createState() => _Cart_ScreenState();
// }
//
// class _Cart_ScreenState extends State<Cart_Screen> {
//  // static const String ImageBaseUrl = "$ImageBaseUrl"; // set your base URL
//
//   @override
//   void initState() {
//     super.initState();
//     final cartProvider = Provider.of<CartProviderGet>(context, listen: false);
//     cartProvider.fetchCartItems();
//   }
//
//   Widget _buildNoImagePlaceholder() {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.grey,
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Center(
//         child: Text(
//           'No Image',
//           style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//     final cartProvider = Provider.of<CartProviderGet>(context);
//
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: DefaultColor.mainColor,
//         title: Text(
//           "CART",
//           style: TextStyle(color: Colors.white),
//         ),
//         leading: IconButton(
//           icon: Icon(
//             Icons.arrow_back,
//             color: Colors.white,
//           ),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: cartProvider.cartItems.isEmpty
//           ? Center(child: CircularProgressIndicator())
//           : SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(7.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Cart Items
//               ...cartProvider.cartItems.map((item) {
//                 return _buildCartItem(
//                   screenWidth,
//                   screenHeight,
//                   id: item.id,
//                   productImage: item.product.featureImage,
//                   productName: item.productName,
//                   productPrice: item.price,
//                   quantity: item.quantity,
//                   context: context,
//                   onRemove: () {
//                     cartProvider.removeCartItem(item.id);
//                   },
//                 );
//               }).toList(),
//
//
//               SizedBox(height: 10),
//
//               // Confirm Button (currently no navigation)
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.grey[200],
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                   ),
//                   onPressed: () {
//                     // Add your confirm action here
//                   },
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         'Confirm to Proceed',
//                         style: TextStyle(fontSize: 16, color: Colors.black),
//                       ),
//                       Icon(Icons.keyboard_arrow_down, color: Colors.black),
//                     ],
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 10),
//
//               // Price Details (you can update this to your summary provider)
//               Container(
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   color: Colors.grey[200],
//                   borderRadius: BorderRadius.all(Radius.circular(12)),
//                 ),
//                 padding: EdgeInsets.all(12),
//                 child: Center(
//                   child: Text(
//                     "Price Details Section",
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                       fontSize: 17,
//                     ),
//                   ),
//                 ),
//               ),
//
//               _buildFooter(context),
//               SizedBox(height: 20),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCartItem(
//       double screenWidth,
//       double screenHeight, {
//         required int id,
//         String? productImage,
//         String? productName,
//         String? productPrice,
//         required int quantity,
//         required BuildContext context,
//         required VoidCallback onRemove,
//       }) {
//     return Container(
//       margin: EdgeInsets.symmetric(vertical: 6),
//       padding: EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.all(Radius.circular(7)),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: screenWidth * 0.3,
//             height: screenHeight * 0.2,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(7),
//             ),
//             clipBehavior: Clip.hardEdge,
//             child: (productImage != null && productImage.isNotEmpty)
//                 ? Image.network(
//               '$ImageBaseUrl$productImage',
//               fit: BoxFit.cover,
//               errorBuilder: (context, error, stackTrace) {
//                 return _buildNoImagePlaceholder();
//               },
//             )
//                 : _buildNoImagePlaceholder(),
//           ),
//           SizedBox(width: 17),
//           Expanded(
//             child: Container(
//               padding: EdgeInsets.only(top: 12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     productName ?? "No Name",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(height: 4),
//                   Text(
//                     '₹${productPrice ?? "0.00"}',
//                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
//                   ),
//                   SizedBox(height: 7),
//                   Text('Qty: $quantity'),
//                   SizedBox(height: 4),
//                   Row(
//                     children: [
//                       SizedBox(
//                         height: 40,
//                         child: TextButton(
//                           onPressed: () {
//                             showDialog(
//                               context: context,
//                               builder: (BuildContext dialogContext) {
//                                 return AlertDialog(
//                                   title: Text("Confirm Delete"),
//                                   content: Text(
//                                       "Are you sure you want to remove this item?"),
//                                   actions: [
//                                     TextButton(
//                                       child: Text("Cancel"),
//                                       onPressed: () {
//                                         Navigator.of(dialogContext).pop();
//                                       },
//                                     ),
//                                     TextButton(
//                                       child: Text("Delete"),
//                                       onPressed: () {
//                                         Navigator.of(dialogContext).pop();
//                                         onRemove();
//                                       },
//                                     ),
//                                   ],
//                                 );
//                               },
//                             );
//                           },
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Icon(Icons.close, color: Colors.grey),
//                               SizedBox(width: 2),
//                               Text(
//                                 "Remove",
//                                 style: TextStyle(color: Colors.grey),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildFooter(BuildContext context) {
//     final cartProvider = Provider.of<CartProviderGet>(context);
//     double totalAmount = 0;
//     for (var item in cartProvider.cartItems) {
//       double price = double.tryParse(item['price']?.toString() ?? '0') ?? 0;
//       int qty = item['quantity'] ?? 1;
//       totalAmount += price * qty;
//     }
//     return Container(
//       padding: EdgeInsets.all(12),
//       color: Colors.white,
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Expanded(
//             flex: 2,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   '₹${totalAmount.toStringAsFixed(2)}',
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
//                 ),
//                 SizedBox(height: 8),
//                 Text(
//                   'VIEW PRICE DETAILS',
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 12,
//                     color: Colors.purple,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             flex: 1,
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: DefaultColor.mainColor,
//                 padding: EdgeInsets.symmetric(vertical: 12),
//               ),
//               onPressed: () async {
//                 // ✅ 1. Convert cart items to G_ProductModel list
//                 List<G_ProductModel> selectedProductList = [];
//
//                 for (var item in cartProvider.cartItems) {
//                   selectedProductList.add(
//                     G_ProductModel(
//                       id: item['product_id'],
//                       title: item['product_name'] ?? '',
//                       amount: item['price']?.toString() ?? '0',
//                       mrp: item['mrp']?.toString() ?? '0',
//                       selectedQuantity: int.tryParse(item['quantity'].toString()) ?? 1,
//                       featureImage: "$ImageBaseUrl" +
//                           (item['feature_image'] ?? '').toString().replaceFirst(RegExp(r'^/+'), ''),
//                       description: item['description'],
//                     ),
//                   );
//                 }
//
//
//                 // ✅ 3. Get customerId from SharedPreferences
//                 final SharedPreferences prefs = await SharedPreferences.getInstance();
//                 String? customerId = prefs.getString('access_token'); // assuming access_token = customer ID
//
//                 if (customerId == null) {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(content: Text('Customer ID not found! Please login again.')),
//                   );
//                   return;
//                 }
//                 // ✅ 4. Navigate to Payment screen
//                 print("tryuwrghs$selectedProductList");
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => PaymentPleaceOrder_Screen2(
//                       selectedProductList: selectedProductList,
//                       customerId: customerId,
//                       totalAmount: totalAmount,
//                       //orderSummary: orderSummary, // if needed
//                     ),
//                   ),
//                 );
//               },
//               // onPressed: () {
//               //   // TODO: Navigate to order/checkout screen
//               //   Navigator.push(context, MaterialPageRoute(builder: (context)=>PaymentPleaceOrder_Screen2(selectedProductList: [], customerId: '20')));
//               // },
//               child: Text(
//                 'Continue',
//                 style: TextStyle(fontSize: 16, color: Colors.white),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Controller/ProductsProvider/AddToCardProvider/AddToCartProvider.dart';
import '../../../Model/CartModel/CartSummary.dart';
import '../../../Model/ProductDetailsModel/ProductModels.dart';
import '../../Utils/DefaultColor.dart';
import '../BuyNow_Page/Order&Payment_Page/PlaceOrder_Screen.dart';

class Cart_Screen extends StatefulWidget {
  const Cart_Screen({super.key});

  @override
  State<Cart_Screen> createState() => _Cart_ScreenState();
}

class _Cart_ScreenState extends State<Cart_Screen> {
  @override
  void initState() {
    super.initState();
    final cartProvider = Provider.of<CartProviderGet>(context, listen: false);
    cartProvider.fetchCartItems();
  }
  Widget _buildNoImagePlaceholder() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          'No Image',
          style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final cartProvider = Provider.of<CartProviderGet>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: DefaultColor.mainColor,
        title: Text("Cart", style: TextStyle(color: Colors.white)),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: cartProvider.isLoading
          ? Center(child: CircularProgressIndicator())
          : cartProvider.cartItems.isEmpty
          ? Center(child: Text("Your cart is empty!"))
          : Column(
        children: [

          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                await Provider.of<CartProviderGet>(context, listen: false).fetchCartItems();
              },
              child: ListView.builder(
                padding: EdgeInsets.all(8),
                itemCount: cartProvider.cartItems.length,
                itemBuilder: (context, index) {
                  CartItemModel item = cartProvider.cartItems[index];

                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      leading: item.productImage != null && item.productImage.isNotEmpty
                          ? Container(
                        width: screenWidth * 0.2,
                        height: screenHeight * 1,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(7),
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: Image.network(
                          '${item.productImage}',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return _buildNoImagePlaceholder();
                          },
                        ),
                      )
                          : _buildNoImagePlaceholder(),
                      title: Text(item.productName),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                         // Text('₹${item.price} x ${item.quantity}'),
                          Text(
                            'Q: ${item.quantity}',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'Total: ₹${(double.parse(item.price) * item.quantity).toStringAsFixed(2)}',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _confirmDelete(context, item.id),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          _buildFooter(cartProvider),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Remove Item"),
        content: Text("Are you sure you want to remove this item from the cart?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Provider.of<CartProviderGet>(context, listen: false).removeCartItem(id);
              Navigator.of(ctx).pop();
            },
            child: Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(CartProviderGet cartProvider) {
    double totalAmount = 0;
    List<G_ProductModel> productList = [];

    for (var item in cartProvider.cartItems) {
      double price = double.tryParse(item.price) ?? 0;
      totalAmount += price * item.quantity;

      productList.add(G_ProductModel(
        id: item.productId,
        title: item.productName,
        amount: item.price,
        mrp: item.mrp,
        selectedQuantity: item.quantity,
        featureImage: item.productImage,
        description: "", // add if needed
      ));
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      color: Colors.grey[100],
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Total: ₹${totalAmount.toStringAsFixed(2)}',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 4),
                Text('Items: ${cartProvider.cartItems.length}'),
              ],
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: DefaultColor.mainColor,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            onPressed: () async {
              SharedPreferences prefs = await SharedPreferences.getInstance();
              String? customerId = prefs.getString('access_token');

              if (customerId == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Customer ID not found! Please login again.")),
                );
                return;
              }

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PaymentPleaceOrder_Screen2(
                    selectedProductList: productList,
                    customerId: customerId,
                    totalAmount: totalAmount,
                  ),
                ),
              );
            },
            child: Text("Continue", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
