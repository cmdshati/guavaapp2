import 'package:flutter/material.dart';
import 'package:guava_app/stage/screen/nursing_stage.dart';

class DiseaseStage extends StatefulWidget {
  const DiseaseStage({super.key});

  @override
  State<DiseaseStage> createState() => _DiseaseStageState();
}

class _DiseaseStageState extends State<DiseaseStage>
    with TickerProviderStateMixin {
  final List<Map<String, String>> diseases = [
    {
      "name": "পাতা মোচড়ানো",
      "image": "assets/images/leaf_curl.png",
      "solution":
      "এই রোগে পাতা মোচড়ানো ও কুঁকড়ে যায়। সমাধান: আক্রান্ত পাতা তুলে ফেলতে হবে এবং নিয়মিত জৈব কীটনাশক ব্যবহার করতে হবে।"
    },
    {
      "name": "পাতার দাগ রোগ",
      "image": "assets/images/leaf_spot.png",
      "solution":
      "পাতায় বাদামী বা কালো দাগ পড়ে। সমাধান: পাতা পরিষ্কার রাখতে হবে এবং তামাযুক্ত ছত্রাকনাশক ব্যবহার করা যেতে পারে।"
    },
    {
      "name": "ফল পচা রোগ",
      "image": "assets/images/fruit_rot.png",
      "solution":
      "ফলে দাগ পড়ে এবং ধীরে ধীরে পচে যায়। সমাধান: আক্রান্ত ফল দ্রুত সংগ্রহ করে নষ্ট করতে হবে এবং গাছে ছত্রাকনাশক ব্যবহার করতে হবে।"
    },
    {
      "name": "গাছের শিকড় পচা",
      "image": "assets/images/root_knot.png",
      "solution":
      "শিকড় পচে গাছ শুকিয়ে যায়। সমাধান: মাটি শুকনো রাখতে হবে, পানি জমে থাকতে দেওয়া যাবে না। প্রয়োজনে জৈব ছত্রাকনাশক ব্যবহার করতে হবে।"
    },
    {
      "name": "পাতায় সাদা দাগ",
      "image": "assets/images/white_spot.png",
      "solution":
      "পাতায় ছোট ছোট সাদা দাগ দেখা যায়। সমাধান: আক্রান্ত পাতা ফেলে দিন এবং প্রয়োজনে সালফারযুক্ত ছত্রাকনাশক ব্যবহার করুন।"
    },
    {
      "name": "পাতার গুটি রোগ",
      "image": "assets/images/leaf_gall.png",
      "solution":
      "পাতার মধ্যে গুটি গুটি ফুলে ওঠে। সমাধান: গুটি হওয়া পাতা সংগ্রহ করে নষ্ট করতে হবে এবং প্রয়োজনে জৈব কীটনাশক ব্যবহার করতে হবে।"
    },
    {
      "name": "ফলের গুটি রোগ",
      "image": "assets/images/fruit_spot.png",
      "solution":
      "ফলের গায়ে গুটি গুটি দাগ দেখা যায়। সমাধান: আক্রান্ত ফল আলাদা করে ফেলুন এবং প্রয়োজনে ছত্রাকনাশক ব্যবহার করুন।"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("পেয়ারা গাছের রোগসমূহ"),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: diseases.length,
        itemBuilder: (context, index) {
          final disease = diseases[index];

          // প্রতিটি index অনুযায়ী ভিন্ন gradient
          final gradients = [
            [Colors.green.shade200, Colors.green.shade50],
            [Colors.orange.shade200, Colors.orange.shade50],
            [Colors.red.shade200, Colors.red.shade50],
            [Colors.brown.shade200, Colors.brown.shade50],
            [Colors.blue.shade200, Colors.blue.shade50],
            [Colors.purple.shade200, Colors.purple.shade50],
            [Colors.teal.shade200, Colors.teal.shade50],
          ];
          final gradient = gradients[index % gradients.length];

          // Animation Controller
          final controller = AnimationController(
            vsync: this,
            duration: const Duration(milliseconds: 700),
          );
          final animation = Tween<Offset>(
            begin: const Offset(0.3, 0),
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: controller,
            curve: Curves.easeOut,
          ));
          final fadeAnimation =
          CurvedAnimation(parent: controller, curve: Curves.easeIn);

          controller.forward();

          return SlideTransition(
            position: animation,
            child: FadeTransition(
              opacity: fadeAnimation,
              child: Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                elevation: 6,
                margin: const EdgeInsets.symmetric(vertical: 12),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: gradient,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        disease["name"]!,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          disease["image"]!,
                          height: 150,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        disease["solution"]!,
                        style: const TextStyle(fontSize: 16),
                        textAlign: TextAlign.justify,
                      ),


                      const SizedBox(height: 30),

                      // Next Step button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder:
                                    (context)=>const NursingStage()));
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
        },
      ),
    );
  }
}









// import 'package:flutter/material.dart';
//
// class DiseaseStage extends StatelessWidget {
//   const DiseaseStage({super.key});
//
//   final List<Map<String, String>> diseases = const [
//     {
//       "name": "পাতা মোচড়ানো",
//       "image": "assets/images/leaf_curl.png",
//       "solution":
//       "এই রোগে পাতা মোচড়ানো ও কুঁকড়ে যায়। সমাধান: আক্রান্ত পাতা তুলে ফেলতে হবে এবং নিয়মিত জৈব কীটনাশক ব্যবহার করতে হবে।"
//     },
//     {
//       "name": "পাতার দাগ রোগ",
//       "image": "assets/images/leaf_spot.png",
//       "solution":
//       "পাতায় বাদামী বা কালো দাগ পড়ে। সমাধান: পাতা পরিষ্কার রাখতে হবে এবং তামাযুক্ত ছত্রাকনাশক ব্যবহার করা যেতে পারে।"
//     },
//     {
//       "name": "ফল পচা রোগ",
//       "image": "assets/images/fruit_rot.png",
//       "solution":
//       "ফলে দাগ পড়ে এবং ধীরে ধীরে পচে যায়। সমাধান: আক্রান্ত ফল দ্রুত সংগ্রহ করে নষ্ট করতে হবে এবং গাছে ছত্রাকনাশক ব্যবহার করতে হবে।"
//     },
//     {
//       "name": "গাছের শিকড় পচা",
//       "image": "assets/images/root_knot.png",
//       "solution":
//       "শিকড় পচে গাছ শুকিয়ে যায়। সমাধান: মাটি শুকনো রাখতে হবে, পানি জমে থাকতে দেওয়া যাবে না। প্রয়োজনে জৈব ছত্রাকনাশক ব্যবহার করতে হবে।"
//     },
//     {
//       "name": "পাতায় সাদা দাগ",
//       "image": "assets/images/white_spot.png",
//       "solution":
//       "পাতার উপরে ছোট সাদা সাদা দাগ দেখা যায়। সমাধান: গাছ পরিষ্কার রাখতে হবে এবং প্রয়োজনে ফাঙ্গিসাইড স্প্রে করতে হবে।"
//     },
//     {
//       "name": "পাতায় গুটি গুটি হওয়া",
//       "image": "assets/images/leaf_gall.png",
//       "solution":
//       "পাতা মোটা ও গুটি গুটি হয়ে যায়। সমাধান: আক্রান্ত পাতা অপসারণ করুন এবং প্রয়োজনে কীটনাশক ব্যবহার করুন।"
//     },
//     {
//       "name": "ফলে গুটি গুটি হওয়া",
//       "image": "assets/images/fruit_spot.png",
//       "solution":
//       "ফলে ছোট ছোট গুটি তৈরি হয়, ফল বিকৃত হয়। সমাধান: আক্রান্ত ফল নষ্ট করুন এবং মাইটনাশক স্প্রে করুন।"
//     },
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("পেয়ারা গাছের রোগসমূহ"),
//         backgroundColor: Colors.green,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: diseases.length,
//         itemBuilder: (context, index) {
//           final disease = diseases[index];
//           return Card(
//             shape:
//             RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//             elevation: 5,
//             margin: const EdgeInsets.symmetric(vertical: 10),
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     disease["name"]!,
//                     style: const TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.green,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(12),
//                     child: Image.asset(
//                       disease["image"]!,
//                       height: 150,
//                       width: double.infinity,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     disease["solution"]!,
//                     style: const TextStyle(fontSize: 16),
//                     textAlign: TextAlign.justify,
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//
//
//
//
//
