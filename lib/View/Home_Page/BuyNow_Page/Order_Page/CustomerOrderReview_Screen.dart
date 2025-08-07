// import 'package:flutter/material.dart';
//
// class CustomerReview_Screen extends StatefulWidget {
//   @override
//   State<CustomerReview_Screen> createState() => _CustomerReview_ScreenState();
// }
//
// class _CustomerReview_ScreenState extends State<CustomerReview_Screen> {
//   int _selectedRating = 0; // Variable to store the selected rating
//
//
//   @override
//   Widget build(BuildContext context) {
//     var screenWidth = MediaQuery.of(context).size.width;
//     var screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         leading: Icon(Icons.arrow_back),
//         title: TextField(
//           decoration: InputDecoration(
//             hintText: 'Search or ask a question...',
//             border: InputBorder.none,
//             suffixIcon: Icon(Icons.camera_alt),
//           ),
//         ),
//         actions: [
//           Icon(Icons.qr_code_scanner),
//         ],
//         backgroundColor: Colors.teal[100],
//       ),
//       body: Container(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(height: screenHeight * 0.03),
//               Row(
//                 children: [
//                   Image.asset('assets/Images/6jojl_1200.jpg', height: screenHeight * 0.05),
//                   SizedBox(width: 10),
//                   Text(
//                     'How was the item?',
//                     style: TextStyle(
//                       fontSize: screenWidth * 0.05,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: screenHeight * 0.02),
//               Row(
//                 children: List.generate(5, (index) {
//                   return GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         _selectedRating =
//                             index + 1; // Set rating when star is clicked
//                       });
//                     },
//                     child: Icon(
//                       index < _selectedRating
//                           ? Icons.star
//                           : Icons.star_border,
//                       color: Colors.orange,
//                       size: screenWidth * 0.09,
//                     ),
//                   );
//                 }),
//               ),
//               SizedBox(height: screenHeight * 0.01),
//               Align(
//                 alignment: Alignment.topRight,
//                 child: TextButton(
//                   onPressed: () {},
//                   child: Text('Clear'),
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.02),
//               Text(
//                 'Write a review',
//                 style: TextStyle(
//                   fontSize: screenWidth * 0.045,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.01),
//               Container(
//                 width: double.infinity,
//                 height: screenHeight * 0.1,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.blue, width: 2),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: TextField(
//                     maxLines: null,
//                     decoration: InputDecoration(
//                       hintText: 'What should other customers know?',
//                       border: InputBorder.none,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.02),
//               //ye code video our Image ka ui code hao ok
//               // Container(
//               //   padding: EdgeInsets.all(screenWidth * 0.03),
//               //   color: Colors.teal[50],
//               //   child: Row(
//               //     children: [
//               //       Icon(Icons.camera_alt),
//               //       SizedBox(width: screenWidth * 0.03),
//               //       Text('Share a video or photo'),
//               //     ],
//               //   ),
//               // ),
//               // SizedBox(height: screenHeight * 0.01),
//               // Text(
//               //   'Your video could be the first. Imagine that...',
//               //   style: TextStyle(color: Colors.grey),
//               // ),
//               SizedBox(height: screenHeight * 0.04),
//               Text(
//                 'Title your review (required)',
//                 style: TextStyle(
//                   fontSize: screenWidth * 0.045,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.01),
//               Container(
//                 width: double.infinity,
//                 height: screenHeight * 0.07,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: TextField(
//                     maxLines: 1,
//                     decoration: InputDecoration(
//                       hintText: "What's most important to know?",
//                       border: InputBorder.none,
//                     ),
//                   ),
//                 ),
//               ),
//               Spacer(),
//               SizedBox(
//                 width: double.infinity,
//                 height: screenHeight * 0.07,
//                 child: ElevatedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.yellow[700],
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30),
//                     ),
//                   ),
//                   child: Text(
//                     'Submit',
//                     style: TextStyle(color: Colors.black),
//                   ),
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.03),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../Controller/ProductsProvider/ReviewsProvider/ReviewProvider.dart';
import '../../../Apps_Logo/ImageUrl.dart';

class CustomerReview_Screen extends StatefulWidget {
  final int productId;
  final   imageUrl;

  CustomerReview_Screen({required this.productId, required this.imageUrl});

  @override
  State<CustomerReview_Screen> createState() => _CustomerReview_ScreenState();
}

class _CustomerReview_ScreenState extends State<CustomerReview_Screen> {
  int _selectedRating = 0;
  TextEditingController _reviewController = TextEditingController();
  TextEditingController _titleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var screenWidth = MediaQuery.of(context).size.width;
    var screenHeight = MediaQuery.of(context).size.height;
    final reviewProvider = Provider.of<ReviewProvider>(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text("Review"),
        backgroundColor: Colors.teal[100],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: screenHeight * 0.03),
              // Row(
              //   children: [
              //     Image.asset('assets/Images/6jojl_1200.jpg',
              //         height: screenHeight * 0.05),
              //     SizedBox(width: 10),
              //     Text(
              //       'How was the item?',
              //       style: TextStyle(
              //         fontSize: screenWidth * 0.05,
              //         fontWeight: FontWeight.bold,
              //       ),
              //     ),
              //   ],
              // ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.all(
                        Radius.circular(7)
                    ),
                    child: widget.imageUrl?.productImage != null &&
                        widget.imageUrl!.productImage.isNotEmpty
                        ? Image.network(
                      '$ImageBaseUrl${widget.imageUrl.productImage}',
                      height: 70,
                      width: 70,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 70,
                          width: 70,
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
                      height: 70,
                      width: 70,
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
                  SizedBox(width: screenWidth * 0.03),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'OrderId #${widget.productId}',
                          style: TextStyle(
                            fontSize: screenWidth * 0.045,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    Text('How was the item?',
                            style: TextStyle(
                              fontSize: screenWidth * 0.05,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.02),
              Row(
                children: List.generate(5, (index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedRating = index + 1;
                      });
                    },
                    child: Icon(
                      index < _selectedRating ? Icons.star : Icons.star_border,
                      color: Colors.orange,
                      size: screenWidth * 0.09,
                    ),
                  );
                }),
              ),
              SizedBox(height: screenHeight * 0.01),
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      _selectedRating = 0;
                      _reviewController.clear();
                    });
                  },
                  child: Text('Clear'),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
              Text(
                'Write a review',
                style: TextStyle(
                  fontSize: screenWidth * 0.045,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Container(
                width: double.infinity,
                height: screenHeight * 0.1,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue, width: 2),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: _reviewController,
                    maxLines: null,
                    decoration: InputDecoration(
                      hintText: 'What should other customers know?',
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
              Text(
                'Title your review (required)',
                style: TextStyle(
                  fontSize: screenWidth * 0.045,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Container(
                width: double.infinity,
                height: screenHeight * 0.07,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: _titleController,
                    maxLines: 1,
                    decoration: InputDecoration(
                      hintText: "What's most important to know?",
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
              SizedBox(
                width: double.infinity,
                height: screenHeight * 0.07,
                child: ElevatedButton(
                  onPressed: reviewProvider.isLoading
                      ? null
                      : () async {
                          try {
                            await reviewProvider.submitRating(
                              widget.productId,
                              _selectedRating,
                              _reviewController.text,
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Review submitted successfully'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Failed to submit review: $e'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow[700],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: reviewProvider.isLoading
                      ? CircularProgressIndicator(color: Colors.black)
                      : Text(
                          'Submit',
                          style: TextStyle(color: Colors.black),
                        ),
                ),
              ),
              SizedBox(height: screenHeight * 0.03),
            ],
          ),
        ),
      ),
    );
  }
}
