import 'package:flutter/material.dart';

import 'dashboard_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "FashionTech Dashboard",
      theme: ThemeData(
        fontFamily: "DM Sans",
        scaffoldBackgroundColor: const Color(0xffFAF7F2),
      ),
      home: const DashboardScreen(),
    );
  }
}

// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       theme: ThemeData(),
//       debugShowCheckedModeBanner: false,
//       home: const DashboardScreen(),
//     );
//   }
// }
//
// class DashboardScreen extends StatefulWidget {
//   const DashboardScreen({super.key});
//
//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }
//
// class _DashboardScreenState extends State<DashboardScreen>
//     with TickerProviderStateMixin {
//   String period = "Month";
//   int navIndex = 0;
//
//   late TabController tabController;
//
//   @override
//   void initState() {
//     tabController = TabController(length: 2, vsync: this);
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffFAF7F2),
//
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         centerTitle: true,
//         leading: const Icon(Icons.menu, color: Colors.black),
//         title: const Text("Dashboard", style: TextStyle(color: Colors.black)),
//       ),
//
//       body: Center(
//         child: ConstrainedBox(
//           constraints: const BoxConstraints(maxWidth: 430),
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 // Progress Ring
//                 const SizedBox(height: 20),
//                 SizedBox(
//                   height: 150,
//                   child: Stack(
//                     alignment: Alignment.center,
//                     children: [
//                       SizedBox(
//                         height: 120,
//                         width: 120,
//                         child: CircularProgressIndicator(
//                           value: .75,
//                           strokeWidth: 12,
//                           backgroundColor: Colors.grey.shade200,
//                           valueColor: const AlwaysStoppedAnimation(
//                             Colors.green,
//                           ),
//                         ),
//                       ),
//                       const Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text(
//                             "Overall Progress",
//                             style: TextStyle(fontSize: 12),
//                           ),
//                           Text(
//                             "75%",
//                             style: TextStyle(
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 // Dropdown
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 6,
//                       ),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(30),
//                         color: Colors.white,
//                       ),
//                       child: DropdownButton<String>(
//                         value: period,
//                         underline: const SizedBox(),
//                         items: ["Week", "Month", "Year"]
//                             .map(
//                               (e) => DropdownMenuItem(value: e, child: Text(e)),
//                             )
//                             .toList(),
//                         onChanged: (value) {
//                           setState(() {
//                             period = value!;
//                           });
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 // Tabs
//                 TabBar(
//                   controller: tabController,
//                   labelColor: const Color(0xffF5B800),
//                   unselectedLabelColor: Colors.grey,
//                   indicatorColor: const Color(0xffF5B800),
//                   tabs: const [
//                     Tab(text: "Tokens Earned"),
//                     Tab(text: "My Closet"),
//                   ],
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 // Token Card
//                 Card(
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   elevation: 3,
//                   child: ListTile(
//                     title: const Text(
//                       "2,500",
//                       style: TextStyle(
//                         fontSize: 28,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     subtitle: const Text("Tokens"),
//                     trailing: const Icon(
//                       Icons.monetization_on,
//                       color: Colors.amber,
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(height: 30),
//
//                 // Tips Section
//                 const Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text(
//                     "Insightful Tips",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//
//                 const SizedBox(height: 10),
//
//                 tipCard(
//                   "Stay Active",
//                   "Complete tasks daily to earn more tokens.",
//                 ),
//
//                 tipCard(
//                   "Invite Friends",
//                   "Earn rewards by inviting your friends.",
//                 ),
//
//                 const SizedBox(height: 30),
//
//                 // Achievements
//                 const Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text(
//                     "Achievements",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//
//                 const SizedBox(height: 10),
//
//                 SingleChildScrollView(
//                   scrollDirection: Axis.horizontal,
//                   child: Row(
//                     children: [
//                       achievement(true),
//                       achievement(true),
//                       achievement(false),
//                       achievement(false),
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(height: 30),
//
//                 // Invite Banner
//                 Container(
//                   padding: const EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     color: const Color(0xffFEF0DC),
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         "Invite Friends",
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       const Text(
//                         "Invite your friends and earn rewards together.",
//                       ),
//                       const SizedBox(height: 12),
//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: const Color(0xffF5B800),
//                           ),
//                           onPressed: () {},
//                           child: const Text("Invite Now"),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(height: 80),
//               ],
//             ),
//           ),
//         ),
//       ),
//
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: navIndex,
//         selectedItemColor: const Color(0xffF5B800),
//         onTap: (index) {
//           setState(() {
//             navIndex = index;
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.dashboard),
//             label: "Dashboard",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.timeline),
//             label: "Activity",
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.settings),
//             label: "Settings",
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget tipCard(String title, String desc) {
//     return Card(
//       child: ListTile(
//         leading: Container(
//           height: 40,
//           width: 40,
//           decoration: BoxDecoration(
//             color: Colors.amber,
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: const Icon(Icons.lightbulb, color: Colors.white),
//         ),
//         title: Text(title),
//         subtitle: Text(desc),
//       ),
//     );
//   }
//
//   Widget achievement(bool unlocked) {
//     return Container(
//       margin: const EdgeInsets.only(right: 10),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: unlocked ? Colors.amber : Colors.grey),
//       ),
//       child: Column(
//         children: [
//           Icon(
//             unlocked ? Icons.star : Icons.lock,
//             color: unlocked ? Colors.amber : Colors.grey,
//           ),
//           const SizedBox(height: 4),
//           Text(
//             unlocked ? "Unlocked" : "Locked",
//             style: const TextStyle(fontSize: 12),
//           ),
//         ],
//       ),
//     );
//   }
// }
