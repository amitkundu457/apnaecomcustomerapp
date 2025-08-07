// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../../../Controller/ProductsProvider/BuyNowProvider/PlaceOrderProvider.dart';
// import '../../../../Controller/Utils/DefaultColor.dart';
// import '../../../../Model/ProductDetailsModel/ProductModels.dart';
// import 'PaymentStatus_Page/ConfromOrder_Screen.dart';
// class PaymentPleaceOrder_Screen2 extends StatefulWidget {
//   final List<G_ProductModel> selectedProductList;
//   final String customerId;
//
//   const PaymentPleaceOrder_Screen2({
//     super.key,
//     required this.selectedProductList,
//     required this.customerId,
//   });
//
//   @override
//   State<PaymentPleaceOrder_Screen2> createState() => _PaymentPleaceOrder_Screen2State();
// }
//
// class _PaymentPleaceOrder_Screen2State extends State<PaymentPleaceOrder_Screen2> {
//   final TextEditingController _instructionController = TextEditingController();
//   String selectedPayment = "";
//   bool? _useCoin = false;
//
//   String? selectedPaymentMethod;
//   bool showError = false;
//
//   double codAmount = 0.0;
//   double onlineDiscount = 10.0;
//   double onlineAmount = 0.0;
//   String codPrice = "₹0";
//
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//     final provider = Provider.of<PurchasesProvider>(context);
//
//     final totalAmount = widget.selectedProductList.fold(0.0,
//           (sum, product) => sum + double.tryParse(product.amount.toString())!,
//     );
//
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: DefaultColor.mainColor,
//         title: const Text(
//           'Payments',
//           style: TextStyle(color: Colors.white),
//         ),
//         leading: BackButton(color: Colors.white,),
//         actions: const [
//           Padding(
//             padding: EdgeInsets.only(right: 16),
//             child: Row(
//               children: [
//                 Icon(Icons.lock, size: 18, color: Colors.white),
//                 SizedBox(width: 4),
//                 Text("100% Secure",
//                     style: TextStyle(fontSize: 12, color: Colors.white)),
//               ],
//             ),
//           )
//         ],
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(screenWidth * 0.03),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//            const SizedBox(height: 10),
//             Text("Select payment method", style: TextStyle(fontSize: screenWidth * 0.045, fontWeight: FontWeight.bold)),
//             SizedBox(height: screenHeight * 0.02),
//             _buildPaymentOption("COD", "₹$totalAmount Cash on Delivery", Icon(Icons.local_shipping), screenWidth),
//             SizedBox(height: screenHeight * 0.02),
//             _buildPaymentOption("Online", "₹${totalAmount-10}  Pay Online", Icon(Icons.credit_card), screenWidth,
//                 subtext: "You saved ₹${onlineDiscount.toStringAsFixed(2)}"),
//             SizedBox(height: screenHeight * 0.05),
//             if (showError)
//               Text("Please select a payment method", style: TextStyle(color: Colors.red, fontSize: screenWidth * 0.04)),
//             //SizedBox(height: screenHeight * 0.02),
//             Expanded(
//               child: ListView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 itemCount: widget.selectedProductList.length,
//                 itemBuilder: (context, index) {
//                   final product = widget.selectedProductList[index];
//                   return Card(
//                     color:Colors.blue.shade50,
//                     child: ListTile(
//                       leading: Image.network(
//                         product.featureImage,
//                         width: screenWidth * 0.15,
//                         height: screenWidth * 0.15,
//                         fit: BoxFit.cover,
//                       ),
//                       title: Text(product.title),
//                       subtitle: Text("₹${totalAmount.toStringAsFixed(2)}"),
//                     ),
//                   );
//                 },
//               ),
//             ),
//             const SizedBox(height: 15),
//             Container(
//               width: screenWidth,
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: Colors.blue.shade50,
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'Total Amount',
//                     style: TextStyle(
//                       fontSize: screenWidth * 0.045,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Text(
//                     "₹${totalAmount.toStringAsFixed(2)}",
//                     style: TextStyle(
//                       fontSize: screenWidth * 0.045,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.green,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 15),
//             SizedBox(
//               width: double.infinity,
//               height: screenHeight * 0.06,
//               child: ElevatedButton(
//                 // 🟢 Inside your `onPressed` of Place Order button:
//
//                 onPressed: () async {
//                   if (selectedPaymentMethod == null) {
//                     setState(() {
//                       showError = true;
//                     });
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(
//                         content: Text("Please select a payment method"),
//                         backgroundColor: Colors.red,
//                       ),
//                     );
//                     return;
//                   }
//
//                   final List<Map<String, dynamic>> productList = widget.selectedProductList.map((product) {
//                     return {
//                       "product_id": product.id,
//                       "quantity": product.selectedQuantity,
//                       "price": double.tryParse(product.mrp.toString()) ?? 0.0,
//                     };
//                   }).toList();
//
//                   try {
//                     await provider.placeOrder(
//                       customerId: widget.customerId,
//                       products: productList,
//                       totalAmount: totalAmount,
//                       instruction: _instructionController.text,
//                       paymentMethod: selectedPaymentMethod!, // ✅ Send selected payment method
//                     );
//
//                     if (context.mounted) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(content: Text("Order placed successfully!")),
//                       );
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => OrderConfirmedScreen(),
//                         ),
//                       );
//                     }
//                   } catch (e) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text("This Service is not available for this pin code. Error: $e"),
//                       ),
//                     );
//                   }
//                 },
//                 // onPressed: () async {
//                 //   final List<Map<String, dynamic>> productList = widget.selectedProductList.map((product) {
//                 //     return {
//                 //       "product_id": product!.id,
//                 //       "quantity": product!.selectedQuantity,
//                 //       "price": double.tryParse(product!.mrp.toString()) ?? 0.0,
//                 //     };
//                 //   }).toList();
//                 //   try {
//                 //     await provider.placeOrder(
//                 //       customerId: widget.customerId,
//                 //       products: productList,
//                 //       totalAmount: totalAmount,
//                 //       instruction: _instructionController.text,
//                 //     );
//                 //     if (context.mounted) {
//                 //       ScaffoldMessenger.of(context).showSnackBar(
//                 //         const SnackBar(
//                 //             content: Text("Order placed successfully!")),
//                 //       );
//                 //       Navigator.push(context, MaterialPageRoute(
//                 //           builder: (context) => OrderConfirmedScreen()));
//                 //     }
//                 //     else{
//                 //       SnackBar(content: Text("The order failed. Please try again."),);
//                 //     }
//                 //   } catch (e){
//                 //     ScaffoldMessenger.of(context).showSnackBar(
//                 //       SnackBar(content: Text("This Service is not available this pin code please change your pin code: $e")),
//                 //     );
//                 //   }
//                 // },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: DefaultColor.mainColor,
//                   padding: EdgeInsets.symmetric(
//                       horizontal: screenWidth * 0.07, vertical: screenHeight * 0.015),
//                 ),
//                 child: Text("Place Order",
//                   style: TextStyle(color: Colors.white),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//   Widget _buildPaymentOption(String value, String title, Icon icon, double screenWidth, {String? subtext}) {
//     return Container(
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: RadioListTile(
//         value: value,
//         groupValue: selectedPaymentMethod,
//         onChanged: (val) {
//           setState(() {
//             selectedPaymentMethod = val.toString();
//             showError = false;
//           });
//         },
//         title: subtext == null
//             ? Text(title, style: TextStyle(fontSize: screenWidth * 0.045))
//             : Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(title, style: TextStyle(fontSize: screenWidth * 0.045)),
//                 Text(subtext, style: TextStyle(fontSize: screenWidth * 0.035, color: Colors.green)),
//               ],
//             ),
//             icon,
//           ],
//         ),
//         secondary: subtext == null ? icon : null,
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:com.apnaecom/View/Home_Page/BuyNow_Page/CustomerAddress_Page/AddDeleveryAddress_Screen.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../../../../Controller/Customer_Provider/AddressProvider/FetchAddressProvider.dart';
import '../../../../Controller/ProductsProvider/BuyNowProvider/PlaceOrderProvider.dart';
import '../../../../Model/CustomerAddressModel/AddressModel.dart';
import '../../../../Model/ProductDetailsModel/ProductModels.dart';
import '../../../Utils/DefaultColor.dart';
import '../CustomerAddress_Page/EditDeliveryAddress_Screen.dart';
import 'PaymentStatus_Page/ConfromOrder_Screen.dart';

class PaymentPleaceOrder_Screen2 extends StatefulWidget {
  final List<G_ProductModel> selectedProductList;
  final String customerId;
  final double? totalAmount;

  const PaymentPleaceOrder_Screen2({
    super.key,
    required this.selectedProductList,
    required this.customerId, this.totalAmount,
  });

  @override
  State<PaymentPleaceOrder_Screen2> createState() => _PaymentPleaceOrder_Screen2State();
}


class _PaymentPleaceOrder_Screen2State extends State<PaymentPleaceOrder_Screen2> {
  final TextEditingController _instructionController = TextEditingController();
  String? selectedPaymentMethod;
  bool showError = false;
// ✅ Global Selected Address List
  List<Address> selectedAddressList = [];

  double? totalAmount = 0.0;

  late Razorpay _razorpay;

  @override
  void initState() {
    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
    calculateTotal();
  }

  void calculateTotal() {
    double total = 0.0;
    for (var product in widget.selectedProductList) {
      final price = double.tryParse(product.amount.toString()) ?? 0.0;
      final quantity = int.tryParse(product.selectedQuantity.toString()) ?? 1;
      total += price * quantity;
    }
    setState(() {
      totalAmount = total;
    });
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    await _placeOrder("Online", transactionId: response.paymentId);
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Payment Failed")),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("External Wallet selected")),
    );
  }

  void _startPayment(double amount) {
    var options = {
      'key': 'rzp_test_m5cgtKbr4RcOIn', // Replace with your Razorpay key
      'amount': (amount * 100).toInt(), // in paise
      'name': 'Your Company',
      'description': 'Order Payment',
      'prefill': {
        'contact': '',
        'email': '',
      },
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  // Future<void> _placeOrder(String method, {String? transactionId}) async {
  //   final provider = Provider.of<PurchasesProvider>(context, listen: false);
  //
  //   double calculatedTotal = 0.0;
  //
  //   final List<Map<String, dynamic>> productList = widget.selectedProductList.map((product) {
  //     final price = double.tryParse(product.mrp.toString()) ?? 0.0;
  //     final quantity = int.tryParse(product.selectedQuantity.toString()) ?? 1;
  //
  //     final itemTotal = price * quantity;
  //     calculatedTotal += itemTotal;
  //
  //     return {
  //       "product_id": product.id,
  //       "quantity": quantity,
  //       "price": price,
  //       "total_price": itemTotal,
  //     };
  //   }).toList();
  //
  //   // 🧠 Logic: agar globalTotalAmount already set hai aur > 0 hai, to usi ko lo, warna calculated total use karo
  //   final double finalTotal = (totalAmount != null && totalAmount! > 0)
  //       ? totalAmount!
  //       : calculatedTotal;
  //
  //   try {
  //     await provider.placeOrder(
  //       customerId: widget.customerId,
  //       products: productList,
  //       totalAmount: finalTotal,
  //       instruction: _instructionController.text,
  //       paymentMethod: method,
  //     );
  //
  //     if (context.mounted) {
  //       Navigator.pushReplacement(
  //         context,
  //         MaterialPageRoute(builder: (context) => OrderConfirmedScreen()),
  //       );
  //     }
  //   } catch (e) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text("Order failed: $e")),
  //     );
  //   }
  // }

  Future<void> _placeOrder(String method, {String? transactionId}) async {
    final provider = Provider.of<PurchasesProvider>(context, listen: false);
    double calculatedTotal = 0.0;
    final List<Map<String, dynamic>> productList = widget.selectedProductList.map((product) {
      final price = double.tryParse(product.amount.toString()) ?? 0.0;
      final quantity = int.tryParse(product.selectedQuantity.toString()) ?? 1;

      final itemTotal = price * quantity;
      calculatedTotal += itemTotal;

      return {
        "product_id": product.id,
        "quantity": quantity,
        "price": price,
        "total_price": itemTotal,
      };
    }).toList();

    // 🧠 Logic: agar globalTotalAmount already set hai aur > 0 hai, to usi ko lo, warna calculated total use karo
    final double finalTotal = (totalAmount != null && totalAmount! > 0)
        ? totalAmount!
        : calculatedTotal;

    try {
      await provider.placeOrder(
        customerId: widget.customerId,
        products: productList,
        totalAmount: finalTotal,
        instruction: _instructionController.text,
        paymentMethod: method,
      );
      if (context.mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => OrderConfirmedScreen()),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Order failed: $e")),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final total = totalAmount;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Payments", style: TextStyle(color: Colors.white)),
        backgroundColor: DefaultColor.mainColor,
        leading: const BackButton(color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.all(screenWidth * 0.03),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Expanded(
            //   child: ListView.builder(
            //     itemCount: widget.selectedProductList.length,
            //     itemBuilder: (context, index) {
            //       final product = widget.selectedProductList[index];
            //       return Container(
            //         child: Card(
            //           color: Colors.blue.shade50,
            //           child: ListTile(
            //             leading: Image.network("${product.featureImage}", width: 60, height: 60, fit: BoxFit.cover),
            //             title: Text(product.title),
            //             subtitle: Text("₹${product.amount}"),
            //           ),
            //         ),
            //       );
            //     },
            //   ),
            // ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Select payment method", style: TextStyle(fontSize: screenWidth * 0.045, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                _buildPaymentOption("COD", "₹$total Cash on Delivery", const Icon(Icons.local_shipping), screenWidth),
                 SizedBox(height: 4),
                _buildPaymentOption("Online", "₹${total! - 10} Pay Online", const Icon(Icons.credit_card), screenWidth,
                    subtext: "You saved ₹10.00"),
                const SizedBox(height: 20),
                if (showError)
                  const Text("Please select a payment method", style: TextStyle(color: Colors.red)),
              ],
            ),
            Divider(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Customer Address",style: TextStyle(fontSize:16,fontWeight: FontWeight.bold),),
                SizedBox(height: screenHeight * 0.001,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Customer Address"),
                    //  SizedBox(width: screenWidth * 0.001,),
                    ElevatedButton(
                      onPressed: () {
                        // Your action here
                        showDeliveryAddressBottomSheet(context);
                        //  Navigator.push(context, MaterialPageRoute(builder: (context)=>EditDeliveryAddress_Screen()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: DefaultColor.white, // Button color
                        //foregroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 7),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                      child: const Text(
                        'Change',
                        style: TextStyle(
                          color: DefaultColor.black,
                          fontSize: 12,
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),

            //SizedBox(height: 270,),
            // Center(
            //   child: ElevatedButton(
            //     onPressed: () {
            //       if (selectedPaymentMethod == null) {
            //         setState(() => showError = true);
            //         return;
            //       }
            //       if (selectedPaymentMethod == "Online") {
            //         _startPayment(totalAmount - 10);
            //       } else {
            //         _placeOrder("COD");
            //       }
            //     },
            //     style: ElevatedButton.styleFrom(backgroundColor: DefaultColor.mainColor),
            //     child: const Text("Place Order", style: TextStyle(color: Colors.white)),
            //   ),
            // )
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.04,
            vertical: 10,
          ),
          child: SizedBox(
              width: double.infinity,
              height: 50,
              child: MaterialButton(
                onPressed: () {
                  if (selectedPaymentMethod == null) {
                    setState(() => showError = true);
                    return;
                  }
                  if (selectedPaymentMethod == "Online") {
                    _startPayment(totalAmount! - 10);
                  } else {
                    _placeOrder("COD");
                  }
                },
                color: DefaultColor.mainColor,
                // padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Place Order', style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              )
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String value, String title, Icon icon, double screenWidth, {String? subtext}) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: RadioListTile(
        value: value,
        groupValue: selectedPaymentMethod,
        onChanged: (val) {
          setState(() {
            selectedPaymentMethod = val.toString();
            showError = false;
          });
        },
        title: subtext == null
            ? Text(title, style: TextStyle(fontSize: screenWidth * 0.045))
            : Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: screenWidth * 0.045)),
                Text(subtext, style: const TextStyle(fontSize: 13, color: Colors.green)),
              ],
            ),
            icon,
          ],
        ),
        secondary: subtext == null ? icon : null,
      ),
    );
  }
/// customer address is update code ui ok

  void showDeliveryAddressBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final provider = AddressProvider();

        return FutureBuilder<List<Address>>(
          future: provider.fetchAddresses(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: CircularProgressIndicator()),
              );
            } else if (snapshot.hasError || !snapshot.hasData) {
              return const Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: Text('Failed to load addresses')),
              );
            }

            final addresses = snapshot.data!;
            Address? selectedAddress; // store selected address
            int? selectedIndex;

            return StatefulBuilder(builder: (context, setState) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'CHANGE DELIVERY ADDRESS',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => AddDeliveryAddress_Screen()),
                            );
                          },
                          child: const Text(
                            '+ ADD NEW ADDRESS',
                            style: TextStyle(
                                color: Colors.purple,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Flexible(
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: addresses.length,
                        itemBuilder: (context, index) {
                          final address = addresses[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  selectedAddress = address;
                                  selectedIndex = index;
                                });
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF2F1F8),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.grey.shade300),
                                ),
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            address.name ?? 'Name Not Set',
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                        Radio<int>(
                                          value: index,
                                          groupValue: selectedIndex,
                                          onChanged: (val) {
                                            setState(() {
                                              selectedIndex = val!;
                                              selectedAddress = addresses[val];
                                            });
                                          },
                                          activeColor: DefaultColor.mainColor,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      '${address.houseBuilding}, ${address.roadAreaColony}, ${address.city}, ${address.state}, ${address.pincode}',
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(address.contactNumber),
                                    const SizedBox(height: 8),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                                builder: (_) =>
                                                    EditDeliveryAddress_Screen(addressId: address.id,)));
                                      },
                                      child: const Text(
                                        'EDIT',
                                        style: TextStyle(
                                            color: Colors.purple,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: DefaultColor.mainColor,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          if (selectedAddress != null) {
                            // ✅ Use selectedAddress for further action
                            print("Selected Address: ${selectedAddress!.houseBuilding}, ${selectedAddress!.city}");
                            Navigator.pop(context, selectedAddress);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("Please select an address")),
                            );
                          }
                        },
                        child: const Text(
                          'Deliver to this Address',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            });
          },
        );
      },
    );
  }

  // void showDeliveryAddressBottomSheet(BuildContext context) {
  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true,
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  //     ),
  //     builder: (context) {
  //       return Padding(
  //         padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
  //         child: Column(
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             const Text(
  //               'CHANGE DELIVERY ADDRESS',
  //               style: TextStyle(
  //                 fontWeight: FontWeight.bold,
  //                 fontSize: 16,
  //               ),
  //             ),
  //             const SizedBox(height: 16),
  //             Row(
  //               children: [
  //                   TextButton(
  //                   onPressed: (){
  //                     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>AddDeliveryAddress_Screen()));
  //                   },
  //                     child: Text( '+ ADD NEW ADDRESS',
  //                       style: TextStyle(
  //                         color: Colors.purple,
  //                         fontWeight: FontWeight.bold,
  //                       ),
  //                     ),
  //                 ),
  //               ],
  //             ),
  //             const SizedBox(height: 16),
  //             Container(
  //               decoration: BoxDecoration(
  //                 color: const Color(0xFFF2F1F8),
  //                 borderRadius: BorderRadius.circular(12),
  //                 border: Border.all(color: Colors.grey.shade300),
  //               ),
  //               padding: const EdgeInsets.all(12),
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   Row(
  //                     children: const [
  //                       Expanded(
  //                         child: Text(
  //                           'Sonu Kumar',
  //                           style: TextStyle(fontWeight: FontWeight.bold),
  //                         ),
  //                       ),
  //                       Icon(Icons.radio_button_checked, color: Colors.purple),
  //                     ],
  //                   ),
  //                   const SizedBox(height: 8),
  //                   const Text(
  //                     'ramjanm chowk se 500 kadam Purab ki or, pakri dih road , '
  //                         'ramjanm chowk se 500 kadam Purab ki or , saran, Bihar, 841218',
  //                     style: TextStyle(fontSize: 14, color: Colors.black87),
  //                   ),
  //                   const SizedBox(height: 8),
  //                   const Text(
  //                     '+91 9576082429',
  //                     style: TextStyle(fontSize: 14, color: Colors.black87),
  //                   ),
  //                   const SizedBox(height: 8),
  //                   TextButton(
  //                     onPressed: (){
  //                       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>EditDeliveryAddress_Screen()));
  //                     },
  //                     child: Text( 'EDIT',
  //                       style: TextStyle(
  //                         color: Colors.purple,
  //                         fontWeight: FontWeight.bold,
  //                       ),
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //             const SizedBox(height: 16),
  //             SizedBox(
  //               width: double.infinity,
  //               child: ElevatedButton(
  //                 style: ElevatedButton.styleFrom(
  //                   backgroundColor: Colors.purple,
  //                   padding: const EdgeInsets.symmetric(vertical: 14),
  //                   shape: RoundedRectangleBorder(
  //                     borderRadius: BorderRadius.circular(8),
  //                   ),
  //                 ),
  //                 onPressed: () {
  //                   // your logic here
  //                 },
  //                 child: const Text(
  //                   'Deliver to this Address',
  //                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }
}
