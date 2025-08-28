// import 'package:flutter/material.dart';

// class DashboardPage extends StatelessWidget {
//   const DashboardPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           // Top App Bar Section
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//             decoration: const BoxDecoration(
//               color: Color(0xFF0D47A1),
//             ),
//             child: Row(
//               children: [
//                 const CircleAvatar(
//                   radius: 24,
//                   backgroundImage: AssetImage("assets/avatar.png"), // your profile image
//                 ),
//                 const SizedBox(width: 12),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: const [
//                     Text(
//                       "Hi XYZ !",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     SizedBox(height: 4),
//                     Text(
//                       "Class - VIII | Roll no - 27",
//                       style: TextStyle(
//                         color: Colors.white70,
//                         fontSize: 14,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),

//           // Banner Image
//           Container(
//             margin: const EdgeInsets.all(12),
//             width: double.infinity,
//             height: 140,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(12),
//               image: const DecorationImage(
//                 image: AssetImage("assets/banner.png"), // your banner image
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),

//           // Grid Section
//           Expanded(
//             child: GridView.count(
//               crossAxisCount: 2,
//               padding: const EdgeInsets.all(12),
//               mainAxisSpacing: 12,
//               crossAxisSpacing: 12,
//               childAspectRatio: 1.1,
//               children: [
//                 _buildDashboardCard("Child Overview", Icons.person, Colors.orange),
//                 _buildDashboardCard("Attendance Monitoring", Icons.calendar_today, Colors.orange),
//                 _buildDashboardCard("Notice Board", Icons.campaign, Colors.cyan),
//                 _buildDashboardCard("Events", Icons.event, Colors.cyan),
//                 _buildDashboardCard("Home work", Icons.home, Colors.red),
//                 _buildDashboardCard("Assignments", Icons.assignment, Colors.red),
//                 _buildDashboardCard("Study Material", Icons.book, Colors.pink),
//                 _buildDashboardCard("Exams", Icons.text_snippet, Colors.pink),
//                 _buildDashboardCard("Fees Management", Icons.account_balance_wallet, Colors.amber),
//                 _buildDashboardCard("Results", Icons.bar_chart, Colors.amber),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Reusable Dashboard Card Widget
//   static Widget _buildDashboardCard(String title, IconData icon, Color underlineColor) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 6,
//             offset: const Offset(2, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, size: 36, color: Colors.black87),
//           const SizedBox(height: 8),
//           Text(
//             title,
//             textAlign: TextAlign.center,
//             style: const TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w500,
//               color: Colors.black87,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Container(
//             height: 4,
//             width: 60,
//             decoration: BoxDecoration(
//               color: underlineColor,
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import '../../../../customwidget/dashbardcard.dart';

// Import your pages here
// import 'child_overview_page.dart';
import 'attendance_page.dart';
import 'homework_page.dart';
import 'exam_schedule_page.dart';
import 'results_page.dart';
import 'notice_board_page.dart';
import 'fees_details_page.dart';
// import 'updates_page.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard")),
      body: GridView.count(
        crossAxisCount: 2,
        padding: EdgeInsets.all(12),
        crossAxisSpacing: 30,
        mainAxisSpacing: 30,
        children: [
          DashboardCard(
            title: "Child Overview",
            icon: Icons.person,
            color: Colors.orange,
            // onTap: () {
            //   Navigator.push(
            //     context,
            //     // MaterialPageRoute(builder: (context) => ChildOverviewPage()),
            //   );
            // },
          ),
          DashboardCard(
            title: "Attendance Monitoring",
            icon: Icons.access_time,
            color: Colors.orange,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AttendancePage()),
              );
            },
          ),
          DashboardCard(
            title: "Homework & Assignments",
            icon: Icons.note,
            color: Colors.teal,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomeworkPage()),
              );
            },
          ),
          DashboardCard(
            title: "Exam & Test Schedule",
            icon: Icons.assignment,
            color: Colors.teal,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ExamSchedulePage(),
                ),
              );
            },
          ),
          DashboardCard(
            title: "Results & Progress Reports",
            icon: Icons.assignment,
            color: Colors.pink,
           onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ResultsPage()),
              );
            },
          ),
          DashboardCard(
            title: "Noticeboard & Events",
            icon: Icons.assignment,
            color: Colors.pink,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NoticeBoardPage()),
              );
            },
          ),
          DashboardCard(
            title: "Fee Management",
            icon: Icons.assignment,
            color: const Color.fromARGB(255, 255, 142, 179),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FeesDetailsPage()),
              );
            },
          ),
          DashboardCard(
            title: "Updates",
            icon: Icons.assignment,
            color: const Color.fromARGB(255, 255, 142, 179),
            // onTap: () {
            //   Navigator.push(
            //     context,
            //     MaterialPageRoute(builder: (context) => ResultsPage()),
            //   );
            // },
          ),
        ],
      ),
    );
  }
}
