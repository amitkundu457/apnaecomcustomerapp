import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:com.apnaecom/View/Home_Page/AddToCard/Cart_Screen.dart';
import 'package:com.apnaecom/View/Profile_Screen/Wishlist_Screen.dart';
import '../../../Controller/ProductsProvider/CategoryProvider/CategoryProvider.dart';
import '../../Apps_Logo/ImageUrl.dart';
import '../../Utils/DefaultColor.dart';
import 'CategoryProduct_Screen.dart';

class Categories_Screen extends StatefulWidget {

  final int? categoryId;
   const Categories_Screen({Key? key, this.categoryId}) : super(key: key);
  @override
  _Categories_ScreenState createState() => _Categories_ScreenState();
}

class _Categories_ScreenState extends State<Categories_Screen> {
  int selectedCategoryId = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final categoryProvider = Provider.of<CategoriesProvider>(context, listen: false);
      final subCategoryProvider = Provider.of<SubCategoriesProvider>(context, listen: false);

      ///ye code hai ki sub category id ke base par product ho
      /// to show hoga nahi to budefult i wala product show hoga ok
      // categoryProvider.fetchCategories().then((_) {
      //   if (categoryProvider.categories.isNotEmpty) {
      //     selectedCategoryId = categoryProvider.categories[0].id;
      //     subCategoryProvider.fetchSubCategories(selectedCategoryId);
      //   }
      // });
      print("product category id ${widget.categoryId}");
      if (widget.categoryId != null) {
        // ✅ Fetch by category ID
        subCategoryProvider.fetchSubCategories(widget.categoryId!);
        print(subCategoryProvider);
      } else {
        // ✅ Fetch all subcategories
        subCategoryProvider.fetchSubCategories(selectedCategoryId);
        print("hh");
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final categoryProvider = Provider.of<CategoriesProvider>(context, listen: false);
      final subCategoryProvider = Provider.of<SubCategoriesProvider>(context, listen: false);

      await categoryProvider.fetchCategories();

      if (categoryProvider.categories.isNotEmpty) {
        selectedCategoryId = categoryProvider.categories[0].id;

        if (widget.categoryId != null) {
          // ✅ Just fetch subcategories of passed categoryId
          await subCategoryProvider.fetchSubCategories(widget.categoryId!);
          selectedCategoryId = widget.categoryId!;
        } else {
          // ✅ Else show default category's subcategories
          await subCategoryProvider.fetchSubCategories(selectedCategoryId);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final categoryProvider = Provider.of<CategoriesProvider>(context);
    final subCategoryProvider = Provider.of<SubCategoriesProvider>(context);
    final widthSize = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
       // leading: BackButton(color: Colors.white,),
        backgroundColor: DefaultColor.mainColor,
        foregroundColor: Colors.white,
        title: Text("CATEGORIES",),
        actions: [
          IconButton(
              icon: Icon(Icons.favorite_border,),
              onPressed: () {
                //Navigator.push(context, MaterialPageRoute(builder: (context)=>WishlistScreen(initialTabIndex: 0,)));
                Navigator.push(context, MaterialPageRoute(builder: (context)=>WishlistScreen()));
              }),
          Stack(
            children: [
              IconButton(
                  icon: Icon(Icons.shopping_cart_outlined,),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Cart_Screen()));

                  }),
              // Positioned(
              //   right: 8,
              //   top: 8,
              //   child: CircleAvatar(
              //     radius: 8,
              //     backgroundColor: Colors.pink,
              //     child: Text('3',
              //         style: TextStyle(fontSize: 12, color: Colors.white)),
              //   ),
              // ),
            ],
          ),
        ],
      ),
      body: categoryProvider.isLoading
          ? Center(child: CircularProgressIndicator())
          : Row(
              children: [
                Container(
                  width: 90,
                  color: Colors.grey[200],
                  child: ListView.builder(
                    itemCount: categoryProvider.categories.length,
                    itemBuilder: (context, index) {
                      final category = categoryProvider.categories[index];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedCategoryId = category.id;
                          });
                          subCategoryProvider.fetchSubCategories(selectedCategoryId);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Column(
                            children: [
                              category.image.isNotEmpty
                                  ? CircleAvatar(
                                      radius: 22,
                                      backgroundColor: Colors.grey[300],
                                      child: ClipOval(
                                        child: Image.network(
                                          "$sliderImageUrl${category.image}",
                                          height: 44,
                                          // Slightly larger to fill the CircleAvatar
                                          width: 44,
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  Icon(Icons.broken_image,
                                                      size: 22),
                                        ),
                                      ),
                                    )
                                  : Icon(Icons.image_not_supported, size: 30),
                              SizedBox(height: 5),
                              Text(
                                category.name,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 12, color: Colors.black),
                              ),
                              Divider(
                                height: 7,
                                //thickness: 1, // Thickness badhane ke liye yeh use karo
                                color: Colors.grey,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Expanded(
                  child: subCategoryProvider.isLoading
                      ? Center(child: CircularProgressIndicator())
                      : subCategoryProvider.subcategories.isEmpty
                          ? Center(child: Text("No Subcategories Found"))
                          : Padding(
                              padding: const EdgeInsets.only(left: 7.0),
                              child: GridView.builder(
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 2,
                                  mainAxisSpacing: 2,
                                  childAspectRatio: 0.9,
                                ),
                                itemCount:
                                    subCategoryProvider.subcategories.length,
                                itemBuilder: (context, index) {
                                  final sub =
                                      subCategoryProvider.subcategories[index];
                                  final imageUrl = sub.image ?? '';
                                  return InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              CategorysProduct_Screen(
                                                  subCategoryId: sub.id
                                              ), // your subcategory ID
                                        ),
                                      );
                                    },
                                    child: Card(
                                      elevation: 7,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: widthSize,
                                            height: 100,
                                            decoration: BoxDecoration(
                                                color: Colors.grey[200],
                                                borderRadius:
                                                    BorderRadius.circular(7),
                                            ),
                                            child: imageUrl.isNotEmpty
                                                ? Image.network(
                                                    "$sliderImageUrl${imageUrl}",
                                                    fit: BoxFit.cover,
                                                    errorBuilder: (context,
                                                        error, stackTrace) {
                                                      return Container(
                                                        color: Colors.red,
                                                        child: Center(
                                                          child: Text(
                                                              'No Image',
                                                              style: TextStyle(
                                                                color: Colors
                                                                    .white,
                                                              )),
                                                        ),
                                                      );
                                                    },
                                                  )
                                                : Container(
                                                    decoration: BoxDecoration(
                                                        color: Colors.red,
                                                        borderRadius:
                                                            BorderRadius.only(
                                                          topRight:
                                                              Radius.circular(
                                                                  7),
                                                          topLeft:
                                                              Radius.circular(
                                                                  7),
                                                        ),
                                                    ),
                                                    child: Center(
                                                      child: Text('No Image',
                                                          style: TextStyle(
                                                              color: Colors.white
                                                          )
                                                      ),
                                                    ),
                                                  ),
                                          ),
                                          SizedBox(height: 5),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                left: 7.0),
                                            child: Text(
                                              sub.name,
                                              style: TextStyle(fontSize: 13),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                )
              ],
            ),
    );
  }
}
