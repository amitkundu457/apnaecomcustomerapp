import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Controller/ProductsProvider/AddToCardProvider/AddToCartProvider.dart';
import '../../../Controller/ProductsProvider/ProductDetails/productDetailsProvider.dart';
import '../../../Model/ProductDetailsModel/ProductModels.dart';
import '../../Utils/DefaultColor.dart';
import '../AddToCard/Cart_Screen.dart';
import '../BuyNow_Page/Order&Payment_Page/PlaceOrder_Screen.dart';

class ProductDetail_Screen extends StatefulWidget {
  final int productId;
  final List<String> fullGalleryUrls;
  const ProductDetail_Screen({super.key, required this.productId, required this.fullGalleryUrls});

  @override
  State<ProductDetail_Screen> createState() => _ProductDetail_ScreenState();
}

class _ProductDetail_ScreenState extends State<ProductDetail_Screen> {
  final PageController _controller = PageController();
  int quantity = 1;
  String _deliveryOption = '';

  // ✅ Local list to store selected product info
  List<G_ProductModel> selectedProductList = [];

  @override
  void initState() {
    super.initState();

    // Ye trick framework ko batata hai ki fetch call build ke baad run ho
    Future.delayed(Duration.zero, () {
      Provider.of<ProductDetailsProvider>(context, listen: false)
          .fetchProductDetail(widget.productId);
    });
  }

  // @override
  // void initState() {
  //   super.initState();
  //   // Product details API call jab screen khule
  //   Provider.of<ProductDetailsProvider>(context, listen: false)
  //       .fetchProductDetail(widget.productId);
  // }

  void increment() {
    setState(() {
      quantity++;
    });
  }
  void decrement() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductDetailsProvider>(context);
    final product = productProvider.product;
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    // print('Received Product ID: ${widget.productId}');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: DefaultColor.mainColor,
        title: Text(
          product?.title ?? "Loading...",
          style: const TextStyle(
              fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body: productProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : product == null
          ? const Center(child: Text("Product not found."))
          : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: width,
              height: height * 0.5, // ✅ Give proper height here
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(0)),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: product.fullGalleryUrls.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(right: 8),
                      width: width * 0.9, // optional control on width
                      child: AspectRatio(
                        aspectRatio: 2 / 3, // ✅ 400x600 = 2:3
                        child: Image.network(
                          product.fullGalleryUrls[index],
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) => const Center(
                            child: Text("No Image", style: TextStyle(color: Colors.white)),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Text(productProvider.product.id),
                  // Text(product.id as String, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  Divider(),
                  Text(product.title,
                      style: const TextStyle(
                          fontSize: 17, fontWeight: FontWeight.bold)),
                  Text(
                      product.description
                          .replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), ''),
                      style: TextStyle(fontSize: 14)),
                  Row(
                    children: [
                      const Icon(Icons.star,
                          size: 14, color: Colors.orange),
                      const SizedBox(width: 4),
                      Text("2.7",
                          style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                  Row(
                    children: [
                      Text("Price: ₹${product.amount}",
                          style: const TextStyle(fontSize: 16)),
                      const SizedBox(width: 9),
                      Text("MRP: ₹${product.mrp}",
                          style: const TextStyle(
                              decoration:
                              TextDecoration.lineThrough)),
                    ],
                  ),
                ],
              ),
            ),

            const Divider(),

            // 🔶 Purchase Section
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("One-time purchase:",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Text("Price: ₹${product.amount}",
                              style: const TextStyle(fontSize: 16)),
                          const SizedBox(width: 9),
                          Text("MRP: ₹${product.mrp}",
                              style: const TextStyle(
                                  decoration:
                                  TextDecoration.lineThrough)),
                        ],
                      ),
                      const SizedBox(height: 2),
                      const Text("In stock",
                          style: TextStyle(
                              color: Colors.green, fontSize: 14)),
                      const SizedBox(height: 10),

                      // 🔶 Quantity
                      Row(
                        children: [
                          const Text("Quantity: ",
                              style: TextStyle(fontSize: 17)),
                          const SizedBox(width: 8),
                          Container(
                            decoration: BoxDecoration(
                              border:
                              Border.all(color: Colors.black26),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove),
                                  onPressed: decrement,
                                ),
                                Text('$quantity'),
                                IconButton(
                                  icon: const Icon(Icons.add),
                                  onPressed: increment,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // 🔶 Buttons
                    product.deliveryAvailable
                        ?
                    Row(
                        children: [
                          // Add to Cart Button
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () async {
                                final cartProvider = Provider.of<AddToCartProvider>(context, listen: false);

                                final selectedColor ='Red'; // replace with actual selection
                                final selectedSize = 'M'; // replace with actual selection

                                // Check if user selected attributes
                                if (selectedColor == null || selectedSize == null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Please select color and size')),
                                  );
                                  return;
                                }
                                final quantityDouble = quantity;
                                final unitPrice = double.tryParse(product.amount.toString()) ?? 0.0;
                                final totalPrice = unitPrice * quantityDouble;

                                final payload = {
                                  'product_id': product.id,
                                  'quantity': quantity,
                                  'price': totalPrice, // Ensures 2 decimal places
                                  'attributes': {
                                    'color': selectedColor,
                                    'size': selectedSize,
                                  },
                                };

                                print(payload);
                                try {
                                  await cartProvider.addToCart(
                                    payload['product_id'] as int,
                                    payload['quantity'] as int,
                                    payload['price'] as double,
                                    payload['attributes']
                                    as Map<String, dynamic>,
                                  );

                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) =>
                                            Cart_Screen()),
                                  );
                                } catch (e) {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    SnackBar(
                                        content: Text(
                                            'Failed to add to cart: $e')),
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                Colors.yellow.shade700,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(8),
                                ),
                                padding: const EdgeInsets.symmetric(vertical: 14),
                              ),
                              child: const Text("Add to Cart", style:TextStyle(color: Colors.black)),
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Buy Now Button
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () async {
                                final prefs = await SharedPreferences.getInstance();
                                final customerId = prefs.getString('access_token');

                                if (customerId != null) {
                                  // ✅ Product data store karo local list me
                                  selectedProductList.clear(); // clear previous

                                  // ✅ Convert amount (String) to double and multiply by quantity
                                  double unitAmount = double.tryParse(product.mrp) ?? 0.0;
                                  double totalAmount = unitAmount * quantity;

                                  selectedProductList.add(
                                    G_ProductModel(
                                      id: product.id,
                                      title: product.title,
                                      amount: product.amount,
                                      mrp: totalAmount.toStringAsFixed(2),
                                      // ✅ multiplied amount as string
                                      //mrp: product.mrp,
                                      // 👇 Custom data
                                      ///customNote: "Special offer",
                                      selectedQuantity: quantity,
                                      featureImage: product.fullImageUrl,
                                      description: product.description,
                                      // quentity: quantity.toString(), // agar quantity int hai to string me convert karo
                                    ),
                                  );
                                  print(
                                      'Selected Product List: $selectedProductList');
                                  Navigator.pop(context);
                                  // ✅ Navigate to Payment screen with product + customer ID
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          PaymentPleaceOrder_Screen2(
                                            customerId: customerId,
                                            selectedProductList: selectedProductList,
                                          ),
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Customer ID not found')),);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.pink,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                padding: const EdgeInsets.symmetric(vertical: 14),
                              ),
                              child: const Text("Buy Now", style: TextStyle(color: Colors.white)),
                            ),
                          ),
                        ],
                      )
                        : Text(
                     product.message,
                     style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
