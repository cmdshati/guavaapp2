import 'package:flutter/material.dart';
import 'package:guava_app/lifecyclescreen.dart';

class ConsumeStage extends StatelessWidget {
  const ConsumeStage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFD0F8CE), Color(0xFFA5D6A7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // AppBar-like title with emoji
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      '🍃 সুস্থ জীবনের জন্য পেয়ারা',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Image with rounded corners
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'assets/images/consume1.jpg',
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 24),

                // Fancy gradient info cards
                _buildGradientCard(
                  icon: Icons.clean_hands,
                  title: "খাওয়ার আগে পরিষ্কার করুন",
                  description: "পেয়ারা খাওয়ার আগে পরিষ্কার পানি দিয়ে ভালোভাবে ধুয়ে নিন।",
                  color: Colors.green,
                ),
                const SizedBox(height: 12),

                _buildGradientCard(
                  icon: Icons.restaurant,
                  title: "খাওয়ার উপায়",
                  description: "সরাসরি কাঁচা অবস্থায় খাওয়া যায়।",
                  color: Colors.orange,
                ),
                const SizedBox(height: 12),

                _buildGradientCard(
                  icon: Icons.favorite,
                  title: "স্বাদ ও গুণাগুণ",
                  description: "পাকা পেয়ারা মিষ্টি ও রসালো, কাঁচা পেয়ারায় থাকে হালকা টক স্বাদ।",
                  color: Colors.redAccent,
                ),
                const SizedBox(height: 12),

                _buildGradientCard(
                  icon: Icons.health_and_safety,
                  title: "স্বাস্থ্য উপকারিতা",
                  description: "ভিটামিন সি, ফাইবার ও অ্যান্টিঅক্সিডেন্ট সমৃদ্ধ, যা রোগ প্রতিরোধ ক্ষমতা বাড়ায়।",
                  color: Colors.blueAccent,
                ),
                const SizedBox(height: 12),

                _buildGradientCard(
                  icon: Icons.local_drink,
                  title: "বিভিন্ন খাবারে ব্যবহার",
                  description: "জুস, চাটনি ও সালাদ হিসেবেও খাওয়া যায়।",
                  color: Colors.purple,
                ),
                const SizedBox(height: 12),

                _buildGradientCard(
                  icon: Icons.check_circle,
                  title: "খাওয়ার পরিমাণ",
                  description: "প্রতিদিন ১-২টি পেয়ারা খেলে হজম ভালো হয়।",
                  color: Colors.teal,
                ),
                const SizedBox(height: 30),

                // Footer message
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Text(
                    "✨ সুস্থ জীবনের জন্য প্রতিদিন পেয়ারা খান ✨",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),

                // Next Step button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder:
                          (context)=>LifecycleScreen()));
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
                        letterSpacing: 0.5,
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

  // Gradient Info Card with vertical stripe and icon circle
  Widget _buildGradientCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [color.withOpacity(0.1), Colors.white],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Vertical color bar
          Container(
            width: 6,
            height: 90,
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Icon circle
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.2),
            ),
            child: Icon(icon, size: 28, color: color),
          ),
          const SizedBox(width: 12),
          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


// import 'package:flutter/material.dart';
//
// class ConsumeStage extends StatelessWidget {
//   const ConsumeStage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFFD0F8CE), Color(0xFFA5D6A7)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: SafeArea(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // AppBar-like title with emoji
//                 Row(
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.arrow_back, color: Colors.white),
//                       onPressed: () => Navigator.pop(context),
//                     ),
//                     const SizedBox(width: 8),
//                     const Text(
//                       '🍃 সুস্থ জীবনের জন্য পেয়ারা',
//                       style: TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 20),
//
//                 // Image with rounded corners
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(20),
//                   child: Image.asset(
//                     'assets/images/consume1.jpg',
//                     height: 220,
//                     width: double.infinity,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 const SizedBox(height: 24),
//
//                 // Info Cards
//                 _buildFancyCard(
//                   icon: Icons.clean_hands,
//                   title: "খাওয়ার আগে পরিষ্কার করুন",
//                   description: "পেয়ারা খাওয়ার আগে পরিষ্কার পানি দিয়ে ভালোভাবে ধুয়ে নিন।",
//                   color: Colors.green,
//                 ),
//                 const SizedBox(height: 12),
//
//                 _buildFancyCard(
//                   icon: Icons.restaurant,
//                   title: "খাওয়ার উপায়",
//                   description: "সরাসরি কাঁচা অবস্থায় খাওয়া যায়।",
//                   color: Colors.orange,
//                 ),
//                 const SizedBox(height: 12),
//
//                 _buildFancyCard(
//                   icon: Icons.favorite,
//                   title: "স্বাদ ও গুণাগুণ",
//                   description: "পাকা পেয়ারা মিষ্টি ও রসালো, কাঁচা পেয়ারায় থাকে হালকা টক স্বাদ।",
//                   color: Colors.redAccent,
//                 ),
//                 const SizedBox(height: 12),
//
//                 _buildFancyCard(
//                   icon: Icons.health_and_safety,
//                   title: "স্বাস্থ্য উপকারিতা",
//                   description: "ভিটামিন সি, ফাইবার ও অ্যান্টিঅক্সিডেন্ট সমৃদ্ধ, যা রোগ প্রতিরোধ ক্ষমতা বাড়ায়।",
//                   color: Colors.blueAccent,
//                 ),
//                 const SizedBox(height: 12),
//
//                 _buildFancyCard(
//                   icon: Icons.local_drink,
//                   title: "বিভিন্ন খাবারে ব্যবহার",
//                   description: "জুস, চাটনি ও সালাদ হিসেবেও খাওয়া যায়।",
//                   color: Colors.purple,
//                 ),
//                 const SizedBox(height: 12),
//
//                 _buildFancyCard(
//                   icon: Icons.check_circle,
//                   title: "খাওয়ার পরিমাণ",
//                   description: "প্রতিদিন ১-২টি পেয়ারা খেলে হজম ভালো হয়।",
//                   color: Colors.teal,
//                 ),
//                 const SizedBox(height: 30),
//
//                 // Footer message
//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: Colors.green.shade100,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: const [
//                       BoxShadow(
//                         color: Colors.black12,
//                         blurRadius: 8,
//                         offset: Offset(0, 4),
//                       ),
//                     ],
//                   ),
//                   child: const Text(
//                     "✨ সুস্থ জীবনের জন্য প্রতিদিন পেয়ারা খান ✨",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.green,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//
//                 // Next Step button
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: () {
//                       // Navigate to next step
//                     },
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
//                         letterSpacing: 0.5,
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
//   // Fancy Info Card with vertical color bar and icon circle
//   Widget _buildFancyCard({
//     required IconData icon,
//     required String title,
//     required String description,
//     required Color color,
//   }) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           // Vertical color bar
//           Container(
//             width: 6,
//             height: 80,
//             decoration: BoxDecoration(
//               color: color,
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(16),
//                 bottomLeft: Radius.circular(16),
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           // Icon circle
//           Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: color.withOpacity(0.2),
//             ),
//             child: Icon(icon, size: 28, color: color),
//           ),
//           const SizedBox(width: 12),
//           // Texts
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   description,
//                   style: const TextStyle(
//                     fontSize: 14,
//                     color: Colors.black54,
//                     height: 1.4,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//
// // import 'package:flutter/material.dart';
// //
// // class ConsumeStage extends StatelessWidget {
// //   const ConsumeStage({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Container(
// //         width: double.infinity,
// //         height: double.infinity,
// //         decoration: const BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: [Color(0xFFD0F8CE), Color(0xFFA5D6A7)],
// //             begin: Alignment.topLeft,
// //             end: Alignment.bottomRight,
// //           ),
// //         ),
// //         child: SafeArea(
// //           child: SingleChildScrollView(
// //             padding: const EdgeInsets.all(16),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 // AppBar-like title with emoji
// //                 Row(
// //                   children: [
// //                     IconButton(
// //                       icon: const Icon(Icons.arrow_back, color: Colors.white),
// //                       onPressed: () => Navigator.pop(context),
// //                     ),
// //                     const SizedBox(width: 8),
// //                     const Text(
// //                       '🍃 সুস্থ জীবনের জন্য পেয়ারা',
// //                       style: TextStyle(
// //                         fontSize: 22,
// //                         fontWeight: FontWeight.bold,
// //                         color: Colors.black,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //                 const SizedBox(height: 20),
// //
// //                 // Image with rounded corners
// //                 ClipRRect(
// //                   borderRadius: BorderRadius.circular(20),
// //                   child: Image.asset(
// //                     'assets/images/consume1.jpg',
// //                     height: 220,
// //                     width: double.infinity,
// //                     fit: BoxFit.cover,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 24),
// //
// //                 // Info Cards
// //                 _buildInfoCard(
// //                   icon: Icons.clean_hands,
// //                   title: "খাওয়ার আগে পরিষ্কার করুন",
// //                   description: "পেয়ারা খাওয়ার আগে পরিষ্কার পানি দিয়ে ভালোভাবে ধুয়ে নিন।",
// //                   color: Colors.green,
// //                 ),
// //                 const SizedBox(height: 12),
// //
// //                 _buildInfoCard(
// //                   icon: Icons.restaurant,
// //                   title: "খাওয়ার উপায়",
// //                   description: "সরাসরি কাঁচা অবস্থায় খাওয়া যায়।",
// //                   color: Colors.orange,
// //                 ),
// //                 const SizedBox(height: 12),
// //
// //                 _buildInfoCard(
// //                   icon: Icons.favorite,
// //                   title: "স্বাদ ও গুণাগুণ",
// //                   description: "পাকা পেয়ারা মিষ্টি ও রসালো, কাঁচা পেয়ারায় থাকে হালকা টক স্বাদ।",
// //                   color: Colors.redAccent,
// //                 ),
// //                 const SizedBox(height: 12),
// //
// //                 _buildInfoCard(
// //                   icon: Icons.health_and_safety,
// //                   title: "স্বাস্থ্য উপকারিতা",
// //                   description: "ভিটামিন সি, ফাইবার ও অ্যান্টিঅক্সিডেন্ট সমৃদ্ধ, যা রোগ প্রতিরোধ ক্ষমতা বাড়ায়।",
// //                   color: Colors.blueAccent,
// //                 ),
// //                 const SizedBox(height: 12),
// //
// //                 _buildInfoCard(
// //                   icon: Icons.local_drink,
// //                   title: "বিভিন্ন খাবারে ব্যবহার",
// //                   description: "জুস, চাটনি ও সালাদ হিসেবেও খাওয়া যায়।",
// //                   color: Colors.purple,
// //                 ),
// //                 const SizedBox(height: 12),
// //
// //                 _buildInfoCard(
// //                   icon: Icons.check_circle,
// //                   title: "খাওয়ার পরিমাণ",
// //                   description: "প্রতিদিন ১-২টি পেয়ারা খেলে হজম ভালো হয়।",
// //                   color: Colors.teal,
// //                 ),
// //                 const SizedBox(height: 30),
// //
// //                 // Footer message
// //                 Container(
// //                   width: double.infinity,
// //                   padding: const EdgeInsets.all(16),
// //                   decoration: BoxDecoration(
// //                     color: Colors.green.shade100,
// //                     borderRadius: BorderRadius.circular(16),
// //                     boxShadow: const [
// //                       BoxShadow(
// //                         color: Colors.black12,
// //                         blurRadius: 8,
// //                         offset: Offset(0, 4),
// //                       ),
// //                     ],
// //                   ),
// //                   child: const Text(
// //                     "✨ সুস্থ জীবনের জন্য প্রতিদিন পেয়ারা খান ✨",
// //                     style: TextStyle(
// //                       fontSize: 16,
// //                       fontWeight: FontWeight.bold,
// //                       color: Colors.green,
// //                     ),
// //                     textAlign: TextAlign.center,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 20),
// //
// //                 // Next Step button
// //                 SizedBox(
// //                   width: double.infinity,
// //                   child: ElevatedButton(
// //                     onPressed: () {
// //                       // Navigate to next step
// //                     },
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
// //                         letterSpacing: 0.5,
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
// //   // Info Card builder with custom icon color
// //   Widget _buildInfoCard({
// //     required IconData icon,
// //     required String title,
// //     required String description,
// //     required Color color,
// //   }) {
// //     return Card(
// //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
// //       elevation: 4,
// //       shadowColor: color.withOpacity(0.3),
// //       child: Padding(
// //         padding: const EdgeInsets.all(14),
// //         child: Row(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Icon(icon, size: 32, color: color),
// //             const SizedBox(width: 12),
// //             Expanded(
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     title,
// //                     style: const TextStyle(
// //                       fontSize: 16,
// //                       fontWeight: FontWeight.bold,
// //                       color: Colors.black87,
// //                     ),
// //                   ),
// //                   const SizedBox(height: 4),
// //                   Text(
// //                     description,
// //                     style: const TextStyle(
// //                       fontSize: 14,
// //                       color: Colors.black54,
// //                       height: 1.4,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// //
// //
// //
