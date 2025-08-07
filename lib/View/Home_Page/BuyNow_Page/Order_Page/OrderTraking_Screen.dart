// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//  import '../../../../Controller/ProductsProvider/BuyNowProvider/OrderTrakingProvider.dart';
//
// class OrderTraking_Screen extends StatefulWidget {
//   final String purchaseId; // Pass orderId to track the order
//
//   const OrderTraking_Screen({Key? key, required this.purchaseId}) : super(key: key);
//
//   @override
//   State<OrderTraking_Screen> createState() => _OrderTraking_ScreenState();
// }
//
// class _OrderTraking_ScreenState extends State<OrderTraking_Screen> {
//
//   bool isLoading = false; // Flag to prevent multiple calls
//   //
//   @override
//   void initState() {
//     super.initState();
//    // fetchPurchaseDetails(); // Initial API call
//    //  WidgetsBinding.instance.addPostFrameCallback((_) {
//    //    Provider.of<tr>(context, listen: false)
//    //        .fetchOrderTrackingData(widget.purchaseId);
//    //  });
//
//     // Fetch purchase details when the widget is initialized
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<Purchase00Provider>(context, listen: false)
//           .fetchPurchaseDetails(widget.purchaseId);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double screenHeight = MediaQuery.of(context).size.height;
//       final purchaseProvider = Provider.of<Purchase00Provider>(context);
//     // Fetch the tracking details when the widget is built
//     Provider.of<TrackingProvider>(context, listen: false).fetchTrackingDetails(widget.purchaseId);
//
//
//
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         title: Text(
//           "ORDER DETAILS",
//           style: TextStyle(color: Colors.black, fontSize: screenWidth * 0.05),
//         ),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.help_outline, color: Colors.purple),
//             onPressed: () {
//               // Handle help action
//             },
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(height: screenHeight * 0.02),
//               // Product Information
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Image.asset(
//                     'assets/Images/6jojl_1200.jpg',
//                     width: screenWidth * 0.2,
//                     height: screenHeight * 0.1,
//                     fit: BoxFit.cover,
//                   ),
//                   SizedBox(width: screenWidth * 0.03),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Order #${widget.purchaseId}',
//                           style: TextStyle(
//                             fontSize: screenWidth * 0.045,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         SizedBox(height: screenHeight * 0.01),
//                         // Ensure this Column is not inside another Column unnecessarily
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Show loading indicator while data is being fetched
//                             if (purchaseProvider.isLoading)
//                               Center(
//                                 child: CircularProgressIndicator(),
//                               )
//                             else if (purchaseProvider.purchaseItems.isEmpty)
//                             // Show message if no items found
//                               Center(
//                                 child: Text('No purchase items found.'),
//                               )
//                             else
//                             // Display purchase items
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                  // SizedBox(height: MediaQuery.of(context).size.height * 0.01),
//                                   ...purchaseProvider.purchaseItems.map((item) {
//                                     final product = item['product'];
//                                     return Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           '${product['title']}', // Product title
//                                           style: TextStyle(
//                                             fontSize: MediaQuery.of(context).size.width * 0.04,
//                                             color: Colors.grey,
//                                           ),
//                                         ),
//                                         //SizedBox(height: MediaQuery.of(context).size.height * 0.01),
//                                         Text(
//                                           'Q: ${item['quantity']} * Price: ₹${item['price']}', // Quantity and price
//                                           style: TextStyle(
//                                             fontSize: MediaQuery.of(context).size.width * 0.04,
//                                           ),
//                                         ),
//                                         SizedBox(height: MediaQuery.of(context).size.height * 0.01),
//                                       ],
//                                     );
//                                   }).toList(),
//                                 ],
//                               ),
//                           ],
//                         )
//
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: screenHeight * 0.03),
//
//
//               Consumer<TrackingProvider>(
//                 builder: (context, trackingProvider, child) {
//                   if (trackingProvider.isLoading) {
//                     return Center(child: CircularProgressIndicator());
//                   } else if (trackingProvider.errorMessage != null) {
//                     return Center(child: Text(trackingProvider.errorMessage!));
//                   } else {
//                     final currentStatus = trackingProvider.status;
//
//                     // Checking active state based on the status from API, including 'pending'
//                     bool isOrderedActive = currentStatus == 'ordered' ||
//                         currentStatus == 'pending' || // Handling 'pending' as Ordered
//                         currentStatus == 'in transit' ||
//                         currentStatus == 'out for delivery' ||
//                         currentStatus == 'delivered';
//
//                     bool isShippedActive = currentStatus == 'in transit' ||
//                         currentStatus == 'out for delivery' ||
//                         currentStatus == 'delivered';
//
//                     bool isOutForDeliveryActive = currentStatus == 'out for delivery' ||
//                         currentStatus == 'delivered';
//
//                     bool isDeliveredActive = currentStatus == 'delivered';
//
//                     // Calculate the percentage of progress based on the status
//                     double progressValue = 0.0;
//                     if (isDeliveredActive) {
//                       progressValue = 1.0; // 100% progress for Delivered
//                     } else if (isOutForDeliveryActive) {
//                       progressValue = 0.75; // 75% progress for Out for Delivery
//                     } else if (isShippedActive) {
//                       progressValue = 0.5; // 50% progress for Shipped
//                     } else if (isOrderedActive) {
//                       progressValue = 0.25; // 25% progress for Ordered or Pending
//                     }
//
//                     return Stack(
//                       alignment: Alignment.center,
//                       children: [
//                         // Grey background line (full length)
//                         Positioned(
//                           top: 7,
//                           left: 30,
//                           right: 30,
//                           child: Container(
//                             height: 4,
//                             color: Colors.grey.shade400,
//                           ),
//                         ),
//
//                         // Green progress line (dynamically changing based on status)
//                         Positioned(
//                           top: 7,
//                           left: 30,
//                           right: MediaQuery.of(context).size.width * (1 - progressValue), // adjust width according to progress
//                           child: Container(
//                             height: 4,
//                             color: Colors.green,
//                           ),
//                         ),
//
//                         // Status icons and labels
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             OrderStatusItem(
//                               title: 'Ordered',
//                               isActive: isOrderedActive,
//                               date: trackingProvider.getOrderedDate(), // API se jo date mila hai uska use
//                             ),
//                             OrderStatusItem(
//                               title: 'Shipped',
//                               isActive: isShippedActive,
//                               date: trackingProvider.getShippedDate(),
//                             ),
//                             OrderStatusItem(
//                               title: 'Out for Delivery',
//                               isActive: isOutForDeliveryActive,
//                               date: trackingProvider.getOutForDeliveryDate(),
//                             ),
//                             OrderStatusItem(
//                               title: 'Delivered',
//                               isActive: isDeliveredActive,
//                               date: trackingProvider.getDeliveredDate(),
//                             ),
//                           ],
//                         ),
//                       ],
//                     );
//                   }
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class OrderStatusItem extends StatelessWidget {
//   final String title;
//   final String date;
//   final bool isActive;
//
//   OrderStatusItem({
//     required this.title,
//     required this.date,
//     required this.isActive,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         CircleAvatar(
//           backgroundColor: isActive ? Colors.green : Colors.grey,
//           radius: 10,
//           child: isActive
//               ? Icon(Icons.check, color: Colors.white, size: 15)
//               : null,
//         ),
//         SizedBox(height: 7),
//         Text(
//           title,
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 14,
//             color: isActive ? Colors.black : Colors.grey,
//           ),
//         ),
//         SizedBox(height: 4),
//         Text(
//           date,
//           style: TextStyle(
//             color: isActive ? Colors.black : Colors.grey,
//             fontSize: 12,
//           ),
//         ),
//       ],
//     );
//   }
// }
//
//
// class RecentlyViewedItem extends StatelessWidget {
//   final String imageUrl;
//   final String title;
//   final String date;
//   final bool isActive;
//
//   RecentlyViewedItem({
//     required this.imageUrl,
//     required this.title,
//     required this.date,
//     required this.isActive,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//
//     return Padding(
//       padding: EdgeInsets.only(right: screenWidth * 0.03),
//       child: Column(
//         children: [
//           Image.asset(
//             imageUrl,
//             width: screenWidth * 0.2,
//             height: screenWidth * 0.2,
//           ),
//           SizedBox(height: 8),
//           CircleAvatar(
//             backgroundColor: isActive ? Colors.green : Colors.grey,
//             radius: 10,
//             child: isActive
//                 ? Icon(Icons.check, color: Colors.white, size: 15)
//                 : null,
//           ),
//           SizedBox(height: 7),
//           Text(
//             title,
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 14,
//               color: isActive ? Colors.black : Colors.grey,
//             ),
//           ),
//           SizedBox(height: 4),
//           Text(
//             date,
//             style: TextStyle(
//               color: isActive ? Colors.black : Colors.grey,
//               fontSize: 12,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:com.apnaecom/View/Apps_Logo/ImageUrl.dart';
import 'package:com.apnaecom/View/Home_Page/BuyNow_Page/Order_Page/CustomerOrderReview_Screen.dart';
import 'package:com.apnaecom/View/Home_Page/Return_Page/Return&Exchange_Screen.dart';
import '../../../../Controller/ProductsProvider/BuyNowProvider/OrderTrakingProvider.dart';

class OrderTraking_Screen extends StatefulWidget {
  final  id;
  final String purchaseId; // Pass orderId to track the order
  final  title; // Pass orderId to track the order
  final  price; // Pass orderId to track the order
  final  imagerUrl; // Pass orderId to track the order

  const OrderTraking_Screen({required this.purchaseId, required this.title,required this.price, required this.imagerUrl, required this.id});

  @override
  State<OrderTraking_Screen> createState() => _OrderTraking_ScreenState();
}

class _OrderTraking_ScreenState extends State<OrderTraking_Screen> {
  @override
  int _selectedRating = 0; // Variable to store the selected rating
  TextEditingController _reviewController = TextEditingController();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchTrackingData();
    });
  }


  Future<void> _fetchTrackingData() async {
    await Provider.of<TrackingProvider>(context, listen: false)
        .fetchTrackingDetails(widget.purchaseId);
  }
  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final purchaseProvider = Provider.of<Purchase00Provider>(context);

    // Fetch the tracking details when the widget is built
    Provider.of<TrackingProvider>(context, listen: false).fetchTrackingDetails(widget.purchaseId);
    // Fetch the addressProvider instance using Provider.of
    var addressProvider = Provider.of<OrderTrackingAddressProvider>(context);
    var address = OrderTrackingAddressProvider().address;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "ORDER DETAILS",
          style: TextStyle(color: Colors.black, fontSize: screenWidth * 0.05),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.help_outline, color: Colors.purple),
            onPressed: () {
              // Handle help action
            },
          ),
        ],
      ),
      body:SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: screenHeight * 0.02),
                // Product Information
                // Row(
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   children: [
                //     Image.asset(
                //       'assets/Images/6jojl_1200.jpg',
                //       width: screenWidth * 0.2,
                //       height: screenHeight * 0.1,
                //       fit: BoxFit.cover,
                //     ),
                //     SizedBox(width: screenWidth * 0.03),
                //     Expanded(
                //       child: Column(
                //         crossAxisAlignment: CrossAxisAlignment.start,
                //         children: [
                //           Text(
                //             'Order #1273518577029367...',
                //             style: TextStyle(
                //               fontSize: screenWidth * 0.045,
                //               fontWeight: FontWeight.bold,
                //             ),
                //           ),
                //           SizedBox(height: screenHeight * 0.01),
                //           Text(
                //             'MENS SHIRT , MENS STRIP SHIR...',
                //             style: TextStyle(
                //               fontSize: screenWidth * 0.04,
                //               color: Colors.grey,
                //             ),
                //           ),
                //           SizedBox(height: screenHeight * 0.01),
                //           Text(
                //             'M • Cash ₹265',
                //             style: TextStyle(
                //               fontSize: screenWidth * 0.04,
                //             ),
                //           ),
                //           SizedBox(height: screenHeight * 0.01),
                //           Text(
                //             'All issue easy returns',
                //             style: TextStyle(
                //               fontSize: screenWidth * 0.04,
                //               color: Colors.grey,
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //   ],
                // ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.all(
                          Radius.circular(7)
                      ),
                      child: widget.imagerUrl?.productImage != null &&
                          widget.imagerUrl!.productImage.isNotEmpty
                          ? Image.network(
                        '$ImageBaseUrl${widget.imagerUrl.productImage}',
                        height: 100,
                        width: 80,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 100,
                            width: 180,
                            decoration: BoxDecoration(
                              color: Colors.grey[400],
                              borderRadius: BorderRadius.all(
                                  Radius.circular(12)
                                // topRight: Radius.circular(12),
                                // topLeft: Radius.circular(12),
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
                        height: 100,
                        width: 80,
                        decoration: BoxDecoration(
                          color: Colors.grey[400],
                          borderRadius: BorderRadius.all(
                              Radius.circular(12)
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
                    SizedBox(width: screenWidth * 0.03),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'OrderId #${widget.purchaseId}',
                            style: TextStyle(
                              fontSize: screenWidth * 0.045,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Name : ${widget.title}',
                            style: TextStyle(
                              fontSize: screenWidth * 0.045,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.01),
                          Text(
                            'Price : ${widget.price}',
                            style: TextStyle(
                              fontSize: screenWidth * 0.045,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.01),
                          // Ensure this Column is not inside another Column unnecessarily
                          // Column(
                          //   crossAxisAlignment: CrossAxisAlignment.start,
                          //   children: [
                          //     // Show loading indicator while data is being fetched
                          //     if (purchaseProvider.isLoading)
                          //       Center(
                          //         child: CircularProgressIndicator(),
                          //       )
                          //     else if (purchaseProvider.purchaseItems.isEmpty)
                          //       // Show message if no items found
                          //       Center(
                          //         child: Text('No purchase items found.'),
                          //       )
                          //     else
                          //       // Display purchase items
                          //       Column(
                          //         crossAxisAlignment: CrossAxisAlignment.start,
                          //         children: [
                          //           // SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                          //           ...purchaseProvider.purchaseItems.map((item) {
                          //             final product = item['product'];
                          //             return Column(
                          //               crossAxisAlignment:
                          //                   CrossAxisAlignment.start,
                          //               children: [
                          //                 Text(
                          //                   '${product['title']}',
                          //                   // Product title
                          //                   style: TextStyle(
                          //                     fontSize: MediaQuery.of(context).size.width * 0.04,
                          //                     color: Colors.grey,
                          //                   ),
                          //                 ),
                          //                 //SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                          //                 Text(
                          //                   'Q: ${item['quantity']} * Price: ₹${item['price']}',
                          //                   // Quantity and price
                          //                   style: TextStyle(
                          //                     fontSize: MediaQuery.of(context)
                          //                             .size
                          //                             .width *
                          //                         0.04,
                          //                   ),
                          //                 ),
                          //                 SizedBox(
                          //                     height: MediaQuery.of(context)
                          //                             .size
                          //                             .height *
                          //                         0.01),
                          //               ],
                          //             );
                          //           }).toList(),
                          //         ],
                          //       ),
                          //   ],
                          // )
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.03),
                // Order Status
                RefreshIndicator(
                  onRefresh: _fetchTrackingData,
                  child: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Consumer<TrackingProvider>(
                      builder: (context, trackingProvider, child) {
                        if (trackingProvider.isLoading) {
                          return SizedBox(
                            height: MediaQuery.of(context).size.height * 0.8,
                            child: Center(child: CircularProgressIndicator()),
                          );
                        } else if (trackingProvider.errorMessage != null) {
                          return SizedBox(
                            height: MediaQuery.of(context).size.height * 0.8,
                            child: Center(child: Text(trackingProvider.errorMessage!)),
                          );
                        } else {
                          final currentStatus = trackingProvider.status;

                          bool isOrderedActive = currentStatus == 'pending' || currentStatus == 'processing' || currentStatus == 'shipped' || currentStatus == 'out_for_delivery' || currentStatus == 'delivered';
                          bool isProcessingActive = currentStatus == 'processing' || currentStatus == 'shipped' || currentStatus == 'out_for_delivery' || currentStatus == 'delivered';
                          bool isShippedActive = currentStatus == 'shipped' || currentStatus == 'out_for_delivery' || currentStatus == 'delivered';
                          bool isOutForDeliveryActive = currentStatus == 'out_for_delivery' || currentStatus == 'delivered';
                          bool isDeliveredActive = currentStatus == 'delivered';

                          double progressValue = 0.0;
                          if (isDeliveredActive) {
                            progressValue = 0.9;
                          } else if (isOutForDeliveryActive) {
                            progressValue = 0.8;
                          } else if (isShippedActive) {
                            progressValue = 0.6;
                          } else if (isProcessingActive) {
                            progressValue = 0.4;
                          } else if (isOrderedActive) {
                            progressValue = 0.2;
                          }

                          return Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Positioned(
                                  top: 10,
                                  left: 20,
                                  right: 20,
                                  child: Container(
                                    height: 4,
                                    color: Colors.grey.shade400,
                                  ),
                                ),
                                Positioned(
                                  top: 10,
                                  left: 20,
                                  right: MediaQuery.of(context).size.width * (1 - progressValue) - 20,
                                  child: Container(
                                    height: 4,
                                    color: Colors.green,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    OrderStatusItem(title: 'Ordered', isActive: isOrderedActive),
                                    OrderStatusItem(title: 'Processing', isActive: isProcessingActive),
                                    OrderStatusItem(title: 'Shipped', isActive: isShippedActive),
                                    OrderStatusItem(title: 'Out for Delivery', isActive: isOutForDeliveryActive),
                                    OrderStatusItem(title: 'Delivered', isActive: isDeliveredActive),
                                  ],
                                ),
                              ],
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ),
                // RefreshIndicator(
                //   onRefresh: _fetchTrackingData,
                //   child: Consumer<TrackingProvider>(
                //     builder: (context, trackingProvider, child) {
                //       if (trackingProvider.isLoading) {
                //         return Center(child: CircularProgressIndicator());
                //       } else if (trackingProvider.errorMessage != null) {
                //         return Center(child: Text(trackingProvider.errorMessage!));
                //       } else {
                //         final currentStatus = trackingProvider.status;
                //
                //         // Status conditions based on delivery_status
                //         bool isOrderedActive = currentStatus == 'pending' ||
                //             currentStatus == 'processing' ||
                //             currentStatus == 'shipped' ||
                //             currentStatus == 'out_for_delivery' ||
                //             currentStatus == 'delivered';
                //
                //         bool isProcessingActive = currentStatus == 'processing' ||
                //             currentStatus == 'shipped' ||
                //             currentStatus == 'out_for_delivery' ||
                //             currentStatus == 'delivered';
                //
                //         bool isShippedActive = currentStatus == 'shipped' ||
                //             currentStatus == 'out_for_delivery' ||
                //             currentStatus == 'delivered';
                //
                //         bool isOutForDeliveryActive = currentStatus == 'out_for_delivery' ||
                //             currentStatus == 'delivered';
                //
                //         bool isDeliveredActive = currentStatus == 'delivered';
                //
                //         // Progress calculation
                //         double progressValue = 0.0;
                //         if (isDeliveredActive) {
                //           progressValue = 0.9;
                //         } else if (isOutForDeliveryActive) {
                //           progressValue = 0.8;
                //         } else if (isShippedActive) {
                //           progressValue = 0.6;
                //         } else if (isProcessingActive) {
                //           progressValue = 0.4;
                //         } else if (isOrderedActive) {
                //           progressValue = 0.2;
                //         }
                //
                //         return Stack(
                //           alignment: Alignment.center,
                //           children: [
                //             // Grey base line
                //             Positioned(
                //               top: 10,
                //               left: 20,
                //               right: 20,
                //               child: Container(
                //                 height: 4,
                //                 color: Colors.grey.shade400,
                //               ),
                //             ),
                //
                //             // Green progress line
                //             Positioned(
                //               top: 10,
                //               left: 20,
                //               right: MediaQuery.of(context).size.width * (1 - progressValue) - 20,
                //               child: Container(
                //                 height: 4,
                //                 color: Colors.green,
                //               ),
                //             ),
                //
                //             // Status Row
                //             Row(
                //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //               children: [
                //                 OrderStatusItem(
                //                   title: 'Ordered',
                //                   isActive: isOrderedActive,
                //                   //date: trackingProvider.getOrderedDate(),
                //                 ),
                //                 OrderStatusItem(
                //                   title: 'Processing',
                //                   isActive: isProcessingActive,
                //                   //date: trackingProvider.getProcessingDate(),
                //                 ),
                //                 OrderStatusItem(
                //                   title: 'Shipped',
                //                   isActive: isShippedActive,
                //                  // date: trackingProvider.getShippedDate(),
                //                 ),
                //                 OrderStatusItem(
                //                   title: 'Out for Delivery',
                //                   isActive: isOutForDeliveryActive,
                //                  // date: trackingProvider.getOutForDeliveryDate(),
                //                 ),
                //                 OrderStatusItem(
                //                   title: 'Delivered',
                //                   isActive: isDeliveredActive,
                //                  // date: trackingProvider.getDeliveredDate(),
                //                 ),
                //               ],
                //             ),
                //           ],
                //         );
                //       }
                //     },
                //   ),
                // ),

                SizedBox(height: screenHeight * 0.02),
                Center(
                  child: Text(
                    'Shipping Soon!',
                    style: TextStyle(
                      fontSize: screenWidth * 0.045,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.03),
                Divider(),
                Consumer<TrackingProvider>(
                  builder: (context, trackingProvider, child) {
                    final status = trackingProvider.status;

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          status == 'delivered'
                              ? "Product delivered!"
                              : "Cancellation available till shipping!",
                          style: TextStyle(
                            fontSize: screenWidth * 0.037,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            if (status == 'delivered') {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ReturnExchange_Screen(
                                    purchaseId: widget.purchaseId, title: widget.title, price: widget.price, imagerUrl: widget.imagerUrl,
                                  ),
                                ),
                              );
                            } else {

                              // Cancellation logic here (you can implement real API call)
                              // ScaffoldMessenger.of(context).showSnackBar(
                              //   SnackBar(content: Text("Order cancellation requested.")),
                              // );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            status == 'delivered' ? Colors.orange : Colors.white,
                            padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.02,
                              vertical: screenHeight * 0.01,
                            ),
                          ),
                          child: Text(
                            status == 'delivered' ? 'Return' : '',
                            style: TextStyle(
                              fontSize: screenWidth * 0.03,
                              color: Colors.white,
                            ),
                          ),
                          // child: Text(
                          //   status == 'delivered' ? 'Return' : 'Cancel Order',
                          //   style: TextStyle(
                          //     fontSize: screenWidth * 0.03,
                          //     color: Colors.white,
                          //   ),
                          // ),
                        ),
                      ],
                    );
                  },
                ),
                Divider(),
                // SizedBox(height: screenHeight * 0.01),
                // Container(
                //   child: Consumer<OrderTrackingAddressProvider>(
                //     builder: (context, addressProvider, child) {
                //       var address = addressProvider.address; // Properly accessing the address
                //
                //       if (address.isEmpty) {
                //         // If the address list is empty, show "No Address Found"
                //         return Center(
                //           child: Text(
                //             'No Address Found',
                //             style: TextStyle(
                //               fontSize: screenWidth * 0.05,
                //               fontWeight: FontWeight.bold,
                //             ),
                //           ),
                //         );
                //       }
                //       // If address is not empty, show the address details
                //       return Padding(
                //         padding: const EdgeInsets.all(16.0),
                //         child: Container(
                //           child: Column(
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Text(
                //                 'Delivery Address',
                //                 style: TextStyle(
                //                   fontSize: screenWidth * 0.05,
                //                   fontWeight: FontWeight.bold,
                //                 ),
                //               ),
                //               SizedBox(height: screenHeight * 0.01),
                //               Text(
                //                 '${address['name']}\n'
                //                 '${address['street']},\n'
                //                 '${address['city']}, ${address['state']},\n'
                //                 '${address['country']}, ${address['zip']}\n'
                //                 '${address['phone']}',
                //                 style: TextStyle(
                //                   fontSize: screenWidth * 0.037,
                //                   height: 1.4,
                //                 ),
                //               ),
                //             ],
                //           ),
                //         ),
                //       );
                //     },
                //   ),
                //
                //   ///ye bhi address ka hio code hai donoi chake kar sakte hai ok
                //   // child:  if (address.isEmpty) {
                //   //                       // If the address list is empty, show "No Address Found"
                //   //                       return Center(
                //   //                         child: Text(
                //   //                           'No Address Found',
                //   //                           style: TextStyle(
                //   //                             fontSize: screenWidth * 0.05,
                //   //                             fontWeight: FontWeight.bold,
                //   //                           ),
                //   //                         ),
                //   //                       );
                //   //                     }
                //   //                     address.isNotEmpty
                //   //     ? Padding(
                //   //         padding: const EdgeInsets.all(16.0),
                //   //         child: Container(
                //   //           child: Column(
                //   //             crossAxisAlignment: CrossAxisAlignment.start,
                //   //             children: [
                //   //               Text(
                //   //                 'Delivery Address',
                //   //                 style: TextStyle(
                //   //                   fontSize: screenWidth * 0.05,
                //   //                   fontWeight: FontWeight.bold,
                //   //                 ),
                //   //               ),
                //   //               SizedBox(height: screenHeight * 0.01),
                //   //               Text(
                //   //                 '${address['name']}\n'
                //   //                 '${address['street']},\n'
                //   //                 '${address['city']}, ${address['state']},\n'
                //   //                 '${address['country']}, ${address['zip']}\n'
                //   //                 '${address['phone']}',
                //   //                 style: TextStyle(
                //   //                   fontSize: screenWidth * 0.037,
                //   //                   height: 1.4,
                //   //                 ),
                //   //               ),
                //   //             ],
                //   //           ),
                //   //         ),
                //   //       )
                //   //     : Center(child: CircularProgressIndicator()),
                // ),
                // SizedBox(height: screenHeight * 0.02),
                // Center(
                //   child: TextButton(
                //     onPressed: () {
                //       // Handle address change
                //     },
                //     child: Text(
                //       'CHANGE',
                //       style: TextStyle(
                //         fontSize: screenWidth * 0.045,
                //         color: Colors.purple,
                //       ),
                //     ),
                //   ),
                // ),
                // Divider(),
                //SizedBox(height: screenHeight * 0.02),
                // Recently Viewed Section (can be replaced with a ListView)
                // Text(
                //   'Recently Viewed',
                //   style: TextStyle(
                //     fontSize: screenWidth * 0.05,
                //     fontWeight: FontWeight.bold,
                //   ),
                // ),
                // SizedBox(height: screenHeight * 0.02),
                // Container(
                //   height: screenHeight * 0.15,
                //   child: ListView(
                //     scrollDirection: Axis.horizontal,
                //     children: [
                //       RecentlyViewedItem(
                //         imageUrl: 'assets/Images/6jojl_1200.jpg',
                //         title: 'Parel Heavy Flow...',
                //       ),
                //       RecentlyViewedItem(
                //         imageUrl: 'assets/Images/6jojl_1200.jpg',
                //         title: 'Combo Offer...',
                //       ),
                //       RecentlyViewedItem(
                //         imageUrl: 'assets/Images/6jojl_1200.jpg',
                //         title: 'Exciting Collection...',
                //       ),
                //     ],
                //   ),
                // ),
                //Divider(),
                Container(
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Your Delivery Feedback Section
                        _buildFeedbackSection(screenWidth, screenHeight),
                        SizedBox(height: 12),
                        // How's Your Item Section
                       // _buildReviewSection(screenWidth),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 7,
                ),
              ],
            ),
          ),
        ),
    );
  }

  Widget _buildFeedbackSection(double screenWidth, double screenHeight) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.only(left: 12, right: 4, top: 7, bottom: 7),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your delivery feedback',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Divider(),
            SizedBox(height: 7),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: List.generate(5, (index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedRating =
                              index + 1; // Set rating when star is clicked
                        });
                      },
                      child: Icon(
                        index < _selectedRating
                            ? Icons.star
                            : Icons.star_border,
                        color: Colors.orange,
                        size: 27,
                      ),
                    );
                  }),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _selectedRating=0;
                      _reviewController.clear();
                    });
                  // _selectedRating.remove();
                  },
                  child: Text(
                    'Clear',
                    style: TextStyle(color: Colors.blue),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 7,
            ),
          ],
        ),
      ),
    );
  }

  // Widget _buildReviewSection(double screenWidth) {
  //   return Card(
  //     child: Padding(
  //       padding: const EdgeInsets.only(left: 12, right: 12, top: 7, bottom: 12),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Text(
  //             "How's your item?",
  //             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
  //           ),
  //           Divider(),
  //           SizedBox(height: 7),
  //           _buildReviewOption('Write a product review'),
  //         ],
  //       ),
  //     ),
  //   );
  // }
  //
  // Widget _buildReviewOption(String text) {
  //   return InkWell(
  //     onTap: () {
  //       // Navigate to the next screen when tapped
  //       Navigator.push(context, MaterialPageRoute(builder: (context) => CustomerReview_Screen(productId: 10, imageUrl: widget.imagerUrl,)));
  //     },
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         Text(text),
  //         Icon(Icons.arrow_forward_ios, size: 16),
  //       ],
  //     ),
  //   );
  // }
}

class OrderStatusItem extends StatelessWidget {
  final String title;
  final bool isActive;

  const OrderStatusItem({
    required this.title,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.grey.shade300,
            shape: BoxShape.circle,
            border: Border.all(
              color: isActive ? Colors.green : Colors.grey,
              width: 2,
            ),
            boxShadow: [
              if (isActive)
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
            ],
          ),
          child: Text(
            isActive ? '✔️' : '○', // ✔️ for active, ○ for inactive
            style: TextStyle(
              fontSize: 7,
              fontWeight: FontWeight.bold, // This makes ✔️ look bold
              color: isActive ? Colors.green : Colors.grey,
            ),
          ),


        ),
        SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            color: isActive ? Colors.green : Colors.grey,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

///RecentlyViewedItem hai ok recently viewed ka code hai
class RecentlyViewedItem extends StatelessWidget {
  final String imageUrl;
  final String title;

  RecentlyViewedItem({
    required this.imageUrl,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.only(right: screenWidth * 0.03),
      child: Column(
        children: [
          Image.asset(
            imageUrl,
            width: screenWidth * 0.2,
            height: screenWidth * 0.2,
          ),
          SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: screenWidth * 0.035,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ye kuval traking graf ka hai ok
// class OrderTraking_Screen extends StatelessWidget {
//   final String purchaseId;
//
//   OrderTraking_Screen({required this.purchaseId});
//
//   @override
//   Widget build(BuildContext context) {
//     // Fetch the tracking details when the widget is built
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<TrackingProvider>(context, listen: false).fetchTrackingDetails(purchaseId);
//     });
//
//     return Scaffold(
//       appBar: AppBar(title: Text('Order Tracking')),
//       body: Consumer<TrackingProvider>(
//         builder: (context, trackingProvider, child) {
//           if (trackingProvider.isLoading) {
//             return Center(child: CircularProgressIndicator());
//           } else if (trackingProvider.errorMessage != null) {
//             return Center(child: Text(trackingProvider.errorMessage!));
//           } else {
//             final currentStatus = trackingProvider.status;
//
//             bool isOrderedActive = currentStatus == 'ordered' ||
//                 currentStatus == 'pending' ||
//                 currentStatus == 'in transit' ||
//                 currentStatus == 'out for delivery' ||
//                 currentStatus == 'delivered';
//
//             bool isShippedActive = currentStatus == 'in transit' ||
//                 currentStatus == 'out for delivery' ||
//                 currentStatus == 'delivered';
//
//             bool isOutForDeliveryActive = currentStatus == 'out for delivery' ||
//                 currentStatus == 'delivered';
//
//             bool isDeliveredActive = currentStatus == 'delivered';
//
//             double progressValue = 0.0;
//             if (isDeliveredActive) {
//               progressValue = 1.0;
//             } else if (isOutForDeliveryActive) {
//               progressValue = 0.75;
//             } else if (isShippedActive) {
//               progressValue = 0.5;
//             } else if (isOrderedActive) {
//               progressValue = 0.25;
//             }
//
//             return Stack(
//               alignment: Alignment.center,
//               children: [
//                 Positioned(
//                   top: 7,
//                   left: 30,
//                   right: 30,
//                   child: Container(
//                     height: 4,
//                     color: Colors.grey.shade400,
//                   ),
//                 ),
//                 Positioned(
//                   top: 7,
//                   left: 30,
//                   right: MediaQuery.of(context).size.width * (1 - progressValue),
//                   child: Container(
//                     height: 4,
//                     color: Colors.green,
//                   ),
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     OrderStatusItem(
//                       title: 'Ordered',
//                       isActive: isOrderedActive,
//                       date: trackingProvider.getOrderedDate(),
//                     ),
//                     OrderStatusItem(
//                       title: 'Shipped',
//                       isActive: isShippedActive,
//                       date: trackingProvider.getShippedDate(),
//                     ),
//                     OrderStatusItem(
//                       title: 'Out for Delivery',
//                       isActive: isOutForDeliveryActive,
//                       date: trackingProvider.getOutForDeliveryDate(),
//                     ),
//                     OrderStatusItem(
//                       title: 'Delivered',
//                       isActive: isDeliveredActive,
//                       date: trackingProvider.getDeliveredDate(),
//                     ),
//                   ],
//                 ),
//               ],
//             );
//           }
//         },
//       ),
//     );
//   }
// }
