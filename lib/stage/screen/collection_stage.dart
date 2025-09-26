import 'package:flutter/material.dart';
import 'package:guava_app/stage/screen/sell_stage.dart';

class CollectionStage extends StatelessWidget {
  const CollectionStage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background gradient
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green.shade50, Colors.green.shade200],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.green.shade400, Colors.green.shade700],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      '🍐 সংগ্রহ ধাপ',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Card with image + overlay caption
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 8,
                  clipBehavior: Clip.hardEdge,
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Image.asset(
                        'assets/images/guavacollection.jpg',
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                        ),
                        child: const Text(
                          'বাগান থেকে সংগ্রহ করা পেয়ারা',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Description Box
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.green.shade100, Colors.green.shade200],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        offset: Offset(2, 3),
                      ),
                    ],
                  ),
                  child: const Text(
                    'ফল সাবধানে কেটে সংগ্রহ করুন। সঠিক সময়ে ফল সংগ্রহ করলে গুণগত মান ভালো থাকে এবং বাজারে ভালো দাম পাওয়া যায়।',
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.4,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ),

                const SizedBox(height: 30),

                // Next Stage Button
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder:
                              (context)=>const SellStage()));
                    },
                    child: const Text('পরবর্তী ধাপ'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//  import 'package:flutter/material.dart';
//
//  class CollectionStage extends StatelessWidget {
//    const CollectionStage({super.key});
//
//    @override
//    Widget build(BuildContext context) {
//    return Scaffold(
//        // Background gradient
//         body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//              colors: [Colors.green.shade50, Colors.green.shade200],
//              begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//            ),
//        ),
//         child: SingleChildScrollView(
//           child: Padding(
// //             padding: const EdgeInsets.all(16),
// //             child: Column(
// //               children: [
// //                 // Header
// //                 Container(
// //                   width: double.infinity,
// //                   padding: const EdgeInsets.symmetric(vertical: 16),
// //                   decoration: BoxDecoration(
// //                     gradient: LinearGradient(
// //                       colors: [Colors.green.shade400, Colors.green.shade700],
// //                       begin: Alignment.topLeft,
// //                       end: Alignment.bottomRight,
// //                     ),
// //                     borderRadius: BorderRadius.circular(12),
// //                   ),
// //                   child: const Center(
// //                     child: Text(
// //                       '🍐 সংগ্রহ ধাপ',
// //                       style: TextStyle(
// //                         fontSize: 20,
// //                         fontWeight: FontWeight.bold,
// //                         color: Colors.white,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //
// //                 const SizedBox(height: 20),
// //
// //                 // Card with image + overlay caption
// //                 Card(
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(16),
// //                   ),
// //                   elevation: 8,
// //                   clipBehavior: Clip.hardEdge,
// //                   child: Stack(
// //                     alignment: Alignment.bottomCenter,
// //                     children: [
// //                       Image.asset(
// //                         'assets/images/guavacollection.jpg',
// //                         height: 220,
// //                         width: double.infinity,
// //                         fit: BoxFit.cover,
// //                       ),
// //                       Container(
// //                         width: double.infinity,
// //                         padding: const EdgeInsets.symmetric(vertical: 6),
// //                         decoration: BoxDecoration(
// //                           color: Colors.black.withOpacity(0.5),
// //                         ),
// //                         child: const Text(
// //                           'বাগান থেকে সংগ্রহ করা পেয়ারা',
// //                           style: TextStyle(
// //                             fontSize: 16,
// //                             color: Colors.white,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                           textAlign: TextAlign.center,
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //
// //                 const SizedBox(height: 20),
// //
// //                 // Description Box
// //                 Container(
// //                   padding: const EdgeInsets.all(16),
// //                   decoration: BoxDecoration(
// //                     gradient: LinearGradient(
// //                       colors: [Colors.green.shade100, Colors.green.shade200],
// //                       begin: Alignment.topLeft,
// //                       end: Alignment.bottomRight,
// //                     ),
// //                     borderRadius: BorderRadius.circular(12),
// //                     boxShadow: const [
// //                       BoxShadow(
// //                         color: Colors.black26,
// //                         blurRadius: 6,
// //                         offset: Offset(2, 3),
// //                       ),
// //                     ],
// //                   ),
// //                   child: const Text(
// //                     'ফল সাবধানে কেটে সংগ্রহ করুন। সঠিক সময়ে ফল সংগ্রহ করলে গুণগত মান ভালো থাকে এবং বাজারে ভালো দাম পাওয়া যায়।',
// //                     style: TextStyle(
// //                       fontSize: 16,
// //                       height: 1.4,
// //                       color: Colors.black87,
// //                     ),
// //                     textAlign: TextAlign.justify,
// //                   ),
// //                 ),
// //
// //                 const SizedBox(height: 30),
// //
// //                 // Next Stage Button
// //                 Center(
// //                   child: ElevatedButton(
// //                     onPressed: () {
// //                       // Navigate to next stage
// //                       Navigator.pushNamed(context, 'consume_stage');
// //                     },
// //                     child: const Text('পরবর্তী ধাপ'),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // //
// // // // import 'package:flutter/material.dart';
// // // //
// // // // class CollectionStage extends StatelessWidget {
// // // //   const CollectionStage({super.key});
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       appBar: AppBar(
// // // //         title: const Text('সংগ্রহ'),
// // // //         flexibleSpace: Container(
// // // //           decoration: BoxDecoration(
// // // //             gradient: LinearGradient(
// // // //               colors: [Colors.green.shade200, Colors.green.shade700],
// // // //               begin: Alignment.topLeft,
// // // //               end: Alignment.bottomRight,
// // // //             ),
// // // //           ),
// // // //         ),
// // // //       ),
// // // //       body: Container(
// // // //         width: double.infinity,
// // // //         height: double.infinity,
// // // //         decoration: BoxDecoration(
// // // //           gradient: LinearGradient(
// // // //             colors: [Colors.green.shade100, Colors.green.shade400],
// // // //             begin: Alignment.topCenter,
// // // //             end: Alignment.bottomCenter,
// // // //           ),
// // // //         ),
// // // //         child: SingleChildScrollView(
// // // //           padding: const EdgeInsets.all(16),
// // // //           child: Column(
// // // //             crossAxisAlignment: CrossAxisAlignment.stretch,
// // // //             children: [
// // // //               // Collection Icon
// // // //               Icon(
// // // //                 Icons.shopping_bag,
// // // //                 size: 120,
// // // //                 color: Colors.green.shade800,
// // // //               ),
// // // //               const SizedBox(height: 20),
// // // //               const Center(
// // // //                 child: Text(
// // // //                   'ফল সাবধানে কেটে সংগ্রহ করুন।',
// // // //                   style: TextStyle(
// // // //                     fontSize: 18,
// // // //                     color: Colors.black87,
// // // //                     shadows: [
// // // //                       Shadow(
// // // //                         color: Colors.black45,
// // // //                         offset: Offset(1, 1),
// // // //                         blurRadius: 2,
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //                   textAlign: TextAlign.justify,
// // // //                 ),
// // // //               ),
// // // //               const SizedBox(height: 20),
// // // //
// // // //               // Divider
// // // //               const Divider(
// // // //                 color: Colors.green,
// // // //                 thickness: 2,
// // // //               ),
// // // //               const SizedBox(height: 20),
// // // //
// // // //               // Full width collection image with slim caption overlay
// // // //               Stack(
// // // //                 children: [
// // // //                   ClipRRect(
// // // //                     borderRadius: BorderRadius.circular(12),
// // // //                     child: Image.asset(
// // // //                       'assets/images/guavacollection.jpg',
// // // //                       height: 180,
// // // //                       width: double.infinity,
// // // //                       fit: BoxFit.cover,
// // // //                     ),
// // // //                   ),
// // // //                   Positioned(
// // // //                     bottom: 0,
// // // //                     left: 0,
// // // //                     right: 0,
// // // //                     child: Container(
// // // //                       color: Colors.green.withOpacity(0.6),
// // // //                       padding: const EdgeInsets.symmetric(vertical: 8),
// // // //                       child: const Text(
// // // //                         'বাগান থেকে সংগ্রহ করা পেয়ারা',
// // // //                         style: TextStyle(
// // // //                           fontSize: 16,
// // // //                           fontWeight: FontWeight.bold,
// // // //                           color: Colors.white,
// // // //                         ),
// // // //                         textAlign: TextAlign.center,
// // // //                       ),
// // // //                     ),
// // // //                   ),
// // // //                 ],
// // // //               ),
// // // //               const SizedBox(height: 20),
// // // //
// // // //               // Only Next Button (Audio button removed)
// // // //               Center(
// // // //                 child: ElevatedButton(
// // // //                   onPressed: () {
// // // //                     // Navigate to next stage
// // // //                     Navigator.pushNamed(context, 'consume_stage');
// // // //                   },
// // // //                   child: const Text('পরবর্তী ধাপ'),
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }
// // // //
// // // //
// // // //
// // // //
// // // // // import 'package:flutter/material.dart';
// // // // // import '../helpers/audio_helper.dart';
// // // // //
// // // // // class CollectionStage extends StatelessWidget {
// // // // //   const CollectionStage({super.key});
// // // // //
// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return Scaffold(
// // // // //       appBar: AppBar(
// // // // //         title: const Text('সংগ্রহ'),
// // // // //         flexibleSpace: Container(
// // // // //           decoration: BoxDecoration(
// // // // //             gradient: LinearGradient(
// // // // //               colors: [Colors.green.shade200, Colors.green.shade700],
// // // // //               begin: Alignment.topLeft,
// // // // //               end: Alignment.bottomRight,
// // // // //             ),
// // // // //           ),
// // // // //         ),
// // // // //       ),
// // // // //       body: Container(
// // // // //         width: double.infinity,
// // // // //         height: double.infinity,
// // // // //         decoration: BoxDecoration(
// // // // //           gradient: LinearGradient(
// // // // //             colors: [Colors.green.shade100, Colors.green.shade400],
// // // // //             begin: Alignment.topCenter,
// // // // //             end: Alignment.bottomCenter,
// // // // //           ),
// // // // //         ),
// // // // //         child: SingleChildScrollView(
// // // // //           padding: const EdgeInsets.all(16),
// // // // //           child: Column(
// // // // //             crossAxisAlignment: CrossAxisAlignment.stretch,
// // // // //             children: [
// // // // //               // Collection Icon
// // // // //               Icon(
// // // // //                 Icons.shopping_bag,
// // // // //                 size: 120,
// // // // //                 color: Colors.green.shade800,
// // // // //               ),
// // // // //               const SizedBox(height: 20),
// // // // //               const Center(
// // // // //                 child: Text(
// // // // //                   'ফল সাবধানে কেটে সংগ্রহ করুন।',
// // // // //                   style: TextStyle(
// // // // //                     fontSize: 18,
// // // // //                     color: Colors.black87,
// // // // //                     shadows: [
// // // // //                       Shadow(
// // // // //                         color: Colors.black45,
// // // // //                         offset: Offset(1, 1),
// // // // //                         blurRadius: 2,
// // // // //                       ),
// // // // //                     ],
// // // // //                   ),
// // // // //                   textAlign: TextAlign.justify,
// // // // //                 ),
// // // // //               ),
// // // // //               const SizedBox(height: 20),
// // // // //
// // // // //               // Divider
// // // // //               const Divider(
// // // // //                 color: Colors.green,
// // // // //                 thickness: 2,
// // // // //               ),
// // // // //               const SizedBox(height: 20),
// // // // //
// // // // //               // Full width collection image with slim caption overlay
// // // // //               Stack(
// // // // //                 children: [
// // // // //                   ClipRRect(
// // // // //                     borderRadius: BorderRadius.circular(12),
// // // // //                     child: Image.asset(
// // // // //                       'assets/images/guavacollection.jpg',
// // // // //                       height: 180,
// // // // //                       width: double.infinity,
// // // // //                       fit: BoxFit.cover,
// // // // //                     ),
// // // // //                   ),
// // // // //                   Positioned(
// // // // //                     bottom: 0,
// // // // //                     left: 0,
// // // // //                     right: 0,
// // // // //                     child: Container(
// // // // //                       color: Colors.green.withOpacity(0.6),
// // // // //                       padding: const EdgeInsets.symmetric(vertical: 8),
// // // // //                       child: const Text(
// // // // //                         'বাগান থেকে সংগ্রহ করা পেয়ারা',
// // // // //                         style: TextStyle(
// // // // //                           fontSize: 16,
// // // // //                           fontWeight: FontWeight.bold,
// // // // //                           color: Colors.white,
// // // // //                         ),
// // // // //                         textAlign: TextAlign.center,
// // // // //                       ),
// // // // //                     ),
// // // // //                   ),
// // // // //                 ],
// // // // //               ),
// // // // //               const SizedBox(height: 20),
// // // // //
// // // // //               // Buttons
// // // // //               Row(
// // // // //                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// // // // //                 children: [
// // // // //                   ElevatedButton(
// // // // //                     onPressed: () {
// // // // //                       // Navigate to next stage
// // // // //                       Navigator.pushNamed(context, 'consume_stage');
// // // // //                     },
// // // // //                     child: const Text('পরবর্তী ধাপ'),
// // // // //                   ),
// // // // //                   ElevatedButton(
// // // // //                     onPressed: () {
// // // // //                       // Play stage audio
// // // // //                       AudioHelper.play('audio/collection.mp3');
// // // // //                     },
// // // // //                     child: const Text('অডিও শুনুন'),
// // // // //                   ),
// // // // //                 ],
// // // // //               ),
// // // // //             ],
// // // // //           ),
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }
// // // // //
