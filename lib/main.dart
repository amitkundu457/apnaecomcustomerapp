// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:com.apnaecom/Controller/Customer_Provider/AddressProvider.dart';
// import 'package:com.apnaecom/Controller/LoginAndRegister_Page/LoginProvider.dart';
// import 'package:com.apnaecom/Controller/LoginAndRegister_Page/RegisterProvider.dart';
// import 'package:com.apnaecom/Controller/ProductsProvider/BuyNowProvider/OrderProvider.dart';
// import 'package:com.apnaecom/Controller/ProductsProvider/BuyNowProvider/OrderTrakingProvider.dart';
//  import 'Controller/LoginAndRegister_Page/SplaceProvider.dart';
// import 'Controller/ProductsProvider/AddToCardProvider/AddToCartProviderGet.dart';
// import 'Controller/ProductsProvider/AddToCardProvider/AddToCartProvider.dart';
// import 'Controller/ProductsProvider/BrandProvider/BrandsProviderAPi.dart';
// import 'Controller/ProductsProvider/ProductDetails/productDetailsProvider.dart';
// import 'Controller/ProductsProvider/ProductProvider/CategoryProvider.dart';
// import 'Controller/ProductsProvider/ProductProvider/ProductProvider.dart';
// import 'Controller/ProductsProvider/ProductProvider/SliderProvider.dart';
//  import 'View/Home_Page/Home_Page.dart';
// import 'View/LoginAndRegister_Page/Splace_Screen.dart';
//
// void main() {
//   runApp(
//     MultiProvider(
//       providers: [
//        // Authencation provider
//         ChangeNotifierProvider(create: (_) => SplaceProvider()),
//         ChangeNotifierProvider(create: (_) => RegisterProvider()),
//         ChangeNotifierProvider(create: (_) => LoginProvider()),
//         //ProductProvider
//         ChangeNotifierProvider(create: (_) => ProductProvider()),
//         ChangeNotifierProvider(create: (_) => SliderProvider()),
//         ChangeNotifierProvider(create: (_) => ProductDetailsProvider()),
//         ChangeNotifierProvider(create: (_) => AddToCartProviderPost()),
//         ChangeNotifierProvider(create: (_) => CartProviderGet()),
//         ChangeNotifierProvider(create: (_) => BrandProvider()),
//         ChangeNotifierProvider(create: (_) => CategoriesProvider()),
//
//         //Customer Address
//         ChangeNotifierProvider(create: (_) => AddressProvider()),
//
//         //OrderProvider
//         ChangeNotifierProvider(create: (_) => OrderProvider()),
//         ChangeNotifierProvider(create: (_) => OrderTrackingProvider()),
//         ChangeNotifierProvider(create: (_) => Purchase00Provider()),
//       ],
//       child: MyApp(),
//     ),
//   );
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       // home: OrderSummary_Screen(),
//        //home: SplashScreen(),
//        home: Home_Screen(),
//       debugShowCheckedModeBanner: false,
//       showPerformanceOverlay: false, // Enable performance overlay
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:com.apnaecom/Controller/AuthencationProvider/ForgetPasswordProvider.dart';
import 'package:com.apnaecom/Controller/ProductsProvider/BuyNowProvider/OrderProvider.dart';
import 'package:com.apnaecom/Controller/ProductsProvider/BuyNowProvider/OrderTrakingProvider.dart';
import 'package:com.apnaecom/Controller/ProductsProvider/ProductSearchingProvider/ProductSearchProvider.dart';
import 'package:com.apnaecom/Controller/ProfileProvider/PrivacyPolicyProvider.dart';
import 'Controller/AuthencationProvider/LoginProvider.dart';
import 'Controller/AuthencationProvider/RegisterProvider.dart';
import 'Controller/AuthencationProvider/SplaceProvider.dart';
import 'Controller/Customer_Provider/AddressProvider/FetchAddressProvider.dart';
import 'Controller/Customer_Provider/AddressProvider/UpdateAddressProvider.dart';
import 'Controller/Customer_Provider/HelpSportProvider/CallSportProvider.dart';
import 'Controller/ProductsProvider/AddToCardProvider/AddToCartProvider.dart';
import 'Controller/ProductsProvider/BrandProvider/BrandsProviderAPi.dart';
import 'Controller/ProductsProvider/BuyNowProvider/PaymentGateway_Provider/PaymentGatewayProvider.dart';
import 'Controller/ProductsProvider/BuyNowProvider/PlaceOrderProvider.dart';
import 'Controller/ProductsProvider/CategoryProvider/CategoryProductProvider.dart';
import 'Controller/ProductsProvider/CategoryProvider/CategoryProvider.dart';
import 'Controller/ProductsProvider/ProductDetails/productDetailsProvider.dart';
import 'Controller/ProductsProvider/ProductProvider/ProductProvider.dart';
import 'Controller/ProductsProvider/ProductProvider/SliderProvider.dart';
import 'Controller/ProductsProvider/ReviewsProvider/ReviewProvider.dart';
import 'Controller/ProductsProvider/WishlistProvider/FavoriteProvider.dart';
import 'Controller/ProfileProvider/EditProfileProvider.dart';
import 'Controller/ReturnProvider/ReturnProvider.dart';
import 'Controller/ReturnProvider/ReturnReasonProvider.dart';
import 'Controller/Customer_Provider/AddressProvider/InsertAddressProvider.dart';
import 'View/Authencation_Page/Splace_Screen/Splace_Screen.dart';
import 'View/Home_Page/AddToCard/Cart_Screen.dart';
import 'View/Home_Page/BuyNow_Page/Order_Page/OrderTraking_Screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        // Authencation provider
        ChangeNotifierProvider(create: (_) => SplaceProvider()),
        ChangeNotifierProvider(create: (_) => RegisterProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => ForgotPasswordProvider()),
        //ProductProvider
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => SliderProvider()),
        ChangeNotifierProvider(create: (_) => SearchProvider()),
        ChangeNotifierProvider(create: (_) => ProductDetailsProvider()),
        ChangeNotifierProvider(create: (_) => AddToCartProvider()),
        ChangeNotifierProvider(create: (_) => CartProviderGet()),
        ChangeNotifierProvider(create: (_) => BrandProvider()),
        ChangeNotifierProvider(create: (_) => CategoriesProvider()),
        ChangeNotifierProvider(create: (_) => SubCategoriesProvider()),
        ChangeNotifierProvider(create: (_) => CategoryProductProvider()),
        //Customer Address
        ChangeNotifierProvider(create: (_) => AddressProvider()),
        ChangeNotifierProvider(create: (_) => InsertAddressProvider()),
        ChangeNotifierProvider(create: (_) => EditAddressProvider()),
        ChangeNotifierProvider(create: (_) => CallSupportProvider()),
        ChangeNotifierProvider(create: (_) => MyApiProvider()),

        //OrderProvider
        ChangeNotifierProvider(create: (_) => OrderProvider()),
        ChangeNotifierProvider(create: (_) => TrackingProvider()) ,
        ChangeNotifierProvider(create: (_) => OrderTrackingAddressProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
        ChangeNotifierProvider(create: (_) => Purchase00Provider()),
        ChangeNotifierProvider(create: (_) => ReviewProvider()),
        ChangeNotifierProvider(create: (_) => PurchasesProvider()),
        ChangeNotifierProvider(create: (_) => MyOrderProvider()),
        //Add To Cart
       // ChangeNotifierProvider(create: (_) => CartSummaryProvider()),
        //Return Reasion
        ChangeNotifierProvider(create: (_) => ReturnReasonProvider()),
        ChangeNotifierProvider(create: (_) => ReturnProvider()),
        //profile
        ChangeNotifierProvider(create: (_) => EditProfileProvider()),
        ChangeNotifierProvider(create: (_) => ProfileUpdateProvider()),
        ChangeNotifierProvider(create: (_) => PrivacypolicyProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
       //home: Register_Screen(),
       home: SplashScreen(),
      //home: Home_Screen(),
      debugShowCheckedModeBanner: false,
      showPerformanceOverlay: false, // Enable performance overlay
    );
  }
}
