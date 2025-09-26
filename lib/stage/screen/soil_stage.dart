import 'package:flutter/material.dart';
import 'package:guava_app/stage/screen/seed_stage.dart';

class SoilStage extends StatefulWidget {
  const SoilStage({super.key});

  @override
  State<SoilStage> createState() => _SoilStageState();
}

class _SoilStageState extends State<SoilStage> {
  final List<bool> _visible = List.generate(4, (_) => false);

  @override
  void initState() {
    super.initState();
    // Make cards appear with staggered delay
    for (int i = 0; i < _visible.length; i++) {
      Future.delayed(Duration(milliseconds: 300 * i), () {
        if (mounted) {
          setState(() {
            _visible[i] = true;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF7E0), Color(0xFFC8E6C9)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Header
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black87),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      '🌱 মাটি নির্বাচন',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Circular soil image
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.brown.withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/soil.jpg',
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Animated info cards with Flutter Icons
                _animatedInfoCard(
                  index: 0,
                  iconData: Icons.terrain,
                  title: "দোঁআশ মাটি",
                  description:
                  "দোঁআশ মাটি নরম এবং উর্বর, পেয়ারা চাষের জন্য উপযুক্ত।",
                  color: Colors.brown,
                  alignLeft: true,
                ),
                const SizedBox(height: 16),

                _animatedInfoCard(
                  index: 1,
                  iconData: Icons.landscape,
                  title: "বেলে দোঁআশ মাটি",
                  description:
                  "বেলে দোঁআশ মাটি পানির নিষ্কাশন ভালো রাখে, রুটি এবং ফলের গুণমান উন্নত করে।",
                  color: Colors.orange,
                  alignLeft: false,
                ),
                const SizedBox(height: 16),

                _animatedInfoCard(
                  index: 2,
                  iconData: Icons.water_drop,
                  title: "পর্যাপ্ত পানি",
                  description: "মাটির আর্দ্রতা বজায় রাখুন কিন্তু জল জমতে দেবেন না।",
                  color: Colors.blue,
                  alignLeft: true,
                ),
                const SizedBox(height: 16),

                _animatedInfoCard(
                  index: 3,
                  iconData: Icons.eco,
                  title: "উর্বরতা বৃদ্ধিকারক",
                  description:
                  "জৈব সার ও পুষ্টিকর পদার্থ ব্যবহার করে মাটির উর্বরতা বৃদ্ধি করুন।",
                  color: Colors.green,
                  alignLeft: false,
                ),
                const SizedBox(height: 30),

                // Next Step button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(

                          context,
                          MaterialPageRoute(builder:
                             (context)=>const SeedStage()),
                      );

                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      backgroundColor: Colors.brown[700],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 6,
                      shadowColor: Colors.brown[300],
                    ),
                    child: const Text(
                      "পরবর্তী ধাপ",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _animatedInfoCard({
    required int index,
    required IconData iconData,
    required String title,
    required String description,
    required Color color,
    required bool alignLeft,
  }) {
    return AnimatedSlide(
      duration: const Duration(milliseconds: 600),
      offset: _visible[index] ? Offset.zero : Offset(alignLeft ? -1.0 : 1.0, 0),
      curve: Curves.easeOut,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 600),
        opacity: _visible[index] ? 1 : 0,
        child: _buildInfoCard(
          iconData: iconData,
          title: title,
          description: description,
          color: color,
          alignLeft: alignLeft,
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData iconData,
    required String title,
    required String description,
    required Color color,
    required bool alignLeft,
  }) {
    final card = Container(
      padding: const EdgeInsets.all(20),
      width: 280,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, color.withOpacity(0.1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.2),
            blurRadius: 12,
            spreadRadius: 3,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment:
        alignLeft ? CrossAxisAlignment.start : CrossAxisAlignment.end,
        children: [
          Container(
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(8),
            child: Icon(
              iconData,
              size: 36,
              color: color,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black54,
              height: 1.4,
            ),
            textAlign: alignLeft ? TextAlign.start : TextAlign.end,
          ),
        ],
      ),
    );

    return Row(
      mainAxisAlignment:
      alignLeft ? MainAxisAlignment.start : MainAxisAlignment.end,
      children: [card],
    );
  }
}











// import 'package:flutter/material.dart';
//
// class SoilStage extends StatefulWidget {
//   const SoilStage({super.key});
//
//   @override
//   State<SoilStage> createState() => _SoilStageState();
// }
//
// // class _SoilStageState extends State<SoilStage> {
//   final List<bool> _visible = List.generate(4, (_) => false);
//
//   @override
//   void initState() {
//     super.initState();
//     // Make cards appear with staggered delay
//     for (int i = 0; i < _visible.length; i++) {
//       Future.delayed(Duration(milliseconds: 300 * i), () {
//         if (mounted) {
//           setState(() {
//             _visible[i] = true;
//           });
//         }
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFFFFF7E0), Color(0xFFC8E6C9)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: SafeArea(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 // Header
//                 Row(
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.arrow_back, color: Colors.white),
//                       onPressed: () => Navigator.pop(context),
//                     ),
//                     const SizedBox(width: 8),
//                     const Text(
//                       '🌱 মাটি নির্বাচন',
//                       style: TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 20),
//
//                 // Circular soil image
//                 Container(
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.brown.withOpacity(0.3),
//                         blurRadius: 20,
//                         spreadRadius: 5,
//                         offset: const Offset(0, 8),
//                       ),
//                     ],
//                   ),
//                   child: ClipOval(
//                     child: Image.asset(
//                       'assets/images/soil.jpg',
//                       width: 120,
//                       height: 120,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 30),
//
//                 // Animated info cards with images
//                 _animatedInfoCard(
//                   index: 0,
//                   imagePath: 'assets/images/soil.jpg',
//                   title: "দোঁআশ মাটি",
//                   description:
//                   "দোঁআশ মাটি নরম এবং উর্বর, পেয়ারা চাষের জন্য উপযুক্ত।",
//                   color: Colors.brown,
//                   alignLeft: true,
//                 ),
//                 const SizedBox(height: 16),
//
//                 _animatedInfoCard(
//                   index: 1,
//                   imagePath: 'assets/images/soil_icon2.png',
//                   title: "বেলে দোঁআশ মাটি",
//                   description:
//                   "বেলে দোঁআশ মাটি পানির নিষ্কাশন ভালো রাখে, রুটি এবং ফলের গুণমান উন্নত করে।",
//                   color: Colors.orange,
//                   alignLeft: false,
//                 ),
//                 const SizedBox(height: 16),
//
//                 _animatedInfoCard(
//                   index: 2,
//                   imagePath: 'assets/images/water.png',
//                   title: "পর্যাপ্ত পানি",
//                   description:
//                   "মাটির আর্দ্রতা বজায় রাখুন কিন্তু জল জমতে দেবেন না।",
//                   color: Colors.blue,
//                   alignLeft: true,
//                 ),
//                 const SizedBox(height: 16),
//
//                 _animatedInfoCard(
//                   index: 3,
//                   imagePath: 'assets/images/fertilizer.png',
//                   title: "উর্বরতা বৃদ্ধিকারক",
//                   description:
//                   "জৈব সার ও পুষ্টিকর পদার্থ ব্যবহার করে মাটির উর্বরতা বৃদ্ধি করুন।",
//                   color: Colors.green,
//                   alignLeft: false,
//                 ),
//                 const SizedBox(height: 30),
//
//                 // Next Step button
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: () {},
//                     style: ElevatedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 18),
//                       backgroundColor: Colors.brown[700],
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                       elevation: 6,
//                       shadowColor: Colors.brown[300],
//                     ),
//                     child: const Text(
//                       "পরবর্তী ধাপ",
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _animatedInfoCard({
//     required int index,
//     required String imagePath,
//     required String title,
//     required String description,
//     required Color color,
//     required bool alignLeft,
//   }) {
//     return AnimatedSlide(
//       duration: const Duration(milliseconds: 600),
//       offset: _visible[index] ? Offset.zero : Offset(alignLeft ? -1.0 : 1.0, 0),
//       curve: Curves.easeOut,
//       child: AnimatedOpacity(
//         duration: const Duration(milliseconds: 600),
//         opacity: _visible[index] ? 1 : 0,
//         child: _buildInfoCard(
//           imagePath: imagePath,
//           title: title,
//           description: description,
//           color: color,
//           alignLeft: alignLeft,
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInfoCard({
//     required String imagePath,
//     required String title,
//     required String description,
//     required Color color,
//     required bool alignLeft,
//   }) {
//     final card = Container(
//       padding: const EdgeInsets.all(20),
//       width: 280,
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.white, color.withOpacity(0.1)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(24),
//         boxShadow: [
//           BoxShadow(
//             color: color.withOpacity(0.2),
//             blurRadius: 12,
//             spreadRadius: 3,
//             offset: const Offset(0, 6),
//           ),
//         ],
//         border: Border.all(color: color.withOpacity(0.3), width: 1),
//       ),
//       child: Column(
//         crossAxisAlignment:
//         alignLeft ? CrossAxisAlignment.start : CrossAxisAlignment.end,
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(8),
//             child: Image.asset(
//               imagePath,
//               width: 36,
//               height: 36,
//               fit: BoxFit.cover,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Text(
//             title,
//             style: const TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 17,
//               color: Colors.black87,
//             ),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             description,
//             style: const TextStyle(
//               fontSize: 15,
//               color: Colors.black54,
//               height: 1.4,
//             ),
//             textAlign: alignLeft ? TextAlign.start : TextAlign.end,
//           ),
//         ],
//       ),
//     );
//
//     return Row(
//       mainAxisAlignment:
//       alignLeft ? MainAxisAlignment.start : MainAxisAlignment.end,
//       children: [card],
//     );
//   }
// }
//
//
//
//
//
//
//
// // import 'package:flutter/material.dart';
// //
// // class SoilStage extends StatefulWidget {
// //   const SoilStage({super.key});
// //
// //   @override
// //   State<SoilStage> createState() => _SoilStageState();
// // }
// //
// // class _SoilStageState extends State<SoilStage> {
// //   final List<bool> _visible = List.generate(4, (_) => false);
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     // Make cards appear with staggered delay
// //     for (int i = 0; i < _visible.length; i++) {
// //       Future.delayed(Duration(milliseconds: 300 * i), () {
// //         if (mounted) {
// //           setState(() {
// //             _visible[i] = true;
// //           });
// //         }
// //       });
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Container(
// //         width: double.infinity,
// //         height: double.infinity,
// //         decoration: const BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: [Color(0xFFFFF7E0), Color(0xFFC8E6C9)],
// //             begin: Alignment.topLeft,
// //             end: Alignment.bottomRight,
// //           ),
// //         ),
// //         child: SafeArea(
// //           child: SingleChildScrollView(
// //             padding: const EdgeInsets.all(16),
// //             child: Column(
// //               children: [
// //                 // Header
// //                 Row(
// //                   children: [
// //                     IconButton(
// //                       icon: const Icon(Icons.arrow_back, color: Colors.white),
// //                       onPressed: () => Navigator.pop(context),
// //                     ),
// //                     const SizedBox(width: 8),
// //                     const Text(
// //                       '🌱 মাটি নির্বাচন',
// //                       style: TextStyle(
// //                         fontSize: 22,
// //                         fontWeight: FontWeight.bold,
// //                         color: Colors.black87,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //                 const SizedBox(height: 20),
// //
// //                 // Circular soil image
// //                 Container(
// //                   decoration: BoxDecoration(
// //                     shape: BoxShape.circle,
// //                     boxShadow: [
// //                       BoxShadow(
// //                         color: Colors.brown.withOpacity(0.3),
// //                         blurRadius: 20,
// //                         spreadRadius: 5,
// //                         offset: const Offset(0, 8),
// //                       ),
// //                     ],
// //                   ),
// //                   child: ClipOval(
// //                     child: Image.asset(
// //                       'assets/images/soil.jpg',
// //                       width: 120,
// //                       height: 120,
// //                       fit: BoxFit.cover,
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 30),
// //
// //                 // Animated info cards
// //                 _animatedInfoCard(
// //                   index: 0,
// //                   icon: Icons.landscape,
// //                   title: "দোঁআশ মাটি",
// //                   description:
// //                   "দোঁআশ মাটি নরম এবং উর্বর, পেয়ারা চাষের জন্য উপযুক্ত।",
// //                   color: Colors.brown,
// //                   alignLeft: true,
// //                 ),
// //                 const SizedBox(height: 16),
// //
// //                 _animatedInfoCard(
// //                   index: 1,
// //                   icon: Icons.grass,
// //                   title: "বেলে দোঁআশ মাটি",
// //                   description:
// //                   "বেলে দোঁআশ মাটি পানির নিষ্কাশন ভালো রাখে, রুটি এবং ফলের গুণমান উন্নত করে।",
// //                   color: Colors.orange,
// //                   alignLeft: false,
// //                 ),
// //                 const SizedBox(height: 16),
// //
// //                 _animatedInfoCard(
// //                   index: 2,
// //                   icon: Icons.water_drop,
// //                   title: "পর্যাপ্ত পানি",
// //                   description:
// //                   "মাটির আর্দ্রতা বজায় রাখুন কিন্তু জল জমতে দেবেন না।",
// //                   color: Colors.blue,
// //                   alignLeft: true,
// //                 ),
// //                 const SizedBox(height: 16),
// //
// //                 _animatedInfoCard(
// //                   index: 3,
// //                   icon: Icons.eco,
// //                   title: "উর্বরতা বৃদ্ধিকারক",
// //                   description:
// //                   "জৈব সার ও পুষ্টিকর পদার্থ ব্যবহার করে মাটির উর্বরতা বৃদ্ধি করুন।",
// //                   color: Colors.green,
// //                   alignLeft: false,
// //                 ),
// //                 const SizedBox(height: 30),
// //
// //                 // Next Step button
// //                 SizedBox(
// //                   width: double.infinity,
// //                   child: ElevatedButton(
// //                     onPressed: () {},
// //                     style: ElevatedButton.styleFrom(
// //                       padding: const EdgeInsets.symmetric(vertical: 18),
// //                       backgroundColor: Colors.brown[700],
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(14),
// //                       ),
// //                       elevation: 6,
// //                       shadowColor: Colors.brown[300],
// //                     ),
// //                     child: const Text(
// //                       "➡️ পরবর্তী ধাপ",
// //                       style: TextStyle(
// //                         fontSize: 18,
// //                         fontWeight: FontWeight.bold,
// //                         color: Colors.white,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _animatedInfoCard({
// //     required int index,
// //     required IconData icon,
// //     required String title,
// //     required String description,
// //     required Color color,
// //     required bool alignLeft,
// //   }) {
// //     return AnimatedSlide(
// //       duration: const Duration(milliseconds: 600),
// //       offset: _visible[index] ? Offset.zero : Offset(alignLeft ? -1.0 : 1.0, 0),
// //       curve: Curves.easeOut,
// //       child: AnimatedOpacity(
// //         duration: const Duration(milliseconds: 600),
// //         opacity: _visible[index] ? 1 : 0,
// //         child: _buildInfoCard(
// //           icon: icon,
// //           title: title,
// //           description: description,
// //           color: color,
// //           alignLeft: alignLeft,
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildInfoCard({
// //     required IconData icon,
// //     required String title,
// //     required String description,
// //     required Color color,
// //     required bool alignLeft,
// //   }) {
// //     final card = Container(
// //       padding: const EdgeInsets.all(20),
// //       width: 280,
// //       decoration: BoxDecoration(
// //         gradient: LinearGradient(
// //           colors: [Colors.white, color.withOpacity(0.1)],
// //           begin: Alignment.topLeft,
// //           end: Alignment.bottomRight,
// //         ),
// //         borderRadius: BorderRadius.circular(24),
// //         boxShadow: [
// //           BoxShadow(
// //             color: color.withOpacity(0.2),
// //             blurRadius: 12,
// //             spreadRadius: 3,
// //             offset: const Offset(0, 6),
// //           ),
// //         ],
// //         border: Border.all(color: color.withOpacity(0.3), width: 1),
// //       ),
// //       child: Column(
// //         crossAxisAlignment:
// //         alignLeft ? CrossAxisAlignment.start : CrossAxisAlignment.end,
// //         children: [
// //           Icon(icon, size: 36, color: color),
// //           const SizedBox(height: 10),
// //           Text(
// //             title,
// //             style: const TextStyle(
// //               fontWeight: FontWeight.bold,
// //               fontSize: 17,
// //               color: Colors.black87,
// //             ),
// //           ),
// //           const SizedBox(height: 6),
// //           Text(
// //             description,
// //             style: const TextStyle(
// //               fontSize: 15,
// //               color: Colors.black54,
// //               height: 1.4,
// //             ),
// //             textAlign: alignLeft ? TextAlign.start : TextAlign.end,
// //           ),
// //         ],
// //       ),
// //     );
// //
// //     return Row(
// //       mainAxisAlignment:
// //       alignLeft ? MainAxisAlignment.start : MainAxisAlignment.end,
// //       children: [card],
// //     );
// //   }
// // }
// //
// //
// //
// //
// //
// //
// //
