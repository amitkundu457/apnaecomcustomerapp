import 'package:flutter/material.dart';

class BrandProduct_Screen extends StatelessWidget {
  final List<BrandProduct> products = [
    BrandProduct('Red Tape Flipflops & Slippers', '₹498', '₹1643', '70% off', 3.9, 'assets/Images/OIPshirt.jpg'),
    BrandProduct('Red Tape Flip Flops For Boys', '₹426', '₹1496', '72% off', 4.2, 'assets/Images/sonuimage.jpg'),
    // Add more products as needed
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Red Tape - Spario'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Container(
        // width: double.infinity,
        // height: 460,
        //padding: const EdgeInsets.all(7.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            // crossAxisSpacing: 8.0,
            // mainAxisSpacing: 8.0,
            childAspectRatio: 0.56,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return ProductCard(product: product);
          },
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final BrandProduct product;

  const ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 3.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Container(
        width: double.infinity,
        height: 500,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                  child: Image.asset(
                    product.imagePath,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 7,
                  right: 7,
                  child: Icon(Icons.favorite_border, color: Colors.grey),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        product.price,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.red,
                        ),
                      ),
                      SizedBox(width: 5),
                      Text(
                        product.mrp,
                        style: TextStyle(
                          fontSize: 12,
                          decoration: TextDecoration.lineThrough,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    product.discount,
                    style: TextStyle(color: Colors.green),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 16),
                      SizedBox(width: 4),
                      Text(product.rating.toString()),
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
          ],
        ),
      ),
    );
  }
}

class BrandProduct {
  final String name;
  final String price;
  final String mrp;
  final String discount;
  final double rating;
  final String imagePath;

  BrandProduct(this.name, this.price, this.mrp, this.discount, this.rating, this.imagePath);
}
