import 'package:flutter/material.dart';
import 'package:guava_app/stage/screen/store_stage.dart';

class SellStage extends StatefulWidget {
  const SellStage({super.key});

  @override
  State<SellStage> createState() => _SellStageState();
}

class _SellStageState extends State<SellStage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(vsync: this, duration: const Duration(seconds: 3))
      ..repeat(reverse: true);
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF4E0), Color(0xFFFFE0B2)], // warm background
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                      '💰 বিক্রয় ধাপ',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 50),

                // Animated Card
                AnimatedBuilder(
                  animation: _animation,
                  builder: (context, child) {
                    // Floating offset (-5 to 5)
                    final offsetY = 5 * (_animation.value - 0.5) * 2;
                    final glowOpacity = 0.3 + 0.1 * (_animation.value - 0.5).abs() * 2;

                    return Transform.translate(
                      offset: Offset(0, offsetY),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.orange.shade50, Colors.orange.shade100],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.orange.withOpacity(glowOpacity),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                            BoxShadow(
                              color: Colors.white.withOpacity(0.2),
                              blurRadius: 10,
                              offset: const Offset(-5, -5),
                             // inset: true,
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.symmetric(
                            vertical: 40, horizontal: 24),
                        child: Column(
                          children: [
                            // Circular icon
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [Colors.orange.shade200, Colors.orange.shade400],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.orange.withOpacity(glowOpacity),
                                    blurRadius: 25,
                                    spreadRadius: 5,
                                    offset: const Offset(0, 8),
                                  ),
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.5),
                                    blurRadius: 15,
                                    offset: const Offset(-5, -5),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.all(20),
                              child: Icon(
                                Icons.local_grocery_store_rounded,
                                size: 100,
                                color: Colors.orange[800],
                              ),
                            ),
                            const SizedBox(height: 30),

                            // Description
                            const Text(
                              'বাজারে বা পাইকারি হাটে বিক্রি করুন।\nআপনার ফলের সেরা দাম নিশ্চিত করুন।',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black87,
                                height: 1.5,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 40),

                            // Next Stage button
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(context,
                                      MaterialPageRoute(builder:
                                          (context)=>const StoreStage()));
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange[700],
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 18, horizontal: 32),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  elevation: 6,
                                  shadowColor: Colors.orangeAccent,
                                ),
                                child: const Text(
                                  'পরবর্তী ধাপ',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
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
// class SellStage extends StatelessWidget {
//   const SellStage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFFFFF4E0), Color(0xFFFFE0B2)], // soft warm selling background
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//
//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(vertical: 16),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [Colors.green.shade400, Colors.green.shade700],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Center(
//                     child: Text(
//                       '💰 বিক্রয় ধাপ',
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(height: 50),
//
//                 // Card with selling-themed shadow
//                 Container(
//                   decoration: BoxDecoration(
//                     gradient: const LinearGradient(
//                         colors: [Colors.white, Color(0xFFFFF7E6)],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight),
//                     borderRadius: BorderRadius.circular(25),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.orange.withOpacity(0.3),
//                         blurRadius: 12,
//                         offset: const Offset(0, 6),
//                       ),
//                     ],
//                   ),
//                   padding:
//                   const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
//                   child: Column(
//                     children: [
//                       // Circular background with selling icon
//                       Container(
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: Colors.orange[50],
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.orange.withOpacity(0.3),
//                               blurRadius: 20,
//                               spreadRadius: 5,
//                               offset: const Offset(0, 8),
//                             ),
//                           ],
//                         ),
//                         padding: const EdgeInsets.all(20),
//                         child: Icon(
//                           Icons.local_grocery_store_rounded, // Selling-related icon
//                           size: 100,
//                           color: Colors.orange[700],
//                         ),
//                       ),
//                       const SizedBox(height: 30),
//
//                       // Description text
//                       const Text(
//                         'বাজারে বা পাইকারি হাটে বিক্রি করুন।\nআপনার ফলের সেরা দাম নিশ্চিত করুন।',
//                         style: TextStyle(
//                           fontSize: 18,
//                           color: Colors.black87,
//                           height: 1.5,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                       const SizedBox(height: 40),
//
//                       // Next Stage button
//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           onPressed: () {
//                             // Navigate to next stage
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.orange[700],
//                             padding: const EdgeInsets.symmetric(
//                                 vertical: 18, horizontal: 32),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(14),
//                             ),
//                             elevation: 6,
//                             shadowColor: Colors.orangeAccent,
//                           ),
//                           child: const Text(
//                             'পরবর্তী ধাপ',
//                             style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               letterSpacing: 0.8,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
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
//
//
// // import 'package:flutter/material.dart';
// //
// // class SellStage extends StatelessWidget {
// //   const SellStage({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Container(
// //         width: double.infinity,
// //         height: double.infinity,
// //         decoration: const BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: [Color(0xFFFFF4E0), Color(0xFFFFE0B2)], // soft warm selling background
// //             begin: Alignment.topLeft,
// //             end: Alignment.bottomRight,
// //           ),
// //         ),
// //         child: SafeArea(
// //           child: Padding(
// //             padding: const EdgeInsets.all(16),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //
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
// //                       '💰 বিক্রয় ধাপ',
// //                       style: TextStyle(
// //                         fontSize: 20,
// //                         fontWeight: FontWeight.bold,
// //                         color: Colors.white,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //
// //                 const SizedBox(height: 50),
// //
// //                 // Card with selling-themed shadow
// //                 Container(
// //                   decoration: BoxDecoration(
// //                     gradient: const LinearGradient(
// //                         colors: [Colors.white, Color(0xFFFFF7E6)],
// //                         begin: Alignment.topLeft,
// //                         end: Alignment.bottomRight),
// //                     borderRadius: BorderRadius.circular(25),
// //                     boxShadow: [
// //                       BoxShadow(
// //                         color: Colors.orange.withOpacity(0.3),
// //                         blurRadius: 12,
// //                         offset: const Offset(0, 6),
// //                       ),
// //                     ],
// //                   ),
// //                   padding:
// //                   const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
// //                   child: Column(
// //                     children: [
// //                       // Circular background with selling icon
// //                       Container(
// //                         decoration: BoxDecoration(
// //                           shape: BoxShape.circle,
// //                           color: Colors.orange[50],
// //                           boxShadow: [
// //                             BoxShadow(
// //                               color: Colors.orange.withOpacity(0.3),
// //                               blurRadius: 20,
// //                               spreadRadius: 5,
// //                               offset: const Offset(0, 8),
// //                             ),
// //                           ],
// //                         ),
// //                         padding: const EdgeInsets.all(20),
// //                         child: Icon(
// //                           Icons.local_grocery_store_rounded, // Selling-related icon
// //                           size: 100,
// //                           color: Colors.orange[700],
// //                         ),
// //                       ),
// //                       const SizedBox(height: 30),
// //
// //                       // Description text
// //                       const Text(
// //                         'বাজারে বা পাইকারি হাটে বিক্রি করুন।\nআপনার ফলের সেরা দাম নিশ্চিত করুন।',
// //                         style: TextStyle(
// //                           fontSize: 18,
// //                           color: Colors.black87,
// //                           height: 1.5,
// //                         ),
// //                         textAlign: TextAlign.center,
// //                       ),
// //                       const SizedBox(height: 40),
// //
// //                       // Next Stage button
// //                       SizedBox(
// //                         width: double.infinity,
// //                         child: ElevatedButton(
// //                           onPressed: () {
// //                             // Navigate to next stage
// //                           },
// //                           style: ElevatedButton.styleFrom(
// //                             backgroundColor: Colors.orange[700],
// //                             padding: const EdgeInsets.symmetric(
// //                                 vertical: 18, horizontal: 32),
// //                             shape: RoundedRectangleBorder(
// //                               borderRadius: BorderRadius.circular(14),
// //                             ),
// //                             elevation: 6,
// //                             shadowColor: Colors.orangeAccent,
// //                           ),
// //                           child: const Text(
// //                             'পরবর্তী ধাপ',
// //                             style: TextStyle(
// //                               fontSize: 18,
// //                               fontWeight: FontWeight.bold,
// //                               letterSpacing: 0.8,
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //                     ],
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
// //
// //
