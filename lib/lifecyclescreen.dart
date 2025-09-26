import 'package:flutter/material.dart';
import 'stage/screen/soil_stage.dart';
import 'stage/screen/seed_stage.dart';
import 'stage/screen/weather_stage.dart';
import 'stage/screen/growth_stage.dart';
import 'stage/screen/disease_stage.dart';
import 'stage/screen/nursing_stage.dart';
import 'stage/screen/ripe_stage.dart';
import 'stage/screen/collection_stage.dart';
import 'stage/screen/sell_stage.dart';
import 'stage/screen/store_stage.dart';
import 'stage/screen/consume_stage.dart';

class GuavaStage {
  final String title;
  final IconData icon;
  final String description;

  GuavaStage(this.title, this.icon, this.description);
}

class LifecycleScreen extends StatelessWidget {
  final List<GuavaStage> stages = [
    GuavaStage('মাটি', Icons.terrain, 'দোঁআশ ও বেলে দোঁআশ মাটি পেয়ারা চাষের জন্য উপযোগী।'),
    GuavaStage('বীজ', Icons.grass, 'উচ্চ ফলনশীল জাতের স্বাস্থ্যবান বীজ ব্যবহার করুন।'),
    GuavaStage('আবহাওয়া', Icons.wb_sunny, 'উষ্ণ ও আর্দ্র আবহাওয়া পেয়ারা চাষের জন্য উপযুক্ত।'),
    GuavaStage('অঙ্কুরোদ্গম', Icons.eco, 'অঙ্কুর বের হলে পর্যাপ্ত পানি ও রোদ দিন।'),
    GuavaStage('রোগ', Icons.bug_report, 'পাতা মোচড়ানো, দাগ ও ফল পচা রোগে সংক্রমণ ঘটে।'),
    GuavaStage('পরিচর্যা', Icons.water, 'সার, পানি ও আগাছা নিয়ন্ত্রণে নিয়মিত পরিচর্যা করুন।'),
    GuavaStage('পাকা ফল', Icons.local_florist, 'ফল হালকা হলুদ রঙ ধারণ করলে পাকার উপযুক্ত।'),
    GuavaStage('সংগ্রহ', Icons.shopping_bag, 'ফল সাবধানে কেটে সংগ্রহ করুন।'),
    GuavaStage('বিক্রি', Icons.store, 'বাজারে বা পাইকারি হাটে বিক্রি করুন।'),
    GuavaStage('সংরক্ষণ', Icons.ac_unit, 'ঠান্ডা ও শুকনো স্থানে সংরক্ষণ করুন।'),
    GuavaStage('খাওয়া', Icons.restaurant, 'পরিষ্কার করে কেটে কিংবা কাঁচা অবস্থায় খাওয়া যায়।'),
  ];

  LifecycleScreen({super.key});

  Widget getStageScreen(String title) {
    switch (title) {
      case 'মাটি':
        return const SoilStage();
      case 'বীজ':
        return const SeedStage();
      case 'আবহাওয়া':
        return const WeatherStage();
      case 'অঙ্কুরোদ্গম':
        return const GrowthStage();
      case 'রোগ':
        return const DiseaseStage();
      case 'পরিচর্যা':
        return const NursingStage();
      case 'পাকা ফল':
        return const RipeStage();
      case 'সংগ্রহ':
        return const CollectionStage();
      case 'বিক্রি':
        return const SellStage();
      case 'সংরক্ষণ':
        return const StoreStage();
      case 'খাওয়া':
        return const ConsumeStage();
      default:
        return const Scaffold(
          body: Center(child: Text('No page found')),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text(
            'পেয়ারা চক্র',
            style: TextStyle(color: Colors.white),
          ),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.green.shade200, Colors.green.shade700],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Stack(
            children: [
              Image.asset(
                'assets/images/guava.jpeg',
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
              ),
              const Positioned(
                top: 30,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    Text(
                      'পেয়ারা চাষে সমৃদ্ধি,',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            color: Colors.black54,
                            offset: Offset(1, 1),
                            blurRadius: 2,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: Text(
                        'কৃষকের স্বপ্ন পূরণ!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black54,
                              offset: Offset(1, 1),
                              blurRadius: 2,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              physics: const AlwaysScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1,
              ),
              itemCount: stages.length,
              itemBuilder: (context, index) {
                final stage = stages[index];
                return StageTile(
                  stage: stage,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => getStageScreen(stage.title),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class StageTile extends StatefulWidget {
  final GuavaStage stage;
  final VoidCallback onTap;

  const StageTile({required this.stage, required this.onTap, super.key});

  @override
  State<StageTile> createState() => _StageTileState();
}

class _StageTileState extends State<StageTile> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            gradient: isHovered
                ? LinearGradient(
              colors: [Colors.green.shade100, Colors.green.shade300],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
                : LinearGradient(
              colors: [Colors.green.shade200, Colors.green.shade50],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
                color: isHovered ? Colors.green.shade900 : Colors.green.shade700,
                width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: isHovered ? 8 : 4,
                offset: const Offset(2, 2),
              )
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animated icon size
              AnimatedScale(
                scale: isHovered ? 1.3 : 1.0, // hover এ 30% বড় হবে
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  widget.stage.icon,
                  size: 50,
                  color: isHovered ? Colors.green.shade900 : Colors.green.shade800,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                widget.stage.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isHovered ? Colors.green.shade900 : Colors.green.shade900,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}






// import 'package:flutter/material.dart';
//
// // Import all stage screens
// import 'stage/screen/soil_stage.dart';
// import 'stage/screen/seed_stage.dart';
// import 'stage/screen/weather_stage.dart';
// import 'stage/screen/growth_stage.dart';
// import 'stage/screen/disease_stage.dart';
// import 'stage/screen/nursing_stage.dart';
// import 'stage/screen/ripe_stage.dart';
// import 'stage/screen/collection_stage.dart';
// import 'stage/screen/sell_stage.dart';
// import 'stage/screen/store_stage.dart';
// import 'stage/screen/consume_stage.dart';
//
// class GuavaStage {
//   final String title;
//   final IconData icon;
//   final String description; // stage information
//
//   GuavaStage(this.title, this.icon, this.description);
// }
//
// class LifecycleScreen extends StatelessWidget {
//   final List<GuavaStage> stages = [
//     GuavaStage('মাটি', Icons.terrain, 'দোঁআশ ও বেলে দোঁআশ মাটি পেয়ারা চাষের জন্য উপযোগী।'),
//     GuavaStage('বীজ', Icons.grass, 'উচ্চ ফলনশীল জাতের স্বাস্থ্যবান বীজ ব্যবহার করুন।'),
//     GuavaStage('আবহাওয়া', Icons.wb_sunny, 'উষ্ণ ও আর্দ্র আবহাওয়া পেয়ারা চাষের জন্য উপযুক্ত।'),
//     GuavaStage('অঙ্কুরোদ্গম', Icons.eco, 'অঙ্কুর বের হলে পর্যাপ্ত পানি ও রোদ দিন।'),
//     GuavaStage('রোগ', Icons.bug_report, 'পাতা মোচড়ানো, দাগ ও ফল পচা রোগে সংক্রমণ ঘটে।'),
//     GuavaStage('পরিচর্যা', Icons.water, 'সার, পানি ও আগাছা নিয়ন্ত্রণে নিয়মিত পরিচর্যা করুন।'),
//     GuavaStage('পাকা ফল', Icons.local_florist, 'ফল হালকা হলুদ রঙ ধারণ করলে পাকার উপযুক্ত।'),
//     GuavaStage('সংগ্রহ', Icons.shopping_bag, 'ফল সাবধানে কেটে সংগ্রহ করুন।'),
//     GuavaStage('বিক্রি', Icons.store, 'বাজারে বা পাইকারি হাটে বিক্রি করুন।'),
//     GuavaStage('সংরক্ষণ', Icons.ac_unit, 'ঠান্ডা ও শুকনো স্থানে সংরক্ষণ করুন।'),
//     GuavaStage('খাওয়া', Icons.restaurant, 'পরিষ্কার করে কেটে কিংবা কাঁচা অবস্থায় খাওয়া যায়।'),
//   ];
//
//   LifecycleScreen({super.key});
//
//   // Map stage title to corresponding screen
//   Widget getStageScreen(String title) {
//     switch (title) {
//       case 'মাটি':
//         return const SoilStage();
//       case 'বীজ':
//         return const SeedStage();
//       case 'আবহাওয়া':
//         return const WeatherStage();
//       case 'অঙ্কুরোদ্গম':
//         return const GrowthStage();
//       case 'রোগ':
//         return const DiseaseStage();
//       case 'পরিচর্যা':
//         return const NursingStage();
//       case 'পাকা ফল':
//         return const RipeStage();
//       case 'সংগ্রহ':
//         return const CollectionStage();
//       case 'বিক্রি':
//         return const SellStage();
//       case 'সংরক্ষণ':
//         return const StoreStage();
//       case 'খাওয়া':
//         return const ConsumeStage();
//       default:
//         return const Scaffold(
//           body: Center(child: Text('No page found')),
//         );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Center(
//           child: Text(
//             'পেয়ারা চক্র',
//             style: TextStyle(color: Colors.white),
//           ),
//         ),
//         flexibleSpace: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.green.shade200, Colors.green.shade700],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//       ),
//       body: Column(
//         children: [
//           // Top Image with overlay text
//           Stack(
//             children: [
//               Image.asset(
//                 'assets/images/guava.jpeg',
//                 width: double.infinity,
//                 height: 180,
//                 fit: BoxFit.cover,
//               ),
//               const Positioned(
//                 top: 30,
//                 left: 0,
//                 right: 0,
//                 child: Column(
//                   children: [
//                     Text(
//                       'পেয়ারা চাষে সমৃদ্ধি,',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                         shadows: [
//                           Shadow(
//                             color: Colors.black54,
//                             offset: Offset(1, 1),
//                             blurRadius: 2,
//                           ),
//                         ],
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(left: 20),
//                       child: Text(
//                         'কৃষকের স্বপ্ন পূরণ!',
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                           shadows: [
//                             Shadow(
//                               color: Colors.black54,
//                               offset: Offset(1, 1),
//                               blurRadius: 2,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           // Grid of stages with tap
//           Expanded(
//             child: GridView.builder(
//               padding: const EdgeInsets.all(12),
//               physics: const AlwaysScrollableScrollPhysics(),
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 12,
//                 mainAxisSpacing: 12,
//                 childAspectRatio: 1,
//               ),
//               itemCount: stages.length,
//               itemBuilder: (context, index) {
//                 final stage = stages[index];
//                 return GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => getStageScreen(stage.title),
//                       ),
//                     );
//                   },
//                   child: Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [Colors.green.shade200, Colors.green.shade50],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       borderRadius: BorderRadius.circular(14),
//                       border: Border.all(color: Colors.green.shade700, width: 1.5),
//                       boxShadow: const [
//                         BoxShadow(
//                           color: Colors.black12,
//                           blurRadius: 4,
//                           offset: Offset(2, 2),
//                         )
//                       ],
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(stage.icon, size: 50, color: Colors.green.shade800),
//                         const SizedBox(height: 10),
//                         Text(
//                           stage.title,
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.green.shade900,
//                           ),
//                           textAlign: TextAlign.center,
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
