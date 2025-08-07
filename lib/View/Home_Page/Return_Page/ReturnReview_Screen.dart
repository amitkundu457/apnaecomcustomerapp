//import 'package:flutter/material.dart';

// class ReturnReview_Screen extends StatelessWidget {
//   final String reason; // The reason selected on the previous screen
//
//   ReturnReview_Screen({required this.reason});
//
//   @override
//   Widget build(BuildContext context) {
//     final mediaQuery = MediaQuery.of(context).size;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('RETURN/EXCHANGE'),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back_ios_new),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(mediaQuery.width * 0.05),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Product Details
//             Card(
//               child: ListTile(
//                 contentPadding: EdgeInsets.all(mediaQuery.width * 0.04),
//                 leading: Image.asset(
//                   'assets/Images/6jojl_1200.jpg', // Sample image link
//                   width: mediaQuery.width * 0.15,
//                 ),
//                 title: Text(
//                   'LEOTUDE Men\'s Tshirts',
//                   style: TextStyle(fontSize: mediaQuery.width * 0.045),
//                 ),
//                 subtitle: Text('Size: L\n₹1,099'),
//               ),
//             ),
//             SizedBox(height: mediaQuery.height * 0.02),
//
//             // Display UI based on the selected reason
//             if (reason == "not_needed") ...[
//               _buildReasonDetails(
//                 context,
//                 "Why product is not needed anymore?",
//                 [
//                   "Found lower price outside",
//                   "Did not like the product",
//                   "Delivery was late",
//                   "Ordered by mistake",
//                   "Changed my mind",
//                 ],
//               ),
//             ] else if (reason == "quality_issue") ...[
//               _buildReasonDetails(
//                 context,
//                 "What quality issues did you face?",
//                 [
//                   "Fabric quality is poor",
//                   "Finishing issues",
//                   "Product performance was bad",
//                 ],
//               ),
//             ] else if (reason == "size_fit_issue") ...[
//               _buildReasonDetails(
//                 context,
//                 "What size/fit issues did you face?",
//                 [
//                   "Product is too tight",
//                   "Product is too loose",
//                   "Received the wrong size",
//                 ],
//               ),
//             ],
//             // You can add other reason-based UIs similarly
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildReasonDetails(
//       BuildContext context, String question, List<String> options) {
//     final mediaQuery = MediaQuery.of(context).size;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           question,
//           style: TextStyle(
//             fontSize: mediaQuery.width * 0.04,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         Expanded(
//           child: ListView.builder(
//             itemCount: options.length,
//             itemBuilder: (context, index) {
//               return ListTile(
//                 title: Text(
//                   options[index],
//                   style: TextStyle(fontSize: mediaQuery.width * 0.045),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controller/ReturnProvider/ReturnProvider.dart';
import '../../Apps_Logo/ImageUrl.dart';

class ReturnReview_Screen extends StatefulWidget {
  final String purchaseId;
  final String reason_id; // The reason selected on the previous screen
  final title; // Pass orderId to track the order
  final price; // Pass orderId to track the order
  final imagerUrl; // Pass orderId to track the order

  ReturnReview_Screen({
    required this.purchaseId,
    required this.reason_id,
    required this.title,
    required this.price,
    required this.imagerUrl,
  });

  @override
  _ReturnReview_ScreenState createState() => _ReturnReview_ScreenState();
}

class _ReturnReview_ScreenState extends State<ReturnReview_Screen> {
  final _holdernameController = TextEditingController();
  final _accountnumberController = TextEditingController();
  final _ifsccodeController = TextEditingController();
  String? selectedMainReason; // To track the selected main reason
  String? selectedSubReason; // To track the selected sub reason

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text('REFUND DETAILS'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(mediaQuery.width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Details
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(7)),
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
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(12)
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
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12)),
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
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: mediaQuery.height * 0.02),

              // Please select reason for return/exchange
              Text(
                'Please select reason for return',
                style: TextStyle(
                  fontSize: mediaQuery.width * 0.04,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ListTile(
                leading: Icon(
                  Icons.close,
                  color: Colors.red,
                  size: mediaQuery.width * 0.07,
                ),
                title: Text(
                  'Product not needed anymore',
                  style: TextStyle(fontSize: mediaQuery.width * 0.045),
                ),
                subtitle: Text(
                  'Didn\'t like the product or ordered by mistake',
                  style: TextStyle(
                      fontSize: mediaQuery.width * 0.035, color: Colors.grey),
                ),
                trailing: TextButton(
                  onPressed: () {
                    // Toggle between showing and hiding details
                    setState(() {
                      selectedMainReason = 'Product not needed anymore';
                    });
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('EDIT', style: TextStyle(color: Colors.purple)),
                      Icon(Icons.keyboard_arrow_down, color: Colors.purple),
                    ],
                  ),
                ),
              ),
              Divider(),
              Text("Add Your Bank Details",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  )),
              SizedBox(
                height: 17,
              ),
              _buildTextField(
                  _holdernameController, 'Account Holder Name', Icons.person),
              _buildTextField(_accountnumberController, 'Account Number',
                  Icons.account_balance),
              _buildTextField(
                  _ifsccodeController, 'IFSC Code', Icons.comment_bank),
              SizedBox(
                height: 12,
              ),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                  ),
                  onPressed: () async {
                    final provider = Provider.of<ReturnProvider>(context, listen: false);

                    final success = await provider.submitReturn(
                     // productId: widget.imagerUrl.productId, // or widget.imagerUrl['product_id']
                      productId: 50, // or widget.imagerUrl['product_id']
                      reasonId: int.parse(widget.reason_id),
                      comments: 'Item was defective!!',
                      accountNumber: _accountnumberController.text.trim(),
                      ifscCode: _ifsccodeController.text.trim(),
                      accountHolderName: _holdernameController.text.trim(),
                    );

                    if (success) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Return submitted successfully')));
                      Navigator.pop(context);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to submit return')));
                    }
                  },
                  child: Text(
                    "Return Submit",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildTextField(
      TextEditingController controller, String label, IconData icon,
      {bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          prefixIcon: Icon(icon),
        ),
      ),
    );
  }
}
