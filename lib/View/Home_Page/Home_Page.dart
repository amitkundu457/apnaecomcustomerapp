import 'dart:io';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:com.apnaecom/View/Apps_Logo/ImageUrl.dart';
import 'package:com.apnaecom/View/Home_Page/AddToCard/Cart_Screen.dart';
import 'package:com.apnaecom/View/Home_Page/BuyNow_Page/Order_Page/MyOrder_Screen.dart';
import 'package:com.apnaecom/View/Home_Page/searching_Screen.dart';
import '../../Controller/ProductsProvider/BrandProvider/BrandsProviderAPi.dart';
import '../../Controller/ProductsProvider/CategoryProvider/CategoryProvider.dart';
import '../../Controller/ProductsProvider/ProductProvider/ProductProvider.dart';
import '../../Controller/ProductsProvider/ProductProvider/SliderProvider.dart';
import '../../Controller/ProductsProvider/WishlistProvider/FavoriteProvider.dart';
import '../../Controller/ProfileProvider/EditProfileProvider.dart';
import '../../Model/ProductModel/ProductModel.dart';
import '../Profile_Screen/Profile_Screen.dart';
import '../Profile_Screen/Wishlist_Screen.dart';
import 'Products_Page/ProductDetails_Screen.dart';
import 'Categorys/Categories_Screen.dart';

class Home_Screen extends StatefulWidget {
  @override
  State<Home_Screen> createState() => _Home_ScreenState();
}

class _Home_ScreenState extends State<Home_Screen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomeProduct_Screen(),
    Categories_Screen(),
    MyOrders_Screen(),
    Profile_Screen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.black,

        // 🔽 Bold styling for selected/unselected labels
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.normal,
        ),

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.category), label: 'Categories'),
          BottomNavigationBarItem(
              icon: Icon(Icons.list_alt), label: 'My Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomeProduct_Screen extends StatefulWidget {
  @override
  State<HomeProduct_Screen> createState() => _HomeProduct_ScreenState();
}

class _HomeProduct_ScreenState extends State<HomeProduct_Screen> {
  int selectedCategoryId = 0;
  //auto silder list
  final List<String> imgList = [
    'assets/Images/OIPshirt.jpg',
    'assets/Images/sonuimage.jpg',
    'assets/Images/6jojl_1200.jpg',
  ];

  final List<String> emojiAssets = [
    "assets/Images/profile emoji.jpg",
    "assets/Images/emoji.avif",
    "assets/emoji3.png",
    "assets/emoji4.png",
    "assets/emoji5.png",
    "assets/emoji6.png",
  ];

  @override
  void initState() {
    super.initState();
    // Call fetchProfile() on initialization
    Future.delayed(Duration.zero, () {
      Provider.of<EditProfileProvider>(context, listen: false).fetchProfile();
    });
    Provider.of<CategoriesProvider>(context, listen: false).fetchCategories();
  }
  Widget _buildCategoryCard(Category category) {
    return  GestureDetector(
        onTap: () {
          setState(() {
            selectedCategoryId = category.id;
          });
         // subCategoryProvider.fetchSubCategories(selectedCategoryId);
        },
        child: Container(
          width: 80, // Fixed width for consistent layout
          height: 140, // ✅ Fixed height to align all cards
          margin: EdgeInsets.symmetric(horizontal: 4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Center image + text
            children: [
              category.image.isNotEmpty
                  ? CircleAvatar(
                radius: 40,
                child: ClipOval(
                  child: Image.network(
                    "$sliderImageUrl${category.image}",
                    height: 70,
                    width: 70,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        Icon(Icons.broken_image, size: 22),
                  ),
                ),
              )
                  : Icon(Icons.image_not_supported, size: 30),

              // ✅ Text wrapped and center aligned, no overflow
              SizedBox(
                height: 30, // Fixed height for text area
                child: Center(
                  child: Text(
                    category.name,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: Colors.black),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }

  // Widget _buildCategoryCard(Category category) {
  //   return Container(
  //     margin: EdgeInsets.symmetric(horizontal: 2),
  //     child: Column(
  //       children: [
  //         category.image.isNotEmpty
  //             ? CircleAvatar(
  //           radius: 40,
  //           child: ClipOval(
  //             child: Image.network(
  //               "$sliderImageUrl${category.image}",
  //               height: 77,
  //               // Slightly larger to fill the CircleAvatar
  //               width: 77,
  //               fit: BoxFit.cover,
  //               errorBuilder:
  //                   (context, error, stackTrace) =>
  //                   Icon(Icons.broken_image, size: 22),
  //             ),
  //           ),
  //         ) : Icon(Icons.image_not_supported, size: 30),
  //         SizedBox(height: 5),
  //         Text(
  //           category.name.split(' ').join('\n'),
  //           textAlign: TextAlign.center,
  //           style: TextStyle(fontSize: 12, color: Colors.black),
  //         ),
  //
  //         Divider(
  //           height: 7,
  //           //thickness: 1, // Thickness badhane ke liye yeh use karo
  //           color: Colors.grey,
  //         ),
  //       ],
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    var screenWidth = MediaQuery.of(context).size.width;

    Provider.of<ProductProvider>(context, listen: false).fetchProducts();
    Provider.of<BrandProvider>(context, listen: false).fetchBrands();
    Provider.of<SliderProvider>(context, listen: false).fetchSliders();
    final provider = Provider.of<EditProfileProvider>(context);
    final profile = provider.profileData;
    final profileProvider = context.watch<ProfileUpdateProvider>();
    final categoryProvider = Provider.of<CategoriesProvider>(context);
    final subCategoryProvider = Provider.of<SubCategoriesProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: InkWell(
          onTap: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Profile_Screen()));
          },
          child: Row(
            children: [
              InkWell(
                onTap: () => _showImagePickerBottomSheet(context),
                child: CircleAvatar(
                  radius: 30,
                  backgroundImage: profileProvider.selectedImage != null
                      ? FileImage(profileProvider.selectedImage!)
                      : AssetImage("assets/Images/th.jpg") as ImageProvider,
                ),
              ),
              SizedBox(width: 10),
              //Api se code coin wala hai
              // Column(
              //   crossAxisAlignment: CrossAxisAlignment.start,
              //   children: [
              //     Text(
              //       "Sonu Kumar",
              //       style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              //     ),
              //     SizedBox(
              //       height: 200, // Specify a fixed height for the ListView
              //       child: ListView.builder(
              //         itemCount: Provider.of<ProductProvider>(context).products.length,
              //         itemBuilder: (context, index) {
              //           Product product = Provider.of<ProductProvider>(context).products[index]; // Access product here
              //
              //           // Check if product.coin is null or empty
              //           String coinText = (product.coin != null && product.coin.isNotEmpty) ? product.coin : '0';
              //
              //           return Padding(
              //             padding: EdgeInsets.symmetric(horizontal: 5),
              //             child: Text(
              //               "💰 Coins: $coinText",
              //               style: TextStyle(fontSize: 12, color: Colors.red),
              //             ),
              //           );
              //         },
              //       ),
              //     ),
              //   ],
              // )
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile['name'] ?? '',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 17),
                  ),
                  // Text(
                  //   profile['email'] ?? '',
                  //   style: const TextStyle(color: Colors.grey,fontWeight: FontWeight.bold, fontSize: 14),
                  // ),
                  Text("Online", style: TextStyle(color: Colors.blue, fontSize: 11)),
                ],
              ),
            ],
          ),
        ),
        actions: [
          // Icon(Icons.favorite_border),
          IconButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => WishlistScreen()
                  )
              );
            },
            icon: Icon(Icons.favorite_border, color: Colors.red),
          ),
          SizedBox(width: 10),
          // Icon(Icons.notifications_none),
          // SizedBox(width: 10),
          Stack(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => Cart_Screen()));
                },
                icon: Icon(Icons.shopping_cart),
                selectedIcon: Positioned(
                  right: 0,
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(6)),
                    constraints: BoxConstraints(minWidth: 12, minHeight: 12),
                    child: Text('0', style: TextStyle(color: Colors.white, fontSize: 8), textAlign: TextAlign.center),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 20),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            padding: EdgeInsets.all(7),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search by Product',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  onTap: () {
                    // Navigate to the next page on tap
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => SearchScreen()), // Navigate to SearchPage
                    );
                  },
                ),
                //auto silder image and show offer code
                Center(
                  child: Consumer<SliderProvider>(
                    builder: (context, sliderProvider, child) {
                      // if (sliderProvider.sliders.isEmpty) {
                      //   return CircularProgressIndicator();
                      // }
                      return CarouselSlider(
                        options: CarouselOptions(
                          autoPlay: true,
                          enlargeCenterPage: true,
                          autoPlayInterval: Duration(seconds: 4),
                          viewportFraction: 1,
                        ),
                        items: sliderProvider.sliders.map((slider) {
                          return Container(
                            width: screenWidth,
                            height: screenHeight * 0.2,
                            margin: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 10.0),
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: Offset(0, 4),
                                ),
                              ],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                "$sliderImageUrl${slider?.image}",
                                fit: BoxFit.cover,
                                width: screenWidth,
                                height: screenHeight * 0.2,
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return Container(
                                    color: Colors.grey[300],
                                    width: screenWidth,
                                    height: screenHeight * 0.2,
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        value: loadingProgress.expectedTotalBytes != null
                                            ? loadingProgress.cumulativeBytesLoaded / (loadingProgress.expectedTotalBytes!)
                                            : null,
                                      ),
                                    ),
                                  );
                                },
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: screenWidth,
                                    height: screenHeight * 0.2,
                                    color: Colors.red.shade100,
                                    child: Center(
                                      child: Text(
                                        'No Image',
                                        style: TextStyle(
                                          color: Colors.red,
                                          fontSize: screenWidth * 0.05,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                ),

                ///this code is category horgintal scrolling category ok
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: categoryProvider.categories.map((category) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Categories_Screen(categoryId: category.id),
                            ),
                          );
                        },
                        child: Container(
                          width: 80,
                          height: 140,
                          margin: EdgeInsets.symmetric(horizontal: 4),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              category.image.isNotEmpty
                                  ? CircleAvatar(
                                radius: 35,
                                child: ClipOval(
                                  child: Image.network(
                                    "$sliderImageUrl${category.image}",
                                    height: 70,
                                    width: 70,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) =>
                                        Icon(Icons.broken_image, size: 22),
                                  ),
                                ),
                              )
                                  : Icon(Icons.image_not_supported, size: 30),
                              SizedBox(height: 8),
                              SizedBox(
                                height: 30,
                                child: Center(
                                  child: Text(
                                    category.name,
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(fontSize: 12, color: Colors.black),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),


                // SingleChildScrollView(
                //   scrollDirection: Axis.horizontal,
                //   child: Row(
                //     children: categoryProvider.categories.map((category) {
                //       return _buildCategoryCard(category);
                //     }).toList(),
                //   ),
                // ),

                Divider(),
                // Product Grid in Vertical Scroll
                Consumer<ProductProvider>(
                  builder: (context, productProvider, child) {
                    if (productProvider.products.isEmpty) {
                      return Center(child: CircularProgressIndicator());
                    }
                    return GridView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 0,
                        mainAxisSpacing: 0,
                        childAspectRatio: 0.8,
                      ),
                      itemCount: productProvider.products.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            final clickedProduct = productProvider
                                .products[index];
                            print("ProductId is right id ${clickedProduct.id}");

                            if (clickedProduct.id != null &&
                                clickedProduct.id > 0) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      ProductDetail_Screen(
                                        productId: clickedProduct.id,
                                        fullGalleryUrls: imgList,
                                      ),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                      'Product data is not yet available.'),
                                ),
                              );
                            }
                          },
                          child: buildProductCard(
                              productProvider.products[index], context),
                        );
                      },
                    );
                  },
                )

                // Inside your Widget's build method
                // Consumer<ProductProvider>(
                //   builder: (context, productProvider, child) {
                //     if (productProvider.products.isEmpty) {
                //       return Center(child: CircularProgressIndicator());
                //     }
                //     return GridView.builder(
                //       physics: NeverScrollableScrollPhysics(),
                //       // Disable scrolling inside GridView
                //       shrinkWrap: true,
                //       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                //         crossAxisCount: 2,
                //         crossAxisSpacing: 0,
                //         mainAxisSpacing: 0,
                //         childAspectRatio: 0.8,
                //       ),
                //       itemCount: productProvider.products.length,
                //       itemBuilder: (context, index) {
                //         return InkWell(
                //           onTap: () {
                //             final clickedProduct = productProvider.products[index]; // clicked product
                //
                //             // Check if the clicked product has a valid 'id' (non-null and greater than 0)
                //             if (clickedProduct.id != null && clickedProduct.id > 0) {
                //               // Only navigate if the product id is valid
                //               Navigator.push(
                //                 context,
                //                 MaterialPageRoute(
                //                   builder: (context) => ProductDetails_Screen(productId: clickedProduct.id), // pass product ID
                //                 ),
                //               );
                //               print("SONU RAJ $clickedProduct");
                //             } else {
                //               // Show an error message or simply don't navigate
                //               ScaffoldMessenger.of(context).showSnackBar(
                //                 SnackBar(content: Text('Product data is not yet available.')),
                //               );
                //             }
                //           },
                //           child: buildProductCard(productProvider.products[index], context),
                //         );
                //       },
                //     );
                //   },
                // ),
              ],
            ),
          ),
        ]),
      ),
    );
  }
  // Widget _buildProductCard(ProductModel product, BuildContext context)
  Widget buildProductCard(ProductModel product, BuildContext context) {
    return Card(
      child: Container(
        height:300 ,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  child: product.featureImage != null &&
                      product.featureImage!.isNotEmpty
                      ? Image.network(
                    '$ImageBaseUrl${product.featureImage!}',
                    height: 100,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 100,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[400],
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(12),
                            topLeft: Radius.circular(12),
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
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(12),
                        topLeft: Radius.circular(12),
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
                // Favorite Icon positioned in the top-right corner
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    // Inside the buildProductCard method, update the onTap method for the favorite icon:
                    onTap: () async {
                      // Call the provider's toggleFavorite method and wait for the result
                      bool success = await Provider.of<FavoriteProvider>(
                          context, listen: false).toggleFavorite(product.id);

                      // Check if the favorite was successfully stored
                      if (success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Added to favorites!')),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text('Failed to add to favorites!')),
                        );
                      }
                    },
                    child: Consumer<FavoriteProvider>(
                      builder: (context, favoriteProvider, child) {
                        return Icon(
                          favoriteProvider.isFavorite(product.id)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          size: 24,
                          color: favoriteProvider.isFavorite(product.id)
                              ? Colors.red
                              : Colors.grey,
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 4),
            Container(
              padding: EdgeInsets.only(left: 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title?.toString() ?? 'No Title',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        '₹${product.amount}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      SizedBox(width: 5),
                      Text(
                        '₹${product.mrp}',
                        style: TextStyle(
                          fontSize: 12,
                          decoration: TextDecoration.lineThrough,
                          color: Colors.grey,
                        ),
                      ),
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
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  void _showImagePickerBottomSheet(BuildContext context) {
    final profileProvider = context.read<ProfileUpdateProvider>();
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return GridView.builder(
          padding: const EdgeInsets.all(12),
          shrinkWrap: true,
          itemCount: 6,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10),
          itemBuilder: (_, index) {
            final asset = emojiAssets[index];
            return GestureDetector(
              onTap: () {
                profileProvider.setSelectedImage(
                    File(asset)); // optional: copy from assets
                Navigator.pop(context);
              },
              child: CircleAvatar(
                backgroundImage: AssetImage(asset),
                radius: 30,
              ),
            );
          },
        );
      },
    );
  }
}
