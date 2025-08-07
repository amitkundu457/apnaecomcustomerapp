// // import 'package:flutter/material.dart';
// //
// // import '../CustomerAddress_Page/EditDeliveryAddress_Screen.dart';
// //
// // class ReviewOrder_Screen extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     final double screenWidth = MediaQuery.of(context).size.width;
// //     final double screenHeight = MediaQuery.of(context).size.height;
// //
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text(
// //           "REVIEW YOUR ORDER",
// //           style: TextStyle(
// //             fontSize: 17,
// //             color: Colors.black,
// //             fontWeight: FontWeight.bold,
// //           ),
// //         ),
// //         backgroundColor: Colors.white,
// //         foregroundColor: Colors.black,
// //       ),
// //       body: SingleChildScrollView(
// //         child: Padding(
// //           padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               SizedBox(height: 17),
// //               // Product Info
// //               Row(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Container(
// //                     width: screenWidth * 0.25,
// //                     height: screenWidth * 0.25,
// //                     decoration: BoxDecoration(
// //                       border: Border.all(color: Colors.grey.shade300),
// //                       borderRadius: BorderRadius.circular(8),
// //                       image: DecorationImage(
// //                         image: NetworkImage(
// //                           "https://via.placeholder.com/150",
// //                         ),
// //                         fit: BoxFit.cover,
// //                       ),
// //                     ),
// //                   ),
// //                   SizedBox(width: screenWidth * 0.04),
// //                   Expanded(
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Text(
// //                           "Ultrapods Trending True Wireless Bluetooth ...",
// //                           style: TextStyle(
// //                             fontSize: 16,
// //                             fontWeight: FontWeight.w600,
// //                           ),
// //                           maxLines: 2,
// //                           overflow: TextOverflow.ellipsis,
// //                         ),
// //                         SizedBox(height: 4),
// //                         Text(
// //                           "₹295",
// //                           style: TextStyle(
// //                             fontSize: 18,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                         SizedBox(height: 4),
// //                         Text(
// //                           "Size: Free Size • Qty: 1",
// //                           style: TextStyle(fontSize: 14),
// //                         ),
// //                         SizedBox(height: 4),
// //                         Text(
// //                           "Sold by: CARTBUX STORE",
// //                           style: TextStyle(fontSize: 14),
// //                         ),
// //                         Text(
// //                           "Free Delivery",
// //                           style: TextStyle(color: Colors.green, fontSize: 14),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //
// //               // Delivery Info
// //               SizedBox(height: 16),
// //               Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                 children: [
// //                   Text(
// //                     "Delivery by Sunday, 09 Mar",
// //                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
// //                   ),
// //                   TextButton(
// //                     onPressed: () {
// //                       // Show the bottom sheet
// //                       _showChangeAddressBottomSheet(context);
// //                     },
// //                     child: Text("Change"),
// //                   ),
// //                 ],
// //               ),
// //
// //               // Address
// //               Text(
// //                 "Sonu Kumar > 9576032923",
// //                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
// //               ),
// //               SizedBox(height: 4),
// //               Text(
// //                 "ramjan chowk se 500 kadam Purab ki or,\npakri dih road, ramjan chowk se 500 kad...",
// //                 style: TextStyle(fontSize: 14, color: Colors.grey),
// //               ),
// //
// //               // Price Details
// //               SizedBox(height: 20),
// //               Text(
// //                 "Price Details",
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //               ),
// //               SizedBox(height: 8),
// //               Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                 children: [
// //                   Text("Item Total"),
// //                   Text("₹295"),
// //                 ],
// //               ),
// //               Divider(),
// //               Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                 children: [
// //                   Text(
// //                     "Total Payable",
// //                     style: TextStyle(fontWeight: FontWeight.bold),
// //                   ),
// //                   Text(
// //                     "₹295",
// //                     style: TextStyle(fontWeight: FontWeight.bold),
// //                   ),
// //                 ],
// //               ),
// //               Align(
// //                 alignment: Alignment.centerLeft,
// //                 child: TextButton(
// //                   onPressed: () {
// //                     // Show expanded price details if needed
// //                   },
// //                   child: Text(
// //                     "VIEW PRICE DETAILS",
// //                     style: TextStyle(color: Colors.purple),
// //                   ),
// //                 ),
// //               ),
// //               SizedBox(height: 80),
// //             ],
// //           ),
// //         ),
// //       ),
// //
// //       // Bottom Button
// //       bottomNavigationBar: SafeArea(
// //         child: Container(
// //           color: Colors.white,
// //           padding: EdgeInsets.symmetric(
// //             horizontal: screenWidth * 0.04,
// //             vertical: 10,
// //           ),
// //           child: SizedBox(
// //             width: double.infinity,
// //             height: 50,
// //             child: ElevatedButton(
// //               style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
// //               onPressed: () {
// //                 // Handle Continue
// //               },
// //               child: Text("Continue",style: TextStyle(color: Colors.white),),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   /// This function shows the bottom sheet with "CHANGE DELIVERY ADDRESS" UI.
// //   void _showChangeAddressBottomSheet(BuildContext context) {
// //     showModalBottomSheet(
// //       context: context,
// //       // Allows the bottom sheet to be taller and scroll if needed
// //       isScrollControlled: true,
// //       backgroundColor: Colors.white,
// //       shape: RoundedRectangleBorder(
// //         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
// //       ),
// //       builder: (BuildContext context) {
// //         // Use MediaQuery again for responsive sizing inside the sheet
// //         final double sheetWidth = MediaQuery.of(context).size.width;
// //         final double sheetHeight = MediaQuery.of(context).size.height;
// //
// //         return DraggableScrollableSheet(
// //           // You can adjust these sizes as you like
// //           initialChildSize: 0.6, // 60% of screen height
// //           minChildSize: 0.4,
// //           maxChildSize: 0.9, // up to 90% of screen height
// //           expand: false,
// //           builder: (context, scrollController) {
// //             return SingleChildScrollView(
// //               controller: scrollController,
// //               child: Padding(
// //                 padding: EdgeInsets.symmetric(
// //                   horizontal: sheetWidth * 0.04,
// //                   vertical: 16,
// //                 ),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     // Top bar with Title and close icon
// //                     Row(
// //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                       children: [
// //                         Text(
// //                           "CHANGE DELIVERY ADDRESS",
// //                           style: TextStyle(
// //                             fontSize: 16,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                         InkWell(
// //                           onTap: () => Navigator.of(context).pop(),
// //                           child: Icon(Icons.close),
// //                         ),
// //                       ],
// //                     ),
// //                     SizedBox(height: 12),
// //                     Divider(),
// //
// //                     // + ADD NEW ADDRESS
// //                     InkWell(
// //                       onTap: () {
// //                         // Handle add new address
// //                       },
// //                       child: Padding(
// //                         padding: const EdgeInsets.symmetric(vertical: 8.0),
// //                         child: Text(
// //                           "+ ADD NEW ADDRESS",
// //                           style: TextStyle(
// //                             fontSize: 15,
// //                             color: Colors.purple,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //
// //                     SizedBox(height: 12),
// //
// //                     // Address Card
// //                     Container(
// //                       padding: EdgeInsets.all(12),
// //                       decoration: BoxDecoration(
// //                         border: Border.all(color: Colors.grey.shade300),
// //                         borderRadius: BorderRadius.circular(8),
// //                       ),
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           // Top Row: Name + Radio Button
// //                           Row(
// //                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                             children: [
// //                               Text(
// //                                 "Sonu Kumar",
// //                                 style: TextStyle(
// //                                   fontSize: 16,
// //                                   fontWeight: FontWeight.w600,
// //                                 ),
// //                               ),
// //                               // Radio button or circle
// //                               Icon(Icons.radio_button_checked,
// //                                   color: Colors.purple),
// //                             ],
// //                           ),
// //                           SizedBox(height: 8),
// //                           // Address details
// //                           Text(
// //                             "ramjann chowk se 500 kadam Purab ki or, pakri dih road, ramjann chowk se 500 kadam Purab ki or, saran, Bihar. 841218",
// //                             style: TextStyle(fontSize: 14, color: Colors.grey),
// //                           ),
// //                           SizedBox(height: 8),
// //                           // Phone
// //                           Text(
// //                             "+91 9576082429",
// //                             style: TextStyle(fontSize: 14),
// //                           ),
// //                           SizedBox(height: 8),
// //                           // Edit
// //                           Align(
// //                             alignment: Alignment.centerRight,
// //                             child: InkWell(
// //                               onTap: () {
// //                                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>EditDeliveryAddress_Screen()));
// //                               },
// //                               child: Text(
// //                                 "EDIT",
// //                                 style: TextStyle(
// //                                   fontSize: 14,
// //                                   color: Colors.purple,
// //                                   fontWeight: FontWeight.bold,
// //                                 ),
// //                               ),
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //
// //                     SizedBox(height: 16),
// //
// //                     // Deliver to this Address Button
// //                     SizedBox(
// //                       width: double.infinity,
// //                       height: 50,
// //                       child: ElevatedButton(
// //                         style: ElevatedButton.styleFrom(
// //                           backgroundColor: Colors.purple,
// //                         ),
// //                         onPressed: () {
// //                           // Handle "Deliver to this Address"
// //                           Navigator.pop(context);
// //                         },
// //                         child: Text("Deliver to this Address",style: TextStyle(color: Colors.white),),
// //                       ),
// //                     ),
// //
// //                     SizedBox(height: 20),
// //                     // If user has multiple addresses, repeat or map through a list
// //                   ],
// //                 ),
// //               ),
// //             );
// //           },
// //         );
// //       },
// //     );
// //   }
// // }
// //
// //
// //
// //
// //
//
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:html/parser.dart' show parse;
// import 'package:com.apnaecom/View/Apps_Logo/ImageUrl.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../../Controller/Customer_Provider/AddressProvider.dart';
// import '../BuyNow_Page/CustomerAddress_Page/AddDeleveryAddress_Screen.dart';
// import '../BuyNow_Page/CustomerAddress_Page/EditDeliveryAddress_Screen.dart';
// import '../BuyNow_Page/Order&Payment_Page/PlaceOrder_Screen.dart';
//
// class ReviewOrder_Screen extends StatelessWidget {
//   final List<dynamic> productsData;
//
//   ReviewOrder_Screen({required this.productsData});
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//
//     final addressProvider = Provider.of<AddressProvider>(context);
//     if (!addressProvider.isLoading && addressProvider.addressData.isEmpty) {
//       addressProvider.fetchAddressData();
//     }
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "REVIEW YOUR ORDER",
//           style: TextStyle(
//             fontSize: 17,
//             color: Colors.black,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(height: 17),
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     width: screenWidth * 0.25,
//                     height: screenWidth * 0.25,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Colors.grey.shade300),
//                       borderRadius: BorderRadius.circular(8),
//                       image: DecorationImage(
//                         image: NetworkImage(
//                           "$ImageBaseUrl${productsData[0]}",
//                         ),
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: screenWidth * 0.04),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           productsData[1], // Product title
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                           ),
//                           maxLines: 2,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                         SizedBox(height: 4),
//                         Text(
//                           "₹${productsData[2]}",
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         SizedBox(height: 4),
//                         Text(
//                           "${productsData[9]}",
//                           style: TextStyle(fontSize: 14),
//                         ),
//                         SizedBox(height: 4),
//                         // Text(
//                         //   parse(productsData[3]).body?.text ?? '',
//                         //   style: TextStyle(fontSize: 14),
//                         // ),
//                         Text(
//                           "Free Delivery",
//                           style: TextStyle(color: Colors.green, fontSize: 14),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 16),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     "Delivery by Sunday, 09 Mar",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//                   ),
//                   TextButton(
//                     onPressed: () {
//                       _showChangeAddressBottomSheet(context);
//                     },
//                     child: Text("Change"),
//                   ),
//                 ],
//               ),
//               Divider(),
//               SizedBox(height: 20),
//               Text(
//                 "Price Details",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 8),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text("Item Total"),
//                   Text("₹${productsData[2]}"),
//                 ],
//               ),
//               Divider(),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     "Total Payable",
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   Text(
//                     "₹${productsData[2]}",
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                 ],
//               ),
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: TextButton(
//                   onPressed: () {},
//                   child: Text(
//                     "VIEW PRICE DETAILS",
//                     style: TextStyle(color: Colors.purple),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 80),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: SafeArea(
//         child: Container(
//           color: Colors.white,
//           padding: EdgeInsets.symmetric(
//             horizontal: screenWidth * 0.04,
//             vertical: 10,
//           ),
//           child: SizedBox(
//             width: double.infinity,
//             height: 50,
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
//               onPressed: () async{
//                 final prefs = await SharedPreferences.getInstance();
//                 final customerId = prefs.getString('access_token');
//                 List<String> totalAmount = ["₹${productsData[2]}"];
//                 // Navigator.push(
//                 //   context,
//                 //   MaterialPageRoute(
//                 //     builder: (context) => OrderPaymentMethod_Screen(totalAmount: productsData,)
//                 //   ),
//                 // );
//               },
//               child: Text("Continue", style: TextStyle(color: Colors.white)),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   void _showChangeAddressBottomSheet(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.white,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       builder: (BuildContext context) {
//         final double sheetWidth = MediaQuery.of(context).size.width;
//
//         return DraggableScrollableSheet(
//           initialChildSize: 0.6,
//           minChildSize: 0.4,
//           maxChildSize: 0.9,
//           expand: false,
//           builder: (context, scrollController) {
//             return SingleChildScrollView(
//               controller: scrollController,
//               child: Padding(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: sheetWidth * 0.04,
//                   vertical: 16,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           "CHANGE DELIVERY ADDRESS",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         InkWell(
//                           onTap: () => Navigator.of(context).pop(),
//                           child: Icon(Icons.close),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 12),
//                     Divider(),
//                     InkWell(
//                       onTap: () {
//                         Navigator.pushReplacement(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) =>
//                                 AddDeliveryAddress_Screen(),
//                           ),
//                         );
//                       },
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(vertical: 8.0),
//                         child: Text(
//                           "+ ADD NEW ADDRESS",
//                           style: TextStyle(
//                             fontSize: 15,
//                             color: Colors.purple,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 12),
//                     Container(
//                       padding: EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.grey.shade300),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text(
//                                 "Sonu Kumar",
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                               Icon(Icons.radio_button_checked,
//                                   color: Colors.purple),
//                             ],
//                           ),
//                           SizedBox(height: 8),
//                           Text(
//                             "ramjann chowk se 500 kadam Purab ki or, pakri dih road, ramjann chowk se 500 kadam Purab ki or, saran, Bihar. 841218",
//                             style: TextStyle(
//                                 fontSize: 14, color: Colors.grey),
//                           ),
//                           SizedBox(height: 8),
//                           Text(
//                             "+91 9576082429",
//                             style: TextStyle(fontSize: 14),
//                           ),
//                           SizedBox(height: 8),
//                           Align(
//                             alignment: Alignment.centerRight,
//                             child: InkWell(
//                               onTap: () {
//                                 Navigator.pushReplacement(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (context) =>
//                                         EditDeliveryAddress_Screen(),
//                                   ),
//                                 );
//                               },
//                               child: Text(
//                                 "EDIT",
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   color: Colors.purple,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     SizedBox(height: 16),
//                     SizedBox(
//                       width: double.infinity,
//                       height: 50,
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.purple,
//                         ),
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                         child: Text(
//                           "Deliver to this Address",
//                           style: TextStyle(color: Colors.white),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 20),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }
//
