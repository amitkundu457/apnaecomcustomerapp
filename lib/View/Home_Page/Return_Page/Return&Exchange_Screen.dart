// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../../Controller/ProductsProvider/BuyNowProvider/OrderTrakingProvider.dart';
// import 'ReturnReview_Screen.dart';
//
// class ReturnExchange_Screen extends StatefulWidget {
//   final String purchaseId;
//
//   ReturnExchange_Screen({required this.purchaseId});
//   @override
//   State<ReturnExchange_Screen> createState() => _ReturnExchange_ScreenState();
// }
//
// class _ReturnExchange_ScreenState extends State<ReturnExchange_Screen> {
//   String? selectedReason;
//
//   @override
//   Widget build(BuildContext context) {
//     final mediaQuery = MediaQuery.of(context).size;
//     final purchaseProvider = Provider.of<Purchase00Provider>(context);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Order #${widget.purchaseId}',
//           style: TextStyle(fontSize: mediaQuery.width * 0.04),
//         ),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back_ios_new),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Product Details Section
//             Card(
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Row(
//                   children: [
//                     Container(
//                       width: mediaQuery.width * 0.3,
//                       height: mediaQuery.width * 0.3,
//                       child: Image.asset(
//                         'assets/Images/6jojl_1200.jpg', // Sample image link
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                     SizedBox(width: mediaQuery.width * 0.05),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           "LEOTUDE Men's Tshirts",
//                           style: TextStyle(
//                               fontSize: mediaQuery.width * 0.045,
//                               fontWeight: FontWeight.bold),
//                         ),
//                         Text(
//                           "Size: L",
//                           style: TextStyle(fontSize: mediaQuery.width * 0.04),
//                         ),
//                         Text(
//                           "₹1,099 • All issue easy returns",
//                           style: TextStyle(
//                             fontSize: mediaQuery.width * 0.035,
//                             color: Colors.grey,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//             // Please select reason text
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 16.0),
//               child: Text(
//                 "Please select reason for return/exchange",
//                 style: TextStyle(
//                     fontSize: mediaQuery.width * 0.045,
//                     fontWeight: FontWeight.bold),
//               ),
//             ),
//
//             // List of reasons for return/exchange
//             Expanded(
//               child: ListView(
//                 children: [
//                   _buildReasonTile(
//                     context,
//                     "Product not needed anymore",
//                     "Didn't like the product or ordered by mistake",
//                     Icons.close,
//                     "not_needed",
//                   ),
//                   _buildReasonTile(
//                     context,
//                     "Quality issue",
//                     "Poor fabric/material, finishing or performance",
//                     Icons.shield,
//                     "quality_issue",
//                   ),
//                   _buildReasonTile(
//                     context,
//                     "Size/Fit issue",
//                     "Tight or loose fitting",
//                     Icons.close,
//                     "size_fit_issue",
//                   ),
//                   _buildReasonTile(
//                     context,
//                     "Damaged/Used product",
//                     "Dirty, old, torn, or broken products",
//                     Icons.tab_sharp,
//                     "damaged_product",
//                   ),
//                   _buildReasonTile(
//                     context,
//                     "Item Missing in the package",
//                     "Part missing in product or got less quantity",
//                     Icons.question_mark,
//                     "item_missing",
//                   ),
//                   _buildReasonTile(
//                     context,
//                     "Different product delivered",
//                     "Received different size/colour/product than ordered",
//                     Icons.close,
//                     "wrong_product",
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildReasonTile(
//       BuildContext context,
//       String title,
//       String subtitle,
//       IconData icon,
//       String reasonValue,
//       ) {
//     final mediaQuery = MediaQuery.of(context).size;
//     return Card(
//       child: ListTile(
//         leading: Icon(icon, color: Colors.blue, size: mediaQuery.width * 0.07),
//         title: Text(
//           title,
//           style: TextStyle(fontSize: mediaQuery.width * 0.045),
//         ),
//         subtitle: Text(
//           subtitle,
//           style: TextStyle(fontSize: mediaQuery.width * 0.035, color: Colors.grey),
//         ),
//         trailing: Radio<String>(
//           value: reasonValue,
//           groupValue: selectedReason,
//           onChanged: (String? value) {
//             setState(() {
//               selectedReason = value;
//             });
//             // Navigate to next screen when reason is selected
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => ReturnReview_Screen (reason: value!),
//               ),
//             );
//           },
//         ),
//         onTap: () {
//           setState(() {
//             selectedReason = reasonValue;
//           });
//           // Navigate to next screen when reason is selected
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => ReturnReview_Screen (reason: reasonValue),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controller/ReturnProvider/ReturnReasonProvider.dart';
import '../../Apps_Logo/ImageUrl.dart';
import 'ReturnReview_Screen.dart';

class ReturnExchange_Screen extends StatefulWidget {
  final String purchaseId;
  final  title; // Pass orderId to track the order
  final  price; // Pass orderId to track the order
  final  imagerUrl; // Pass orderId to track the order

  ReturnExchange_Screen({required this.purchaseId,required this.title,required this.price,required this.imagerUrl,});
  @override
  _ReturnExchange_ScreenState createState() => _ReturnExchange_ScreenState();
}

class _ReturnExchange_ScreenState extends State<ReturnExchange_Screen> {
  String? selectedReason; // To track the selected reason
  @override
  void initState() {
    super.initState();
    Provider.of<ReturnReasonProvider>(context, listen: false).fetchReturnReasons();
  }


  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context).size;
    final provider = Provider.of<ReturnReasonProvider>(context);
    if (provider.isLoading) return Center(child: CircularProgressIndicator());
    if (provider.errorMessage.isNotEmpty) return Center(child: Text(provider.errorMessage));

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Order #${widget.purchaseId}'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Details Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child:  Row(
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
                    SizedBox(width: mediaQuery.width * 0.03),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Text(
                          //   'OrderId #${widget.purchaseId}',
                          //   style: TextStyle(
                          //     fontSize: mediaQuery.width * 0.045,
                          //     fontWeight: FontWeight.bold,
                          //   ),
                          // ),
                          Text(
                            'Name : ${widget.title}',
                            style: TextStyle(
                              fontSize: mediaQuery.width * 0.045,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: mediaQuery.height * 0.01),
                          Text(
                            'Price : ${widget.price}',
                            style: TextStyle(
                              fontSize: mediaQuery.width * 0.045,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: mediaQuery.height * 0.01),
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
              ),
            ),

            // Please select reason text
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Text(
                "Please select reason for return/exchange",
                style: TextStyle(
                    fontSize: mediaQuery.width * 0.045,
                    fontWeight: FontWeight.bold),
              ),
            ),

            // List of reasons for return/exchange
            Expanded(
              child: ListView.builder(
                itemCount: provider.reasons.length,
                itemBuilder: (context, index) {
                  final reason = provider.reasons[index];
                  return _buildReasonTile(
                    context,
                    reason.title,
                    reason.description,
                    Icons.question_mark_outlined,
                    reason.id.toString(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReasonTile(BuildContext context, String title, String subtitle, IconData icon, String reasonId) {
    final mediaQuery = MediaQuery.of(context).size;
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.blue, size: mediaQuery.width * 0.07),
        title: Text(
          title,
          style: TextStyle(fontSize: mediaQuery.width * 0.045),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
              fontSize: mediaQuery.width * 0.035, color: Colors.grey),
        ),
        trailing: Radio<String>(
          value: reasonId,
          groupValue: selectedReason,
          onChanged: (String? value) {
            setState(() {
              selectedReason = value;
            });
            print(reasonId);
            // Navigate to next screen when reason is selected
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ReturnReview_Screen(reason_id: value!, purchaseId: widget.purchaseId, title: widget.title, price: widget.price, imagerUrl: widget.imagerUrl,),
              ),
            );
          },
        ),
        onTap: () {
          setState(() {
            selectedReason = reasonId;
          });
          // Navigate to next screen when reason is selected
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => ReturnReview_Screen(reason_id: reasonId, purchaseId: widget.purchaseId, title: widget.title, price: widget.price, imagerUrl: widget.imagerUrl,),
            ),
          );
        },
      ),
    );
  }
}
