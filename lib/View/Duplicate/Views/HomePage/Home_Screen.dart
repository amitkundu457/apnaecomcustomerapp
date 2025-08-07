// import 'package:flutter/material.dart';
//
// class Home_Screen extends StatefulWidget {
//   @override
//   _Home_ScreenState createState() => _Home_ScreenState();
// }
//
// class _Home_ScreenState extends State<Home_Screen> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHight= MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       backgroundColor: Colors.orangeAccent.shade100,
//       appBar: AppBar(
//         backgroundColor: Colors.orangeAccent.shade100,
//         elevation: 0,
//         title: Row(
//           children: [
//             Icon(Icons.location_on, color: Colors.black),
//             SizedBox(width: 8),
//             Expanded(
//               child: Text(
//                 'Avenida Doutor Lourenço Peixinho, 352',
//                 style: TextStyle(color: Colors.black),
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//           ],
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // Search Bar
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: TextField(
//                 decoration: InputDecoration(
//                   filled: true,
//                   fillColor: Colors.white,
//                   hintText: 'What can we get you?',
//                   prefixIcon: Icon(Icons.search, color: Colors.orange),
//                   contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(30),
//                     borderSide: BorderSide.none,
//                   ),
//                 ),
//               ),
//             ),
//
//             // Circular Icon Layout
//             Container(
//               height: 390, // Adjust height for the icon layout
//               child: Stack(
//                 alignment: Alignment.center,
//                 children: [
//                   // Center icon
//                   buildCircularIcon('Food', 'https://via.placeholder.com/50', 0, 0),
//                   // Top row
//                   buildCircularIcon('Women\'s Day', 'https://via.placeholder.com/50', -screenWidth * 0.30, -screenWidth * 0.25),
//                   buildCircularIcon('H3', 'https://via.placeholder.com/50', 0, -screenWidth * 0.40),
//                   buildCircularIcon('Package Delivery', 'https://via.placeholder.com/50', screenWidth * 0.30, -screenWidth * 0.30),
//                   // Bottom row
//                   buildCircularIcon('Brasa Rio', 'https://via.placeholder.com/50', -screenWidth * 0.30, screenWidth * 0.30),
//                   buildCircularIcon('Groceries', 'https://via.placeholder.com/50', 0, screenWidth * 0.40),
//                   buildCircularIcon('Pharmacy & Beauty', 'https://via.placeholder.com/50', screenWidth * 0.30, screenWidth * 0.30),
//
//                   // Side icon
//                   buildCircularIcon('Shops', 'https://via.placeholder.com/50', screenWidth * 0.4,0),
//                   buildCircularIcon('Shops', 'https://via.placeholder.com/50', screenWidth * 0.4, 0),
//                 ],
//               ),
//             ),
//
//             SizedBox(height: 17,),
//             // Banner Section (Ad)
//             Container(
//               color: Colors.white,
//               width: double.infinity,
//               child: Column(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Text(
//                       'Got a special someone?',
//                       style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                     ),
//                   ),
//                   Image.network(
//                     'https://via.placeholder.com/300x150', // Replace with your image asset
//                     width: screenWidth * 0.9,
//                     height: 150,
//                     fit: BoxFit.cover,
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
//   Widget buildCircularIcon(String label, String imagePath, double offsetX, double offsetY) {
//     return Positioned(
//       left: MediaQuery.of(context).size.width / 2 + offsetX - 40,
//       top: MediaQuery.of(context).size.width / 2 + offsetY - 40,
//       child: Column(
//         children: [
//           CircleAvatar(
//             radius: 50,
//             backgroundColor: Colors.white,
//             child: Image.network(
//               imagePath,
//               width: 50,
//               height: 50,
//               fit: BoxFit.contain,
//             ),
//           ),
//           SizedBox(height: 8),
//           Text(
//             label,
//             textAlign: TextAlign.center,
//             style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//     );
//   }
// }
