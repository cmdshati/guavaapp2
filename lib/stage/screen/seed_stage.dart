import 'package:flutter/material.dart';
import 'package:guava_app/stage/screen/weather_stage.dart';

class SeedStage extends StatefulWidget {
  const SeedStage({super.key});

  @override
  State<SeedStage> createState() => _SeedStageState();
}

class _SeedStageState extends State<SeedStage> {
  final List<bool> _visible = List.generate(3, (_) => false);
  bool _isButtonPressed = false;

  @override
  void initState() {
    super.initState();
    // staggered animation for cards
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
            colors: [Color(0xFFFFF8E1), Color(0xFFC8E6C9)],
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
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      '🌾 বীজ নির্বাচন',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Seed image
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/seed.jpg',
                      width: 130,
                      height: 130,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Animated info cards with bounce
                _animatedInfoCard(
                  index: 0,
                  title: "উচ্চ ফলনশীল বীজ",
                  description: "সুস্থ এবং উচ্চ ফলনশীল জাতের বীজ ব্যবহার করুন।",
                  color: Colors.green.shade400,
                ),
                const SizedBox(height: 16),

                _animatedInfoCard(
                  index: 1,
                  title: "বীজের স্বাস্থ্য পরীক্ষা",
                  description:
                  "বীজ ব্যবহার করার আগে অঙ্কুরোদগম পরীক্ষা এবং স্বাস্থ্য পরীক্ষা করুন।",
                  color: Colors.orange.shade300,
                ),
                const SizedBox(height: 16),

                _animatedInfoCard(
                  index: 2,
                  title: "বীজ সংরক্ষণ",
                  description:
                  "শুকনো, ঠান্ডা এবং অন্ধকার স্থানে বীজ সংরক্ষণ করুন।",
                  color: Colors.blue.shade300,
                ),
                const SizedBox(height: 30),

                // Next Step button with press animation
                GestureDetector(
                  onTapDown: (_) {
                    setState(() {
                      _isButtonPressed = true;
                    });
                  },
                  onTapUp: (_) {
                    setState(() {
                      _isButtonPressed = false;
                    });
                    // Add your button action here
                  },
                  onTapCancel: () {
                    setState(() {
                      _isButtonPressed = false;
                    });
                  },
                  child: AnimatedScale(
                    scale: _isButtonPressed ? 0.95 : 1.0,
                    duration: const Duration(milliseconds: 100),
                    curve: Curves.easeOut,
                    child: SizedBox(
                      width: double.infinity,
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.green, Colors.lightGreen],
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder:
                                (context)=>const WeatherStage()));
                          },
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.greenAccent,
                            elevation: 6,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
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
    required String title,
    required String description,
    required Color color,
  }) {
    return AnimatedSlide(
      duration: const Duration(milliseconds: 800),
      offset: _visible[index] ? Offset.zero : const Offset(0, 0.3),
      curve: Curves.elasticOut, // subtle bounce effect
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 800),
        opacity: _visible[index] ? 1 : 0,
        child: _buildInfoCard(title: title, description: description, color: color),
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      width: double.infinity,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black54,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}










// import 'package:flutter/material.dart';
//
// class SeedStage extends StatefulWidget {
//   const SeedStage({super.key});
//
//   @override
//   State<SeedStage> createState() => _SeedStageState();
// }
//
// class _SeedStageState extends State<SeedStage> {
//   final List<bool> _visible = List.generate(3, (_) => false);
//
//   @override
//   void initState() {
//     super.initState();
//     // staggered animation for cards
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
//             colors: [Color(0xFFFFF8E1), Color(0xFFC8E6C9)],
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
//                       '🌾 বীজ নির্বাচন',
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
//                 // Seed image
//                 Container(
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.orange.withOpacity(0.3),
//                         blurRadius: 20,
//                         spreadRadius: 5,
//                         offset: const Offset(0, 8),
//                       ),
//                     ],
//                   ),
//                   child: ClipOval(
//                     child: Image.asset(
//                       'assets/images/seed.jpg',
//                       width: 130,
//                       height: 130,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 30),
//
//                 // Animated info cards with bounce
//                 _animatedInfoCard(
//                   index: 0,
//                   title: "উচ্চ ফলনশীল বীজ",
//                   description: "সুস্থ এবং উচ্চ ফলনশীল জাতের বীজ ব্যবহার করুন।",
//                   color: Colors.green.shade400,
//                 ),
//                 const SizedBox(height: 16),
//
//                 _animatedInfoCard(
//                   index: 1,
//                   title: "বীজের স্বাস্থ্য পরীক্ষা",
//                   description:
//                   "বীজ ব্যবহার করার আগে অঙ্কুরোদগম পরীক্ষা এবং স্বাস্থ্য পরীক্ষা করুন।",
//                   color: Colors.orange.shade300,
//                 ),
//                 const SizedBox(height: 16),
//
//                 _animatedInfoCard(
//                   index: 2,
//                   title: "বীজ সংরক্ষণ",
//                   description:
//                   "শুকনো, ঠান্ডা এবং অন্ধকার স্থানে বীজ সংরক্ষণ করুন।",
//                   color: Colors.blue.shade300,
//                 ),
//                 const SizedBox(height: 30),
//
//                 // Next Step button with gradient
//                 SizedBox(
//                   width: double.infinity,
//                   child: Ink(
//                     decoration: BoxDecoration(
//                       gradient: const LinearGradient(
//                         colors: [Colors.green, Colors.lightGreen],
//                       ),
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                     child: ElevatedButton(
//                       onPressed: () {},
//                       style: ElevatedButton.styleFrom(
//                         padding: const EdgeInsets.symmetric(vertical: 18),
//                         backgroundColor: Colors.transparent,
//                         shadowColor: Colors.greenAccent,
//                         elevation: 6,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(14),
//                         ),
//                       ),
//                       child: const Text(
//                         "পরবর্তী ধাপ",
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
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
//     required String title,
//     required String description,
//     required Color color,
//   }) {
//     return AnimatedSlide(
//       duration: const Duration(milliseconds: 800),
//       offset: _visible[index] ? Offset.zero : const Offset(0, 0.3),
//       curve: Curves.elasticOut, // subtle bounce effect
//       child: AnimatedOpacity(
//         duration: const Duration(milliseconds: 800),
//         opacity: _visible[index] ? 1 : 0,
//         child: _buildInfoCard(title: title, description: description, color: color),
//       ),
//     );
//   }
//
//   Widget _buildInfoCard({
//     required String title,
//     required String description,
//     required Color color,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       width: double.infinity,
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
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: const TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 17,
//               color: Colors.black87,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             description,
//             style: const TextStyle(
//               fontSize: 15,
//               color: Colors.black54,
//               height: 1.4,
//             ),
//           ),
//         ],
//       ),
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
//
//
//
// // import 'package:flutter/material.dart';
// //
// // class SeedStage extends StatefulWidget {
// //   const SeedStage({super.key});
// //
// //   @override
// //   State<SeedStage> createState() => _SeedStageState();
// // }
// //
// // class _SeedStageState extends State<SeedStage> {
// //   final List<bool> _visible = List.generate(3, (_) => false);
// //
// //   @override
// //   // void initState() {
// //     super.initState();
// //     // staggered animation for cards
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
// //             colors: [Color(0xFFFFF8E1), Color(0xFFC8E6C9)],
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
// //                       '🌾 বীজ নির্বাচন',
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
// //                 // Seed image
// //                 Container(
// //                   decoration: BoxDecoration(
// //                     shape: BoxShape.circle,
// //                     boxShadow: [
// //                       BoxShadow(
// //                         color: Colors.orange.withOpacity(0.3),
// //                         blurRadius: 20,
// //                         spreadRadius: 5,
// //                         offset: const Offset(0, 8),
// //                       ),
// //                     ],
// //                   ),
// //                   child: ClipOval(
// //                     child: Image.asset(
// //                       'assets/images/seed.jpg',
// //                       width: 130,
// //                       height: 130,
// //                       fit: BoxFit.cover,
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 30),
// //
// //                 // Animated info cards
// //                 _animatedInfoCard(
// //                   index: 0,
// //                   title: "উচ্চ ফলনশীল বীজ",
// //                   description: "সুস্থ এবং উচ্চ ফলনশীল জাতের বীজ ব্যবহার করুন।",
// //                   color: Colors.green.shade400,
// //                 ),
// //                 const SizedBox(height: 16),
// //
// //                 _animatedInfoCard(
// //                   index: 1,
// //                   title: "বীজের স্বাস্থ্য পরীক্ষা",
// //                   description:
// //                   "বীজ ব্যবহার করার আগে অঙ্কুরোদগম পরীক্ষা এবং স্বাস্থ্য পরীক্ষা করুন।",
// //                   color: Colors.orange.shade300,
// //                 ),
// //                 const SizedBox(height: 16),
// //
// //                 _animatedInfoCard(
// //                   index: 2,
// //                   title: "বীজ সংরক্ষণ",
// //                   description:
// //                   "শুকনো, ঠান্ডা এবং অন্ধকার স্থানে বীজ সংরক্ষণ করুন।",
// //                   color: Colors.blue.shade300,
// //                 ),
// //                 const SizedBox(height: 30),
// //
// //                 // Next Step button with gradient
// //                 SizedBox(
// //                   width: double.infinity,
// //                   child: Ink(
// //                     decoration: BoxDecoration(
// //                       gradient: const LinearGradient(
// //                         colors: [Colors.green, Colors.lightGreen],
// //                       ),
// //                       borderRadius: BorderRadius.circular(14),
// //                     ),
// //                     child: ElevatedButton(
// //                       onPressed: () {},
// //                       style: ElevatedButton.styleFrom(
// //                         padding: const EdgeInsets.symmetric(vertical: 18),
// //                         backgroundColor: Colors.transparent, // important for gradient
// //                         shadowColor: Colors.greenAccent,
// //                         elevation: 6,
// //                         shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(14),
// //                         ),
// //                       ),
// //                       child: const Text(
// //                         "পরবর্তী ধাপ",
// //                         style: TextStyle(
// //                           fontSize: 18,
// //                           fontWeight: FontWeight.bold,
// //                           color: Colors.white,
// //                         ),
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
// //     required String title,
// //     required String description,
// //     required Color color,
// //   }) {
// //     return AnimatedSlide(
// //       duration: const Duration(milliseconds: 600),
// //       offset: _visible[index] ? Offset.zero : const Offset(0, 0.3),
// //       curve: Curves.easeOut,
// //       child: AnimatedOpacity(
// //         duration: const Duration(milliseconds: 600),
// //         opacity: _visible[index] ? 1 : 0,
// //         child: _buildInfoCard(title: title, description: description, color: color),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildInfoCard({
// //     required String title,
// //     required String description,
// //     required Color color,
// //   }) {
// //     return Container(
// //       padding: const EdgeInsets.all(20),
// //       width: double.infinity,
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
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Text(
// //             title,
// //             style: const TextStyle(
// //               fontWeight: FontWeight.bold,
// //               fontSize: 17,
// //               color: Colors.black87,
// //             ),
// //           ),
// //           const SizedBox(height: 8),
// //           Text(
// //             description,
// //             style: const TextStyle(
// //               fontSize: 15,
// //               color: Colors.black54,
// //               height: 1.4,
// //             ),
// //           ),
// //         ],
// //       ),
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
// //
// // // import 'package:flutter/material.dart';
// // //
// // // class SeedStage extends StatefulWidget {
// // //   const SeedStage({super.key});
// // //
// // //   @override
// // //   State<SeedStage> createState() => _SeedStageState();
// // // }
// // //
// // // class _SeedStageState extends State<SeedStage> {
// // //   final List<bool> _visible = List.generate(3, (_) => false);
// // //
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     // staggered animation for cards
// // //     for (int i = 0; i < _visible.length; i++) {
// // //       Future.delayed(Duration(milliseconds: 300 * i), () {
// // //         if (mounted) {
// // //           setState(() {
// // //             _visible[i] = true;
// // //           });
// // //         }
// // //       });
// // //     }
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       body: Container(
// // //         width: double.infinity,
// // //         height: double.infinity,
// // //         decoration: const BoxDecoration(
// // //           gradient: LinearGradient(
// // //             colors: [Color(0xFFFFF8E1), Color(0xFFC8E6C9)],
// // //             begin: Alignment.topLeft,
// // //             end: Alignment.bottomRight,
// // //           ),
// // //         ),
// // //         child: SafeArea(
// // //           child: SingleChildScrollView(
// // //             padding: const EdgeInsets.all(16),
// // //             child: Column(
// // //               children: [
// // //                 // Header
// // //                 Row(
// // //                   children: [
// // //                     IconButton(
// // //                       icon: const Icon(Icons.arrow_back, color: Colors.white),
// // //                       onPressed: () => Navigator.pop(context),
// // //                     ),
// // //                     const SizedBox(width: 8),
// // //                     const Text(
// // //                       '🌾 বীজ নির্বাচন',
// // //                       style: TextStyle(
// // //                         fontSize: 22,
// // //                         fontWeight: FontWeight.bold,
// // //                         color: Colors.black87,
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //                 const SizedBox(height: 20),
// // //
// // //                 // Seed image with subtle shadow
// // //                 Container(
// // //                   decoration: BoxDecoration(
// // //                     shape: BoxShape.circle,
// // //                     boxShadow: [
// // //                       BoxShadow(
// // //                         color: Colors.orange.withOpacity(0.25),
// // //                         blurRadius: 24,
// // //                         spreadRadius: 5,
// // //                         offset: const Offset(0, 10),
// // //                       ),
// // //                     ],
// // //                   ),
// // //                   child: ClipOval(
// // //                     child: Image.asset(
// // //                       'assets/images/seed.jpg',
// // //                       width: 140,
// // //                       height: 140,
// // //                       fit: BoxFit.cover,
// // //                     ),
// // //                   ),
// // //                 ),
// // //                 const SizedBox(height: 30),
// // //
// // //                 // Animated info cards
// // //                 _animatedInfoCard(
// // //                   index: 0,
// // //                   title: "উচ্চ ফলনশীল বীজ",
// // //                   description: "সুস্থ এবং উচ্চ ফলনশীল জাতের বীজ ব্যবহার করুন।",
// // //                   color: Colors.green.shade400,
// // //                 ),
// // //                 const SizedBox(height: 16),
// // //
// // //                 _animatedInfoCard(
// // //                   index: 1,
// // //                   title: "বীজের স্বাস্থ্য পরীক্ষা",
// // //                   description:
// // //                   "বীজ ব্যবহার করার আগে অঙ্কুরোদগম পরীক্ষা এবং স্বাস্থ্য পরীক্ষা করুন।",
// // //                   color: Colors.orange.shade300,
// // //                 ),
// // //                 const SizedBox(height: 16),
// // //
// // //                 _animatedInfoCard(
// // //                   index: 2,
// // //                   title: "বীজ সংরক্ষণ",
// // //                   description:
// // //                   "শুকনো, ঠান্ডা এবং অন্ধকার স্থানে বীজ সংরক্ষণ করুন।",
// // //                   color: Colors.blue.shade300,
// // //                 ),
// // //                 const SizedBox(height: 30),
// // //
// // //                 // Next Step button with gradient
// // //                 SizedBox(
// // //                   width: double.infinity,
// // //                   child: ElevatedButton(
// // //                     onPressed: () {},
// // //                     style: ElevatedButton.styleFrom(
// // //                       padding: const EdgeInsets.symmetric(vertical: 18),
// // //                       backgroundColor: Colors.transparent,
// // //                       shape: RoundedRectangleBorder(
// // //                         borderRadius: BorderRadius.circular(14),
// // //                       ),
// // //                       elevation: 6,
// // //                       shadowColor: Colors.greenAccent,
// // //                     ).copyWith(
// // //                       background: MaterialStateProperty.resolveWith(
// // //                             (states) => const LinearGradient(
// // //                           colors: [Colors.green, Colors.lightGreen],
// // //                         ).createShader(const Rect.fromLTWH(0.0, 0.0, 200.0, 70.0)),
// // //                       ),
// // //                     ),
// // //                     child: const Text(
// // //                       "পরবর্তী ধাপ",
// // //                       style: TextStyle(
// // //                         fontSize: 18,
// // //                         fontWeight: FontWeight.bold,
// // //                         color: Colors.white,
// // //                       ),
// // //                     ),
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // //
// // //   Widget _animatedInfoCard({
// // //     required int index,
// // //     required String title,
// // //     required String description,
// // //     required Color color,
// // //   }) {
// // //     return AnimatedSlide(
// // //       duration: const Duration(milliseconds: 600),
// // //       offset: _visible[index] ? Offset.zero : const Offset(0, 0.3),
// // //       curve: Curves.easeOut,
// // //       child: AnimatedOpacity(
// // //         duration: const Duration(milliseconds: 600),
// // //         opacity: _visible[index] ? 1 : 0,
// // //         child: _buildInfoCard(title: title, description: description, color: color),
// // //       ),
// // //     );
// // //   }
// // //
// // //   Widget _buildInfoCard({
// // //     required String title,
// // //     required String description,
// // //     required Color color,
// // //   }) {
// // //     return Container(
// // //       padding: const EdgeInsets.all(20),
// // //       width: double.infinity,
// // //       decoration: BoxDecoration(
// // //         gradient: LinearGradient(
// // //           colors: [Colors.white, color.withOpacity(0.15)],
// // //           begin: Alignment.topLeft,
// // //           end: Alignment.bottomRight,
// // //         ),
// // //         borderRadius: BorderRadius.circular(28),
// // //         boxShadow: [
// // //           BoxShadow(
// // //             color: color.withOpacity(0.25),
// // //             blurRadius: 16,
// // //             spreadRadius: 3,
// // //             offset: const Offset(0, 8),
// // //           ),
// // //         ],
// // //         border: Border.all(color: color.withOpacity(0.3), width: 1),
// // //       ),
// // //       child: Column(
// // //         crossAxisAlignment: CrossAxisAlignment.start,
// // //         children: [
// // //           Text(
// // //             title,
// // //             style: const TextStyle(
// // //               fontWeight: FontWeight.bold,
// // //               fontSize: 17,
// // //               color: Colors.black87,
// // //             ),
// // //           ),
// // //           const SizedBox(height: 8),
// // //           Text(
// // //             description,
// // //             style: const TextStyle(
// // //               fontSize: 15,
// // //               color: Colors.black54,
// // //               height: 1.4,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }
// // //
// // //
// // //
// // //
// // // //
// // // //
// // // //
// // // //
// // // //
// // // //
// // // // import 'package:flutter/material.dart';
// // // //
// // // // class SeedStage extends StatefulWidget {
// // // //   const SeedStage({super.key});
// // // //
// // // //   @override
// // // //   State<SeedStage> createState() => _SeedStageState();
// // // // }
// // // //
// // // // class _SeedStageState extends State<SeedStage> {
// // // //   final List<bool> _visible = List.generate(3, (_) => false);
// // // //
// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     // staggered animation for cards
// // // //     for (int i = 0; i < _visible.length; i++) {
// // // //       Future.delayed(Duration(milliseconds: 300 * i), () {
// // // //         if (mounted) {
// // // //           setState(() {
// // // //             _visible[i] = true;
// // // //           });
// // // //         }
// // // //       });
// // // //     }
// // // //   }
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       body: Container(
// // // //         width: double.infinity,
// // // //         height: double.infinity,
// // // //         decoration: const BoxDecoration(
// // // //           gradient: LinearGradient(
// // // //             colors: [Color(0xFFFFF8E1), Color(0xFFC8E6C9)],
// // // //             begin: Alignment.topLeft,
// // // //             end: Alignment.bottomRight,
// // // //           ),
// // // //         ),
// // // //         child: SafeArea(
// // // //           child: SingleChildScrollView(
// // // //             padding: const EdgeInsets.all(16),
// // // //             child: Column(
// // // //               children: [
// // // //                 // Header
// // // //                 Row(
// // // //                   children: [
// // // //                     IconButton(
// // // //                       icon: const Icon(Icons.arrow_back, color: Colors.white),
// // // //                       onPressed: () => Navigator.pop(context),
// // // //                     ),
// // // //                     const SizedBox(width: 8),
// // // //                     const Text(
// // // //                       '🌾 বীজ নির্বাচন',
// // // //                       style: TextStyle(
// // // //                         fontSize: 22,
// // // //                         fontWeight: FontWeight.bold,
// // // //                         color: Colors.black87,
// // // //                       ),
// // // //                     ),
// // // //                   ],
// // // //                 ),
// // // //                 const SizedBox(height: 20),
// // // //
// // // //                 // Seed image
// // // //                 Container(
// // // //                   decoration: BoxDecoration(
// // // //                     shape: BoxShape.circle,
// // // //                     boxShadow: [
// // // //                       BoxShadow(
// // // //                         color: Colors.orange.withOpacity(0.3),
// // // //                         blurRadius: 20,
// // // //                         spreadRadius: 5,
// // // //                         offset: const Offset(0, 8),
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //                   child: ClipOval(
// // // //                     child: Image.asset(
// // // //                       'assets/images/seed.jpg',
// // // //                       width: 130,
// // // //                       height: 130,
// // // //                       fit: BoxFit.cover,
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //                 const SizedBox(height: 30),
// // // //
// // // //                 // Animated info cards
// // // //                 _animatedInfoCard(
// // // //                   index: 0,
// // // //                   title: "উচ্চ ফলনশীল বীজ",
// // // //                   description: "সুস্থ এবং উচ্চ ফলনশীল জাতের বীজ ব্যবহার করুন।",
// // // //                   color: Colors.green.shade400,
// // // //                 ),
// // // //                 const SizedBox(height: 16),
// // // //
// // // //                 _animatedInfoCard(
// // // //                   index: 1,
// // // //                   title: "বীজের স্বাস্থ্য পরীক্ষা",
// // // //                   description:
// // // //                   "বীজ ব্যবহার করার আগে অঙ্কুরোদগম পরীক্ষা এবং স্বাস্থ্য পরীক্ষা করুন।",
// // // //                   color: Colors.orange.shade300,
// // // //                 ),
// // // //                 const SizedBox(height: 16),
// // // //
// // // //                 _animatedInfoCard(
// // // //                   index: 2,
// // // //                   title: "বীজ সংরক্ষণ",
// // // //                   description:
// // // //                   "শুকনো, ঠান্ডা এবং অন্ধকার স্থানে বীজ সংরক্ষণ করুন।",
// // // //                   color: Colors.blue.shade300,
// // // //                 ),
// // // //                 const SizedBox(height: 30),
// // // //
// // // //                 // Next Step button
// // // //                 SizedBox(
// // // //                   width: double.infinity,
// // // //                   child: ElevatedButton(
// // // //                     onPressed: () {},
// // // //                     style: ElevatedButton.styleFrom(
// // // //                       padding: const EdgeInsets.symmetric(vertical: 18),
// // // //                       backgroundColor: Colors.green[700],
// // // //                       shape: RoundedRectangleBorder(
// // // //                         borderRadius: BorderRadius.circular(14),
// // // //                       ),
// // // //                       elevation: 6,
// // // //                       shadowColor: Colors.greenAccent,
// // // //                     ),
// // // //                     child: const Text(
// // // //                       "পরবর্তী ধাপ",
// // // //                       style: TextStyle(
// // // //                         fontSize: 18,
// // // //                         fontWeight: FontWeight.bold,
// // // //                         color: Colors.white,
// // // //                       ),
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //               ],
// // // //             ),
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   Widget _animatedInfoCard({
// // // //     required int index,
// // // //     required String title,
// // // //     required String description,
// // // //     required Color color,
// // // //   }) {
// // // //     return AnimatedSlide(
// // // //       duration: const Duration(milliseconds: 600),
// // // //       offset: _visible[index] ? Offset.zero : const Offset(0, 0.3),
// // // //       curve: Curves.easeOut,
// // // //       child: AnimatedOpacity(
// // // //         duration: const Duration(milliseconds: 600),
// // // //         opacity: _visible[index] ? 1 : 0,
// // // //         child: _buildInfoCard(title: title, description: description, color: color),
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   Widget _buildInfoCard({
// // // //     required String title,
// // // //     required String description,
// // // //     required Color color,
// // // //   }) {
// // // //     return Container(
// // // //       padding: const EdgeInsets.all(20),
// // // //       width: double.infinity,
// // // //       decoration: BoxDecoration(
// // // //         gradient: LinearGradient(
// // // //           colors: [Colors.white, color.withOpacity(0.1)],
// // // //           begin: Alignment.topLeft,
// // // //           end: Alignment.bottomRight,
// // // //         ),
// // // //         borderRadius: BorderRadius.circular(24),
// // // //         boxShadow: [
// // // //           BoxShadow(
// // // //             color: color.withOpacity(0.2),
// // // //             blurRadius: 12,
// // // //             spreadRadius: 3,
// // // //             offset: const Offset(0, 6),
// // // //           ),
// // // //         ],
// // // //         border: Border.all(color: color.withOpacity(0.3), width: 1),
// // // //       ),
// // // //       child: Column(
// // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // //         children: [
// // // //           Text(
// // // //             title,
// // // //             style: const TextStyle(
// // // //               fontWeight: FontWeight.bold,
// // // //               fontSize: 17,
// // // //               color: Colors.black87,
// // // //             ),
// // // //           ),
// // // //           const SizedBox(height: 8),
// // // //           Text(
// // // //             description,
// // // //             style: const TextStyle(
// // // //               fontSize: 15,
// // // //               color: Colors.black54,
// // // //               height: 1.4,
// // // //             ),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // // }
// // // //
// // // //
// // // // //
// // // // //
// // // // //
// // // // //
// // // // //
// // // // //
// // // // //
// // // // // // import 'package:flutter/material.dart';
// // // // // //
// // // // // // class SeedStage extends StatelessWidget {
// // // // // //   const SeedStage({super.key});
// // // // // //
// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     return Scaffold(
// // // // // //       appBar: AppBar(title: const Text('বীজ')),
// // // // // //       body: Padding(
// // // // // //         padding: const EdgeInsets.all(16),
// // // // // //         child: Column(
// // // // // //           children: [
// // // // // //             Image.asset('assets/images/seed.png', height: 150),
// // // // // //             const SizedBox(height: 20),
// // // // // //             const Text(
// // // // // //               'উচ্চ ফলনশীল জাতের স্বাস্থ্যবান বীজ ব্যবহার করুন।',
// // // // // //               style: TextStyle(fontSize: 18),
// // // // // //               textAlign: TextAlign.justify,
// // // // // //             ),
// // // // // //           ],
// // // // // //         ),
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }
