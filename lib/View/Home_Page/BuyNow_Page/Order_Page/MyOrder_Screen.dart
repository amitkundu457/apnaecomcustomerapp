// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:com.apnaecom/Controller/ProductsProvider/BuyNowProvider/OrderProvider.dart';
// import 'package:com.apnaecom/Model/ProductModel/OrderModel.dart';
// import 'package:com.apnaecom/View/Home_Page/Home_Page.dart';
//
// import '../../AddToCard/Cart_Screen.dart';
// import 'OrderTraking_Screen.dart';
//
// class MyOrders_Screen extends StatefulWidget {
//   @override
//   _MyOrders_ScreenState createState() => _MyOrders_ScreenState();
// }
//
// class _MyOrders_ScreenState extends State<MyOrders_Screen> {
//   late Future<List<Order>> futureOrders;
//
//   @override
//   void initState() {
//     super.initState();
//     futureOrders = Provider.of<OrderProvider>(context, listen: false).fetchOrders(); // Fetch orders when the screen loads
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       backgroundColor: Colors.grey,
//       appBar: AppBar(
//         title: Text(
//           "My Orders",
//           style: TextStyle(
//             fontSize: screenWidth * 0.05,
//             color: Colors.black,
//           ),
//         ),
//         backgroundColor: Colors.white,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () {
//             Navigator.pushReplacement(context, MaterialPageRoute(builder: (Create)=>Home_Screen()));
//           },
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.search, color: Colors.black),
//             onPressed: () {
//               // Handle search
//             },
//           ),
//           Stack(
//             children: [
//               IconButton(
//                 icon: Icon(Icons.shopping_cart, color: Colors.black),
//                 onPressed: () {
//                   // Handle cart
//                   Navigator.push(context, MaterialPageRoute(builder: (context) => Cart_Screen()));
//                 },
//               ),
//               Positioned(
//                 right: 8,
//                 top: 8,
//                 child: Container(
//                   padding: EdgeInsets.all(2),
//                   decoration: BoxDecoration(
//                     color: Colors.red,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   constraints: BoxConstraints(
//                     minWidth: 16,
//                     minHeight: 16,
//                   ),
//                   child: Text(
//                     '16',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: screenWidth * 0.03,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//               )
//             ],
//           ),
//         ],
//       ),
//       body: FutureBuilder<List<Order>>(
//         future: futureOrders,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator());
//           } else if (snapshot.hasError) {
//             return Center(child: Text('Error: ${snapshot.error}'));
//           } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return Center(child: Text('No Orders Found'));
//           } else {
//             final orders = snapshot.data!;
//              return ListView.builder(
//               itemCount: orders.length,
//               itemBuilder: (context, index) {
//                 return InkWell(
//                   onTap: () {
//                     // Pass the actual orderId (purchaseId) to the tracking screen
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => OrderTraking_Screen(purchaseId: orders[index].purchaseId),
//                       ),
//                     );
//                   },
//                   child: Padding(
//                     padding: EdgeInsets.only(bottom: screenHeight * 0.00,left: screenWidth * 0.01,right: screenWidth * 0.01),
//                     child: OrderItem(
//                       screenWidth: screenWidth,
//                       screenHeight: screenHeight,
//                       order: orders[index],
//                     ),
//                   ),
//                 );
//               },
//             );
//           }
//         },
//       ),
//     );
//   }
// }
//
// class OrderItem extends StatelessWidget {
//   final double screenWidth;
//   final double screenHeight;
//   final Order order;
//
//   const OrderItem({
//     required this.screenWidth,
//     required this.screenHeight,
//     required this.order,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Padding(
//         padding: EdgeInsets.all(screenWidth * 0.04),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Dummy Image
//             Container(
//               width: screenWidth * 0.2,
//               height: screenHeight * 0.1,
//               color: Colors.grey,
//             ),
//             SizedBox(width: screenWidth * 0.03),
//
//             // Order Details
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     order.purchaseId,
//                     style: TextStyle(
//                       fontSize: screenWidth * 0.04,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(height: screenHeight * 0.01),
//                   Text(
//                     order.customerName,
//                     style: TextStyle(
//                       fontSize: screenWidth * 0.04,
//                       color: Colors.grey,
//                     ),
//                   ),
//                   SizedBox(height: screenHeight * 0.01),
//                   Text(
//                     "Total: ${order.total}",
//                     style: TextStyle(
//                       fontSize: screenWidth * 0.04,
//                       color: Colors.black,
//                     ),
//                   ),
//                   SizedBox(height: screenHeight * 0.01),
//                   //status update ok
//                   Row(
//                     children: [
//                       Text(
//                         order.status,
//                         style: TextStyle(
//                           color: order.status == 'pending' ? Colors.orange : Colors.green,
//                           fontSize: screenWidth * 0.035,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(width: screenWidth * 0.03),
//
//             // Right Arrow Icon
//             Icon(Icons.arrow_forward_ios, size: screenWidth * 0.05),
//           ],
//         ),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:com.apnaecom/Controller/ProductsProvider/BuyNowProvider/OrderProvider.dart';
// import 'package:com.apnaecom/Model/ProductModel/OrderModel.dart';
// import 'OrderTraking_Screen.dart';
//
// class MyOrders_Screen extends StatefulWidget {
//   @override
//   _MyOrders_ScreenState createState() => _MyOrders_ScreenState();
// }
//
// class _MyOrders_ScreenState extends State<MyOrders_Screen> {
//   late Future<List<Order>> futureOrders;
//
//   @override
//   void initState() {
//     super.initState();
//     futureOrders = Provider.of<OrderProvider>(context, listen: false).fetchOrders();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var screenHeight = MediaQuery.of(context).size.height;
//     var screenWidth = MediaQuery.of(context).size.width;
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.greenAccent.shade100,
//         title: Text("My Orders"),
//       ),
//       body: FutureBuilder<List<Order>>(
//         future: futureOrders,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator());
//           } else if (snapshot.hasError) {
//             return Center(child: Text('Error: ${snapshot.error}'));
//           } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return Center(child: Text('No Orders Found'));
//           } else {
//             final orders = snapshot.data!;
//             return ListView.builder(
//               itemCount: orders.length,
//               itemBuilder: (context, index) {
//                 return InkWell(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) =>
//                             OrderTraking_Screen(purchaseId: orders[index].purchaseId),
//                       ),
//                     );
//                   },
//                   child: OrderItem(
//                     order: orders[index],
//                     screenWidth: screenWidth,
//                     screenHeight: screenHeight,
//                   ),
//                 );
//               },
//             );
//           }
//         },
//       ),
//     );
//   }
// }
//
// class OrderItem extends StatelessWidget {
//   final double screenWidth;
//   final double screenHeight;
//   final Order order;
//
//   const OrderItem({
//     required this.screenWidth,
//     required this.screenHeight,
//     required this.order,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//       child: Padding(
//         padding: EdgeInsets.all(screenWidth * 0.04),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Placeholder for image
//             Container(
//               width: screenWidth * 0.2,
//               height: screenHeight * 0.1,
//               color: Colors.grey.shade300,
//              // child: Icon(Icons.shopping_bag, size: screenWidth * 0.1),
//               child: Image.network(
//                 '${order.}'
//              ),
//             SizedBox(width: screenWidth * 0.03),
//
//             // Order Details
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Order ID: ${order.purchaseId}",
//                     style: TextStyle(
//                       fontSize: screenWidth * 0.04,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(height: screenHeight * 0.01),
//                   Text(
//                     order.customerName,
//                     style: TextStyle(
//                       fontSize: screenWidth * 0.035,
//                       color: Colors.grey,
//                     ),
//                   ),
//                   SizedBox(height: screenHeight * 0.01),
//                   Text(
//                     "Total: ₹10${order.total}",
//                     style: TextStyle(
//                       fontSize: screenWidth * 0.035,
//                     ),
//                   ),
//                   SizedBox(height: screenHeight * 0.01),
//                   // Text(
//                   //   "Status: ${order.status}",
//                   //   style: TextStyle(
//                   //     fontSize: screenWidth * 0.035,
//                   //     color: order.status.toLowerCase() == 'pending'
//                   //         ? Colors.orange
//                   //         : Colors.green,
//                   //   ),
//                   // ),
//                 ],
//               ),
//             ),
//             Icon(Icons.arrow_forward_ios, size: screenWidth * 0.05),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:com.apnaecom/View/Home_Page/AddToCard/Cart_Screen.dart';
import '../../../../Controller/ProductsProvider/BuyNowProvider/PlaceOrderProvider.dart';
import '../../../../Model/OrderModel/PurchaseModel.dart';
import '../../../Apps_Logo/ImageUrl.dart';
import '../../../Utils/DefaultColor.dart';
import 'OrderTraking_Screen.dart';

class MyOrders_Screen extends StatelessWidget {
  const MyOrders_Screen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final width = mediaQuery.size.width;
    final height = mediaQuery.size.height;

    return Scaffold(
      appBar: AppBar(
        backgroundColor:  DefaultColor.mainColor,
        title: const Text('My Orders', style: TextStyle(color: Colors.white)),
        leading: const BackButton(color: Colors.white),
        actions: [
          // IconButton(
          //   icon: const Icon(Icons.search, color: Colors.white),
          //   onPressed: () {},
          // ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Cart_Screen()));
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
              future: Provider.of<MyOrderProvider>(context, listen: false)
                  .fetchPurchases(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else {
                  return Consumer<MyOrderProvider>(
                    builder: (context, provider, _) {
                      if (provider.purchases.isEmpty) {
                        return const Center(child: Text("No orders found."));
                      }
                      return ListView.builder(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                        itemCount: provider.purchases.length,
                        itemBuilder: (context, index) {
                          final order = provider.purchases[index];
                          return orderItem(context, order, width, height);
                        },
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget orderItem(BuildContext context, Purchase order, double width, double height) {
    final firstItem = order.items.isNotEmpty ? order.items[0] : null;
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => OrderTraking_Screen(purchaseId: order.purchaseId, price: order.total, imagerUrl: order.items.first, title: firstItem?.productName, id: order.id,),
          ),
        );
      },
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(7),
                  child: firstItem?.productImage != null && firstItem!.productImage.isNotEmpty
                      ? Image.network(
                    '$ImageBaseUrl${firstItem.productImage}',
                    height: 100,
                    width: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 100,
                        width: 80,
                        color: Colors.grey[400],
                        child: const Center(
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
                    height: 100,
                    width: 80,
                    color: Colors.grey[400],
                    child: const Center(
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
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Order ID: ${order.purchaseId}", style: const TextStyle(fontWeight: FontWeight.w500)),
                      SizedBox(height: 2,),
                      Text("Name: ${firstItem?.productName ?? 'N/A'}"),
                      SizedBox(height: 2,),
                      Text("Total: ₹${order.total}"),
                      SizedBox(height: 2,),
                      Text("Date: ${order.date.substring(0, 10)}"),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 37.0),
                  child: const Icon(Icons.chevron_right),
                ),
              ],
            ),
          ),
          Divider(color: Colors.grey,height: 4,),
        ],
      ),
    );
  }
}
