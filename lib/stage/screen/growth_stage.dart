import 'package:flutter/material.dart';
import 'package:guava_app/stage/screen/disease_stage.dart';

class GrowthStage extends StatelessWidget {
  const GrowthStage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFD0F8E0), Color(0xFFA5D6A7)],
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
                      '🌱 অঙ্কুরোদ্গম ধাপ',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Centered circular icon
                Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Colors.green.shade200, Colors.green.shade400],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.4),
                        blurRadius: 20,
                        spreadRadius: 5,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Icon(Icons.eco, size: 100, color: Colors.green[900]),
                ),
                const SizedBox(height: 30),

                // Timeline steps
                _buildTimelineStep(
                  icon: Icons.water_drop,
                  title: "পর্যাপ্ত পানি",
                  description: "মাটি হালকা ভেজা রাখুন। অতিরিক্ত পানি জমতে দেবেন না।",
                  alignLeft: true,
                ),
                _buildArrow(),
                _buildTimelineStep(
                  icon: Icons.wb_sunny,
                  title: "সূর্যের আলো",
                  description: "সকালের নরম রোদ দিন, বিকেলের তীব্র রোদ এড়ান।",
                  alignLeft: false,
                ),
                _buildArrow(),
                _buildTimelineStep(
                  icon: Icons.grass,
                  title: "মাটি ও পুষ্টি",
                  description: "উর্বর মাটি ও অল্প জৈব সার ব্যবহার করলে অঙ্কুর দ্রুত বৃদ্ধি পায়।",
                  alignLeft: true,
                ),
                _buildArrow(),
                _buildTimelineStep(
                  icon: Icons.bug_report,
                  title: "রোগ ও পোকামাকড় থেকে সুরক্ষা",
                  description: "ছোট পোকামাকড় ও রোগ থেকে অঙ্কুর রক্ষা করুন।",
                  alignLeft: false,
                ),
                const SizedBox(height: 30),

                // Next Step button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder:
                          (context)=>const DiseaseStage()));
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      backgroundColor: Colors.green[700],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 6,
                      shadowColor: Colors.greenAccent,
                    ),
                    child: const Text(
                      "➡️ পরবর্তী ধাপ",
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

  // Enhanced Timeline step card
  Widget _buildTimelineStep({
    required IconData icon,
    required String title,
    required String description,
    required bool alignLeft,
  }) {
    final step = Container(
      padding: const EdgeInsets.all(20),
      width: 270,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, Colors.green.shade100],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.2),
            blurRadius: 12,
            spreadRadius: 3,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(color: Colors.green.shade300, width: 1),
      ),
      child: Column(
        crossAxisAlignment:
        alignLeft ? CrossAxisAlignment.start : CrossAxisAlignment.end,
        children: [
          Icon(icon, size: 36, color: Colors.green[700]),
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
      children: [step],
    );
  }

  // Arrow connector
  Widget _buildArrow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Icon(Icons.arrow_downward, color: Colors.green[700], size: 28),
    );
  }
}













// import 'package:flutter/material.dart';
//
// class GrowthStage extends StatelessWidget {
//   const GrowthStage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFFD0F8E0), Color(0xFFA5D6A7)],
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
//                       '🌱 অঙ্কুরোদ্গম ধাপ',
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
//                 // Centered circular icon
//                 Container(
//                   padding: const EdgeInsets.all(30),
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     gradient: LinearGradient(
//                       colors: [Colors.green.shade200, Colors.green.shade400],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.green.withOpacity(0.3),
//                         blurRadius: 20,
//                         spreadRadius: 5,
//                         offset: const Offset(0, 8),
//                       ),
//                     ],
//                   ),
//                   child: Icon(Icons.eco, size: 100, color: Colors.green[900]),
//                 ),
//                 const SizedBox(height: 30),
//
//                 // Timeline steps
//                 _buildTimelineStep(
//                   icon: Icons.water_drop,
//                   title: "পর্যাপ্ত পানি",
//                   description: "মাটি হালকা ভেজা রাখুন। অতিরিক্ত পানি জমতে দেবেন না।",
//                   alignLeft: true,
//                 ),
//                 _buildArrow(),
//                 _buildTimelineStep(
//                   icon: Icons.wb_sunny,
//                   title: "সূর্যের আলো",
//                   description: "সকালের নরম রোদ দিন, বিকেলের তীব্র রোদ এড়ান।",
//                   alignLeft: false,
//                 ),
//                 _buildArrow(),
//                 _buildTimelineStep(
//                   icon: Icons.grass,
//                   title: "মাটি ও পুষ্টি",
//                   description: "উর্বর মাটি ও অল্প জৈব সার ব্যবহার করলে অঙ্কুর দ্রুত বৃদ্ধি পায়।",
//                   alignLeft: true,
//                 ),
//                 _buildArrow(),
//                 _buildTimelineStep(
//                   icon: Icons.bug_report,
//                   title: "রোগ ও পোকামাকড় থেকে সুরক্ষা",
//                   description: "ছোট পোকামাকড় ও রোগ থেকে অঙ্কুর রক্ষা করুন।",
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
//                       backgroundColor: Colors.green[700],
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                       elevation: 6,
//                       shadowColor: Colors.greenAccent,
//                     ),
//                     child: const Text(
//                       "➡️ পরবর্তী ধাপ",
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
//   // Timeline step builder with alternating alignment
//   Widget _buildTimelineStep({
//     required IconData icon,
//     required String title,
//     required String description,
//     required bool alignLeft,
//   }) {
//     final step = Container(
//       padding: const EdgeInsets.all(16),
//       width: 250,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 8,
//             offset: Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment:
//         alignLeft ? CrossAxisAlignment.start : CrossAxisAlignment.end,
//         children: [
//           Icon(icon, size: 30, color: Colors.green[700]),
//           const SizedBox(height: 8),
//           Text(
//             title,
//             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             description,
//             style: const TextStyle(fontSize: 14, color: Colors.black54, height: 1.4),
//             textAlign: alignLeft ? TextAlign.start : TextAlign.end,
//           ),
//         ],
//       ),
//     );
//
//     return Row(
//       mainAxisAlignment:
//       alignLeft ? MainAxisAlignment.start : MainAxisAlignment.end,
//       children: [step],
//     );
//   }
//
//   // Arrow connector between steps
//   Widget _buildArrow() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: Icon(Icons.arrow_downward, color: Colors.green[700], size: 28),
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
//
//
// // // import 'package:flutter/material.dart';
// // //
// // // class GrowthStage extends StatelessWidget {
// // //   const GrowthStage({super.key});
// // //
// // import 'package:flutter/material.dart';
// //
// // class GrowthStage extends StatelessWidget {
// //   const GrowthStage({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Container(
// //         width: double.infinity,
// //         height: double.infinity,
// //         decoration: const BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: [Color(0xFFD0F8E0), Color(0xFFA5D6A7)],
// //             begin: Alignment.topLeft,
// //             end: Alignment.bottomRight,
// //           ),
// //         ),
// //         child: SafeArea(
// //           child: SingleChildScrollView(
// //             padding: const EdgeInsets.all(16),
// //             child: Column(
// //               children: [
// //                 // Header with emoji
// //                 Row(
// //                   children: [
// //                     IconButton(
// //                       icon: const Icon(Icons.arrow_back, color: Colors.white),
// //                       onPressed: () => Navigator.pop(context),
// //                     ),
// //                     const SizedBox(width: 8),
// //                     const Text(
// //                       '🌱 অঙ্কুরোদ্গম ধাপ',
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
// //                 // Big circular icon in center
// //                 Container(
// //                   padding: const EdgeInsets.all(30),
// //                   decoration: BoxDecoration(
// //                     shape: BoxShape.circle,
// //                     gradient: LinearGradient(
// //                       colors: [Colors.green.shade200, Colors.green.shade400],
// //                       begin: Alignment.topLeft,
// //                       end: Alignment.bottomRight,
// //                     ),
// //                     boxShadow: [
// //                       BoxShadow(
// //                         color: Colors.green.withOpacity(0.3),
// //                         blurRadius: 20,
// //                         spreadRadius: 5,
// //                         offset: const Offset(0, 8),
// //                       ),
// //                     ],
// //                   ),
// //                   child: Icon(Icons.eco, size: 100, color: Colors.green[900]),
// //                 ),
// //                 const SizedBox(height: 30),
// //
// //                 // Growth steps (alternating containers)
// //                 _buildStep(
// //                   icon: Icons.water_drop,
// //                   title: "পর্যাপ্ত পানি",
// //                   description: "মাটি হালকা ভেজা রাখুন। অতিরিক্ত পানি জমতে দেবেন না।",
// //                   alignLeft: true,
// //                 ),
// //                 const SizedBox(height: 16),
// //                 _buildStep(
// //                   icon: Icons.wb_sunny,
// //                   title: "সূর্যের আলো",
// //                   description: "সকালের নরম রোদ দিন, বিকেলের তীব্র রোদ এড়ান।",
// //                   alignLeft: false,
// //                 ),
// //                 const SizedBox(height: 16),
// //                 _buildStep(
// //                   icon: Icons.grass,
// //                   title: "মাটি ও পুষ্টি",
// //                   description: "উর্বর মাটি ও অল্প জৈব সার ব্যবহার করলে অঙ্কুর দ্রুত বৃদ্ধি পায়।",
// //                   alignLeft: true,
// //                 ),
// //                 const SizedBox(height: 16),
// //                 _buildStep(
// //                   icon: Icons.bug_report,
// //                   title: "রোগ ও পোকামাকড় থেকে সুরক্ষা",
// //                   description: "ছোট পোকামাকড় ও রোগ থেকে অঙ্কুর রক্ষা করুন।",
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
// //                       backgroundColor: Colors.green[700],
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(14),
// //                       ),
// //                       elevation: 6,
// //                       shadowColor: Colors.greenAccent,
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
// //   // Step builder with alternating left/right alignment
// //   Widget _buildStep({
// //     required IconData icon,
// //     required String title,
// //     required String description,
// //     required bool alignLeft,
// //   }) {
// //     final stepContent = Container(
// //       padding: const EdgeInsets.all(16),
// //       width: 250,
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(16),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black12,
// //             blurRadius: 8,
// //             offset: const Offset(0, 4),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Icon(icon, size: 30, color: Colors.green[700]),
// //           const SizedBox(height: 8),
// //           Text(
// //             title,
// //             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
// //           ),
// //           const SizedBox(height: 4),
// //           Text(
// //             description,
// //             style: const TextStyle(fontSize: 14, color: Colors.black54, height: 1.4),
// //           ),
// //         ],
// //       ),
// //     );
// //
// //     return Row(
// //       mainAxisAlignment: alignLeft ? MainAxisAlignment.start : MainAxisAlignment.end,
// //       children: [stepContent],
// //     );
// //   }
// // }
// //
// //
// //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: AppBar(title: const Text('অঙ্কুরোদ্গম')),
// // //       body: Padding(
// // //         padding: const EdgeInsets.all(16),
// // //         child: Column(
// // //           children: [
// // //             Image.asset('assets/images/growth.png', height: 150),
// // //             const SizedBox(height: 20),
// // //             const Text(
// // //               'অঙ্কুর বের হলে পর্যাপ্ত পানি ও রোদ দিন।',
// // //               style: TextStyle(fontSize: 18),
// // //               textAlign: TextAlign.justify,
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
















// import 'package:flutter/material.dart';
//
// class GrowthStage extends StatelessWidget {
//   const GrowthStage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFFD0F8E0), Color(0xFFA5D6A7)],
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
//                       '🌱 অঙ্কুরোদ্গম ধাপ',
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
//                 // Centered circular icon
//                 Container(
//                   padding: const EdgeInsets.all(30),
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     gradient: LinearGradient(
//                       colors: [Colors.green.shade200, Colors.green.shade400],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.green.withOpacity(0.4),
//                         blurRadius: 20,
//                         spreadRadius: 5,
//                         offset: const Offset(0, 8),
//                       ),
//                     ],
//                   ),
//                   child: Icon(Icons.eco, size: 100, color: Colors.green[900]),
//                 ),
//                 const SizedBox(height: 30),
//
//                 // Timeline steps
//                 _buildTimelineStep(
//                   icon: Icons.water_drop,
//                   title: "পর্যাপ্ত পানি",
//                   description: "মাটি হালকা ভেজা রাখুন। অতিরিক্ত পানি জমতে দেবেন না।",
//                   alignLeft: true,
//                 ),
//                 _buildArrow(),
//                 _buildTimelineStep(
//                   icon: Icons.wb_sunny,
//                   title: "সূর্যের আলো",
//                   description: "সকালের নরম রোদ দিন, বিকেলের তীব্র রোদ এড়ান।",
//                   alignLeft: false,
//                 ),
//                 _buildArrow(),
//                 _buildTimelineStep(
//                   icon: Icons.grass,
//                   title: "মাটি ও পুষ্টি",
//                   description: "উর্বর মাটি ও অল্প জৈব সার ব্যবহার করলে অঙ্কুর দ্রুত বৃদ্ধি পায়।",
//                   alignLeft: true,
//                 ),
//                 _buildArrow(),
//                 _buildTimelineStep(
//                   icon: Icons.bug_report,
//                   title: "রোগ ও পোকামাকড় থেকে সুরক্ষা",
//                   description: "ছোট পোকামাকড় ও রোগ থেকে অঙ্কুর রক্ষা করুন।",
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
//                       backgroundColor: Colors.green[700],
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                       elevation: 6,
//                       shadowColor: Colors.greenAccent,
//                     ),
//                     child: const Text(
//                       "➡️ পরবর্তী ধাপ",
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
//   // Enhanced Timeline step card
//   Widget _buildTimelineStep({
//     required IconData icon,
//     required String title,
//     required String description,
//     required bool alignLeft,
//   }) {
//     final step = Container(
//       padding: const EdgeInsets.all(20),
//       width: 270,
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.white, Colors.green.shade100],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(24),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.green.withOpacity(0.2),
//             blurRadius: 12,
//             spreadRadius: 3,
//             offset: const Offset(0, 6),
//           ),
//         ],
//         border: Border.all(color: Colors.green.shade300, width: 1),
//       ),
//       child: Column(
//         crossAxisAlignment:
//         alignLeft ? CrossAxisAlignment.start : CrossAxisAlignment.end,
//         children: [
//           Icon(icon, size: 36, color: Colors.green[700]),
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
//       children: [step],
//     );
//   }
//
//   // Arrow connector
//   Widget _buildArrow() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: Icon(Icons.arrow_downward, color: Colors.green[700], size: 28),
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
//
//
//
// // import 'package:flutter/material.dart';
// //
// // class GrowthStage extends StatelessWidget {
// //   const GrowthStage({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Container(
// //         width: double.infinity,
// //         height: double.infinity,
// //         decoration: const BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: [Color(0xFFD0F8E0), Color(0xFFA5D6A7)],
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
// //                       '🌱 অঙ্কুরোদ্গম ধাপ',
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
// //                 // Centered circular icon
// //                 Container(
// //                   padding: const EdgeInsets.all(30),
// //                   decoration: BoxDecoration(
// //                     shape: BoxShape.circle,
// //                     gradient: LinearGradient(
// //                       colors: [Colors.green.shade200, Colors.green.shade400],
// //                       begin: Alignment.topLeft,
// //                       end: Alignment.bottomRight,
// //                     ),
// //                     boxShadow: [
// //                       BoxShadow(
// //                         color: Colors.green.withOpacity(0.3),
// //                         blurRadius: 20,
// //                         spreadRadius: 5,
// //                         offset: const Offset(0, 8),
// //                       ),
// //                     ],
// //                   ),
// //                   child: Icon(Icons.eco, size: 100, color: Colors.green[900]),
// //                 ),
// //                 const SizedBox(height: 30),
// //
// //                 // Timeline steps
// //                 _buildTimelineStep(
// //                   icon: Icons.water_drop,
// //                   title: "পর্যাপ্ত পানি",
// //                   description: "মাটি হালকা ভেজা রাখুন। অতিরিক্ত পানি জমতে দেবেন না।",
// //                   alignLeft: true,
// //                 ),
// //                 _buildArrow(),
// //                 _buildTimelineStep(
// //                   icon: Icons.wb_sunny,
// //                   title: "সূর্যের আলো",
// //                   description: "সকালের নরম রোদ দিন, বিকেলের তীব্র রোদ এড়ান।",
// //                   alignLeft: false,
// //                 ),
// //                 _buildArrow(),
// //                 _buildTimelineStep(
// //                   icon: Icons.grass,
// //                   title: "মাটি ও পুষ্টি",
// //                   description: "উর্বর মাটি ও অল্প জৈব সার ব্যবহার করলে অঙ্কুর দ্রুত বৃদ্ধি পায়।",
// //                   alignLeft: true,
// //                 ),
// //                 _buildArrow(),
// //                 _buildTimelineStep(
// //                   icon: Icons.bug_report,
// //                   title: "রোগ ও পোকামাকড় থেকে সুরক্ষা",
// //                   description: "ছোট পোকামাকড় ও রোগ থেকে অঙ্কুর রক্ষা করুন।",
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
// //                       backgroundColor: Colors.green[700],
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(14),
// //                       ),
// //                       elevation: 6,
// //                       shadowColor: Colors.greenAccent,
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
// //   // Timeline step builder with alternating alignment
// //   Widget _buildTimelineStep({
// //     required IconData icon,
// //     required String title,
// //     required String description,
// //     required bool alignLeft,
// //   }) {
// //     final step = Container(
// //       padding: const EdgeInsets.all(16),
// //       width: 250,
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(16),
// //         boxShadow: const [
// //           BoxShadow(
// //             color: Colors.black12,
// //             blurRadius: 8,
// //             offset: Offset(0, 4),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         crossAxisAlignment:
// //         alignLeft ? CrossAxisAlignment.start : CrossAxisAlignment.end,
// //         children: [
// //           Icon(icon, size: 30, color: Colors.green[700]),
// //           const SizedBox(height: 8),
// //           Text(
// //             title,
// //             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
// //           ),
// //           const SizedBox(height: 4),
// //           Text(
// //             description,
// //             style: const TextStyle(fontSize: 14, color: Colors.black54, height: 1.4),
// //             textAlign: alignLeft ? TextAlign.start : TextAlign.end,
// //           ),
// //         ],
// //       ),
// //     );
// //
// //     return Row(
// //       mainAxisAlignment:
// //       alignLeft ? MainAxisAlignment.start : MainAxisAlignment.end,
// //       children: [step],
// //     );
// //   }
// //
// //   // Arrow connector between steps
// //   Widget _buildArrow() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 8),
// //       child: Icon(Icons.arrow_downward, color: Colors.green[700], size: 28),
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
// //
// //
// //
// //
// // // // import 'package:flutter/material.dart';
// // // //
// // // // class GrowthStage extends StatelessWidget {
// // // //   const GrowthStage({super.key});
// // // //
// // // import 'package:flutter/material.dart';
// // //
// // // class GrowthStage extends StatelessWidget {
// // //   const GrowthStage({super.key});
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       body: Container(
// // //         width: double.infinity,
// // //         height: double.infinity,
// // //         decoration: const BoxDecoration(
// // //           gradient: LinearGradient(
// // //             colors: [Color(0xFFD0F8E0), Color(0xFFA5D6A7)],
// // //             begin: Alignment.topLeft,
// // //             end: Alignment.bottomRight,
// // //           ),
// // //         ),
// // //         child: SafeArea(
// // //           child: SingleChildScrollView(
// // //             padding: const EdgeInsets.all(16),
// // //             child: Column(
// // //               children: [
// // //                 // Header with emoji
// // //                 Row(
// // //                   children: [
// // //                     IconButton(
// // //                       icon: const Icon(Icons.arrow_back, color: Colors.white),
// // //                       onPressed: () => Navigator.pop(context),
// // //                     ),
// // //                     const SizedBox(width: 8),
// // //                     const Text(
// // //                       '🌱 অঙ্কুরোদ্গম ধাপ',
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
// // //                 // Big circular icon in center
// // //                 Container(
// // //                   padding: const EdgeInsets.all(30),
// // //                   decoration: BoxDecoration(
// // //                     shape: BoxShape.circle,
// // //                     gradient: LinearGradient(
// // //                       colors: [Colors.green.shade200, Colors.green.shade400],
// // //                       begin: Alignment.topLeft,
// // //                       end: Alignment.bottomRight,
// // //                     ),
// // //                     boxShadow: [
// // //                       BoxShadow(
// // //                         color: Colors.green.withOpacity(0.3),
// // //                         blurRadius: 20,
// // //                         spreadRadius: 5,
// // //                         offset: const Offset(0, 8),
// // //                       ),
// // //                     ],
// // //                   ),
// // //                   child: Icon(Icons.eco, size: 100, color: Colors.green[900]),
// // //                 ),
// // //                 const SizedBox(height: 30),
// // //
// // //                 // Growth steps (alternating containers)
// // //                 _buildStep(
// // //                   icon: Icons.water_drop,
// // //                   title: "পর্যাপ্ত পানি",
// // //                   description: "মাটি হালকা ভেজা রাখুন। অতিরিক্ত পানি জমতে দেবেন না।",
// // //                   alignLeft: true,
// // //                 ),
// // //                 const SizedBox(height: 16),
// // //                 _buildStep(
// // //                   icon: Icons.wb_sunny,
// // //                   title: "সূর্যের আলো",
// // //                   description: "সকালের নরম রোদ দিন, বিকেলের তীব্র রোদ এড়ান।",
// // //                   alignLeft: false,
// // //                 ),
// // //                 const SizedBox(height: 16),
// // //                 _buildStep(
// // //                   icon: Icons.grass,
// // //                   title: "মাটি ও পুষ্টি",
// // //                   description: "উর্বর মাটি ও অল্প জৈব সার ব্যবহার করলে অঙ্কুর দ্রুত বৃদ্ধি পায়।",
// // //                   alignLeft: true,
// // //                 ),
// // //                 const SizedBox(height: 16),
// // //                 _buildStep(
// // //                   icon: Icons.bug_report,
// // //                   title: "রোগ ও পোকামাকড় থেকে সুরক্ষা",
// // //                   description: "ছোট পোকামাকড় ও রোগ থেকে অঙ্কুর রক্ষা করুন।",
// // //                   alignLeft: false,
// // //                 ),
// // //                 const SizedBox(height: 30),
// // //
// // //                 // Next Step button
// // //                 SizedBox(
// // //                   width: double.infinity,
// // //                   child: ElevatedButton(
// // //                     onPressed: () {},
// // //                     style: ElevatedButton.styleFrom(
// // //                       padding: const EdgeInsets.symmetric(vertical: 18),
// // //                       backgroundColor: Colors.green[700],
// // //                       shape: RoundedRectangleBorder(
// // //                         borderRadius: BorderRadius.circular(14),
// // //                       ),
// // //                       elevation: 6,
// // //                       shadowColor: Colors.greenAccent,
// // //                     ),
// // //                     child: const Text(
// // //                       "➡️ পরবর্তী ধাপ",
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
// // //   // Step builder with alternating left/right alignment
// // //   Widget _buildStep({
// // //     required IconData icon,
// // //     required String title,
// // //     required String description,
// // //     required bool alignLeft,
// // //   }) {
// // //     final stepContent = Container(
// // //       padding: const EdgeInsets.all(16),
// // //       width: 250,
// // //       decoration: BoxDecoration(
// // //         color: Colors.white,
// // //         borderRadius: BorderRadius.circular(16),
// // //         boxShadow: [
// // //           BoxShadow(
// // //             color: Colors.black12,
// // //             blurRadius: 8,
// // //             offset: const Offset(0, 4),
// // //           ),
// // //         ],
// // //       ),
// // //       child: Column(
// // //         crossAxisAlignment: CrossAxisAlignment.start,
// // //         children: [
// // //           Icon(icon, size: 30, color: Colors.green[700]),
// // //           const SizedBox(height: 8),
// // //           Text(
// // //             title,
// // //             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
// // //           ),
// // //           const SizedBox(height: 4),
// // //           Text(
// // //             description,
// // //             style: const TextStyle(fontSize: 14, color: Colors.black54, height: 1.4),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //
// // //     return Row(
// // //       mainAxisAlignment: alignLeft ? MainAxisAlignment.start : MainAxisAlignment.end,
// // //       children: [stepContent],
// // //     );
// // //   }
// // // }
// // //
// // //
// // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       appBar: AppBar(title: const Text('অঙ্কুরোদ্গম')),
// // // //       body: Padding(
// // // //         padding: const EdgeInsets.all(16),
// // // //         child: Column(
// // // //           children: [
// // // //             Image.asset('assets/images/growth.png', height: 150),
// // // //             const SizedBox(height: 20),
// // // //             const Text(
// // // //               'অঙ্কুর বের হলে পর্যাপ্ত পানি ও রোদ দিন।',
// // // //               style: TextStyle(fontSize: 18),
// // // //               textAlign: TextAlign.justify,
// // // //             ),
// // // //           ],
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }
