import 'package:flutter/material.dart';
import 'package:guava_app/stage/screen/collection_stage.dart';

class RipeStage extends StatelessWidget {
  const RipeStage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background gradient (subtle pink shades)
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.pink.shade50, Colors.pink.shade200],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // AppBar-like header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.pink.shade400, Colors.pink.shade200],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      '🍐 পাকা ফল',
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
                        'assets/images/guavaripe.jpg',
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
                          'পাকা পেয়ারা সংগ্রহের উপযুক্ত সময়',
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
                      colors: [Colors.pink.shade100, Colors.pink.shade200],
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
                    'ফল হালকা হলুদ রঙ ধারণ করলে পাকার উপযুক্ত। স্বাদ: মিষ্টি ও রসালো, গন্ধ: তাজা পেয়ারা সুবাসিত।',
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.4,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ),

                const SizedBox(height: 30),

                // Only Next Button
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.pink.shade600, width: 2),
                    padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                     Navigator.push(context,

                        MaterialPageRoute(builder:
                        (context)=>const CollectionStage()));
                  },
                  icon: const Icon(Icons.arrow_forward, color: Colors.pink),
                  label: Text(
                    "পরবর্তী ধাপ",
                    style: TextStyle(color: Colors.pink.shade800),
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



// import 'package:flutter/material.dart';
//
// class RipeStage extends StatelessWidget {
//   const RipeStage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // Background gradient (subtle pink shades)
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.pink.shade50, Colors.pink.shade200],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 // AppBar like header
//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(vertical: 16),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [Colors.pink.shade400, Colors.pink.shade200],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Center(
//                     child: Text(
//                       '🍐 পাকা ফল',
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 // Card with image only (no overlay caption)
//                 Card(
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   elevation: 8,
//                   clipBehavior: Clip.hardEdge,
//                   child: Image.asset(
//                     'assets/images/guavaripe.jpg',
//                     height: 220,
//                     width: double.infinity,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 // Description Box
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [Colors.pink.shade100, Colors.pink.shade200],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     borderRadius: BorderRadius.circular(12),
//                     boxShadow: const [
//                       BoxShadow(
//                         color: Colors.black26,
//                         blurRadius: 6,
//                         offset: Offset(2, 3),
//                       ),
//                     ],
//                   ),
//                   child: const Text(
//                     'ফল হালকা হলুদ রঙ ধারণ করলে পাকার উপযুক্ত। স্বাদ: মিষ্টি ও রসালো, গন্ধ: তাজা পেয়ারা সুবাসিত।',
//                     style: TextStyle(
//                       fontSize: 16,
//                       height: 1.4,
//                       color: Colors.black87,
//                     ),
//                     textAlign: TextAlign.justify,
//                   ),
//                 ),
//
//                 const SizedBox(height: 30),
//
//                 // Only Next Button (no audio button)
//                 OutlinedButton.icon(
//                   style: OutlinedButton.styleFrom(
//                     side: BorderSide(color: Colors.pink.shade600, width: 2),
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 20, vertical: 12),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   onPressed: () {
//                     // TODO: navigate next stage
//                   },
//                   icon: const Icon(Icons.arrow_forward, color: Colors.pink),
//                   label: Text(
//                     "পরবর্তী ধাপ",
//                     style: TextStyle(color: Colors.pink.shade800),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
//
// // import 'package:flutter/material.dart';
// //
// // class RipeStage extends StatelessWidget {
// //   const RipeStage({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       // Background gradient (subtle pink shades)
// //       body: Container(
// //         width: double.infinity,
// //         height: double.infinity,
// //         decoration: BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: [Colors.pink.shade50, Colors.pink.shade200],
// //             begin: Alignment.topCenter,
// //             end: Alignment.bottomCenter,
// //           ),
// //         ),
// //         child: SingleChildScrollView(
// //           child: Padding(
// //             padding: const EdgeInsets.all(16),
// //             child: Column(
// //               children: [
// //                 // AppBar like header
// //                 Container(
// //                   width: double.infinity,
// //                   padding: const EdgeInsets.symmetric(vertical: 16),
// //                   decoration: BoxDecoration(
// //                     gradient: LinearGradient(
// //                       colors: [Colors.pink.shade400, Colors.pink.shade200],
// //                       begin: Alignment.topLeft,
// //                       end: Alignment.bottomRight,
// //                     ),
// //                     borderRadius: BorderRadius.circular(12),
// //                   ),
// //                   child: const Center(
// //                     child: Text(
// //                       '🍐 পাকা ফল',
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
// //                         'assets/images/guavaripe.jpg',
// //                         height: 220,
// //                         width: double.infinity,
// //                         fit: BoxFit.cover,
// //                       ),
// //                       Container(
// //                         width: double.infinity,
// //                         padding: const EdgeInsets.symmetric(vertical: 6),
// //                         decoration: BoxDecoration(
// //                           gradient: LinearGradient(
// //                             colors: [
// //                               Colors.black.withOpacity(0.6),
// //                               Colors.transparent,
// //                             ],
// //                             begin: Alignment.bottomCenter,
// //                             end: Alignment.topCenter,
// //                           ),
// //                         ),
// //                         child: const Text(
// //                           'পাকা পেয়ারা সংগ্রহের উপযুক্ত সময়',
// //                           style: TextStyle(
// //                             fontSize: 14,
// //                             color: Colors.white,
// //                             fontWeight: FontWeight.w600,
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
// //                       colors: [Colors.pink.shade100, Colors.pink.shade200],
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
// //                     'ফল হালকা হলুদ রঙ ধারণ করলে পাকার উপযুক্ত।স্বাদ: মিষ্টি ও রসালো, গন্ধ: তাজা পেয়ারা সুবাসিত।',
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
// //                 // Action Buttons
// //                 Row(
// //                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //                   children: [
// //                     ElevatedButton.icon(
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: Colors.pink.shade400,
// //                         padding: const EdgeInsets.symmetric(
// //                             horizontal: 20, vertical: 12),
// //                         shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(12),
// //                         ),
// //                       ),
// //                       onPressed: () {
// //                         // TODO: play audio
// //                       },
// //                       icon: const Icon(Icons.play_circle_fill),
// //                       label: const Text("অডিও শুনুন"),
// //                     ),
// //                     OutlinedButton.icon(
// //                       style: OutlinedButton.styleFrom(
// //                         side: BorderSide(color: Colors.pink.shade600, width: 2),
// //                         padding: const EdgeInsets.symmetric(
// //                             horizontal: 20, vertical: 12),
// //                         shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(12),
// //                         ),
// //                       ),
// //                       onPressed: () {
// //                         // TODO: navigate next stage
// //                       },
// //                       icon: const Icon(Icons.arrow_forward, color: Colors.pink),
// //                       label: Text(
// //                         "পরবর্তী ধাপ",
// //                         style: TextStyle(color: Colors.pink.shade800),
// //                       ),
// //                     ),
// //                   ],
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
// //
// //
// //
// // // import 'package:flutter/material.dart';
// // //
// // // class RipeStage extends StatelessWidget {
// // //   const RipeStage({super.key});
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       backgroundColor: Colors.pink.shade50,
// // //       appBar: AppBar(
// // //         elevation: 0,
// // //         centerTitle: true,
// // //         title: const Text('🍐 পাকা ফল'),
// // //         flexibleSpace: Container(
// // //           decoration: BoxDecoration(
// // //             gradient: LinearGradient(
// // //               colors: [Colors.pink.shade400, Colors.pink.shade200],
// // //               begin: Alignment.topLeft,
// // //               end: Alignment.bottomRight,
// // //             ),
// // //           ),
// // //         ),
// // //       ),
// // //       body: SingleChildScrollView(
// // //         child: Padding(
// // //           padding: const EdgeInsets.all(16),
// // //           child: Column(
// // //             children: [
// // //               // Card with image + caption
// // //               Card(
// // //                 shape: RoundedRectangleBorder(
// // //                   borderRadius: BorderRadius.circular(16),
// // //                 ),
// // //                 elevation: 8,
// // //                 clipBehavior: Clip.hardEdge,
// // //                 child: Stack(
// // //                   alignment: Alignment.bottomCenter,
// // //                   children: [
// // //                     Image.asset(
// // //                       'assets/images/guavaripe.jpg',
// // //                       height: 220,
// // //                       width: double.infinity,
// // //                       fit: BoxFit.cover,
// // //                     ),
// // //                     Container(
// // //                       width: double.infinity,
// // //                       padding: const EdgeInsets.symmetric(vertical: 6),
// // //                       decoration: BoxDecoration(
// // //                         gradient: LinearGradient(
// // //                           colors: [
// // //                             Colors.black.withOpacity(0.6),
// // //                             Colors.transparent,
// // //                           ],
// // //                           begin: Alignment.bottomCenter,
// // //                           end: Alignment.topCenter,
// // //                         ),
// // //                       ),
// // //                       child: const Text(
// // //                         'পাকা পেয়ারা সংগ্রহের উপযুক্ত সময়',
// // //                         style: TextStyle(
// // //                           fontSize: 14,
// // //                           color: Colors.white,
// // //                           fontWeight: FontWeight.w600,
// // //                         ),
// // //                         textAlign: TextAlign.center,
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),
// // //
// // //               const SizedBox(height: 20),
// // //
// // //               // Description
// // //               Container(
// // //                 padding: const EdgeInsets.all(16),
// // //                 decoration: BoxDecoration(
// // //                   gradient: LinearGradient(
// // //                     colors: [Colors.pink.shade100, Colors.pink.shade200],
// // //                     begin: Alignment.topLeft,
// // //                     end: Alignment.bottomRight,
// // //                   ),
// // //                   borderRadius: BorderRadius.circular(12),
// // //                   boxShadow: const [
// // //                     BoxShadow(
// // //                       color: Colors.black26,
// // //                       blurRadius: 6,
// // //                       offset: Offset(2, 3),
// // //                     ),
// // //                   ],
// // //                 ),
// // //                 child: const Text(
// // //                   'ফল হালকা হলুদ রঙ ধারণ করলে পাকার উপযুক্ত।\nস্বাদ: মিষ্টি ও রসালো, গন্ধ: তাজা পেয়ারা সুবাসিত।',
// // //                   style: TextStyle(
// // //                     fontSize: 16,
// // //                     height: 1.4,
// // //                     color: Colors.black87,
// // //                   ),
// // //                   textAlign: TextAlign.justify,
// // //                 ),
// // //               ),
// // //
// // //               const SizedBox(height: 30),
// // //
// // //               // Action Buttons
// // //               Row(
// // //                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// // //                 children: [
// // //                   ElevatedButton.icon(
// // //                     style: ElevatedButton.styleFrom(
// // //                       backgroundColor: Colors.pink.shade400,
// // //                       padding: const EdgeInsets.symmetric(
// // //                           horizontal: 20, vertical: 12),
// // //                       shape: RoundedRectangleBorder(
// // //                         borderRadius: BorderRadius.circular(12),
// // //                       ),
// // //                     ),
// // //                     onPressed: () {
// // //                       // TODO: play audio
// // //                     },
// // //                     icon: const Icon(Icons.play_circle_fill),
// // //                     label: const Text("অডিও শুনুন"),
// // //                   ),
// // //                   OutlinedButton.icon(
// // //                     style: OutlinedButton.styleFrom(
// // //                       side: BorderSide(color: Colors.pink.shade600, width: 2),
// // //                       padding: const EdgeInsets.symmetric(
// // //                           horizontal: 20, vertical: 12),
// // //                       shape: RoundedRectangleBorder(
// // //                         borderRadius: BorderRadius.circular(12),
// // //                       ),
// // //                     ),
// // //                     onPressed: () {
// // //                       // TODO: navigate next stage
// // //                     },
// // //                     icon: const Icon(Icons.arrow_forward, color: Colors.pink),
// // //                     label: Text(
// // //                       "পরবর্তী ধাপ",
// // //                       style: TextStyle(color: Colors.pink.shade800),
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// // //
// // //
// // //
// // // // import 'package:flutter/material.dart';
// // // //
// // // // class RipeStage extends StatelessWidget {
// // // //   const RipeStage({super.key});
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       appBar: AppBar(
// // // //         title: const Text('পাকা ফল'),
// // // //         flexibleSpace: Container(
// // // //           decoration: BoxDecoration(
// // // //             gradient: LinearGradient(
// // // //               colors: [Colors.pink.shade400, Colors.pink.shade200],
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
// // // //             colors: [Colors.pink.shade100, Colors.pink.shade300],
// // // //             begin: Alignment.topCenter,
// // // //             end: Alignment.bottomCenter,
// // // //           ),
// // // //         ),
// // // //         child: SingleChildScrollView(
// // // //           padding: const EdgeInsets.all(16),
// // // //           child: Column(
// // // //             crossAxisAlignment: CrossAxisAlignment.stretch,
// // // //             children: [
// // // //               // Ripe Icon
// // // //               Icon(
// // // //                 Icons.local_florist,
// // // //                 size: 120,
// // // //                 color: Colors.pink.shade800,
// // // //               ),
// // // //               const SizedBox(height: 20),
// // // //
// // // //               // Text description
// // // //               const Text(
// // // //                 'ফল হালকা হলুদ রঙ ধারণ করলে পাকার উপযুক্ত।',
// // // //                 style: TextStyle(
// // // //                   fontSize: 18,
// // // //                   color: Colors.black87,
// // // //                   fontWeight: FontWeight.bold,
// // // //                   shadows: [
// // // //                     Shadow(
// // // //                       color: Colors.black45,
// // // //                       blurRadius: 2,
// // // //                       offset: Offset(1, 1),
// // // //                     )
// // // //                   ],
// // // //                 ),
// // // //                 textAlign: TextAlign.justify,
// // // //               ),
// // // //               const SizedBox(height: 20),
// // // //
// // // //               // Divider
// // // //               const Divider(
// // // //                 color: Colors.pink,
// // // //                 thickness: 2,
// // // //               ),
// // // //               const SizedBox(height: 20),
// // // //
// // // //               // Image with overlay caption
// // // //               Stack(
// // // //                 alignment: Alignment.bottomCenter,
// // // //                 children: [
// // // //                   ClipRRect(
// // // //                     borderRadius: BorderRadius.circular(12),
// // // //                     child: Image.asset(
// // // //                       'assets/images/guavaripe.jpg',
// // // //                       height: 220,
// // // //                       width: double.infinity,
// // // //                       fit: BoxFit.cover,
// // // //                     ),
// // // //                   ),
// // // //                   Container(
// // // //                     width: double.infinity,
// // // //                     padding: const EdgeInsets.symmetric(
// // // //                         vertical: 7, horizontal: 12),
// // // //                     decoration: BoxDecoration(
// // // //                       color: Colors.black54.withOpacity(0.6),
// // // //                       borderRadius: const BorderRadius.only(
// // // //                         bottomLeft: Radius.circular(12),
// // // //                         bottomRight: Radius.circular(12),
// // // //                       ),
// // // //                     ),
// // // //                     child: const Text(
// // // //                       ' পাকা পেয়ারা সংগ্রহের উপযুক্ত সময়',
// // // //                       style: TextStyle(
// // // //                         fontSize: 18,
// // // //                         fontWeight: FontWeight.bold,
// // // //                         color: Colors.white,
// // // //                         shadows: [
// // // //                           Shadow(
// // // //                             color: Colors.black,
// // // //                             blurRadius: 3,
// // // //                             offset: Offset(1, 1),
// // // //                           ),
// // // //                         ],
// // // //                       ),
// // // //                       textAlign: TextAlign.center,
// // // //                     ),
// // // //                   ),
// // // //                 ],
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
