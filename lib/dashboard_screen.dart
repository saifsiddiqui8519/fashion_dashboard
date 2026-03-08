import 'package:fashion_dashboard/app_colors.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with TickerProviderStateMixin {
  String period = "Month";
  int navIndex = 0;

  late TabController tabController;

  @override
  void initState() {
    tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: const Icon(Icons.menu, color: Colors.black),
        title: const Text("Dashboard", style: TextStyle(color: Colors.black)),
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),

          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),

            child: Column(
              children: [
                progressSection(),

                const SizedBox(height: 20),

                periodSelector(),

                const SizedBox(height: 20),

                tabsSection(),

                const SizedBox(height: 20),

                tokenCard(),

                const SizedBox(height: 30),

                tipsSection(),

                const SizedBox(height: 30),

                achievementsSection(),

                const SizedBox(height: 30),

                inviteBanner(),

                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),

      /// BOTTOM NAVIGATION
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),

        child: BottomNavigationBar(
          currentIndex: navIndex,

          backgroundColor: Colors.white,
          elevation: 0,

          type: BottomNavigationBarType.fixed,

          selectedItemColor: const Color(0xffF5B800),
          unselectedItemColor: Colors.grey,

          selectedLabelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),

          unselectedLabelStyle: const TextStyle(fontSize: 12),

          onTap: (index) {
            setState(() {
              navIndex = index;
            });
          },

          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              activeIcon: Icon(Icons.dashboard),
              label: "Dashboard",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.timeline_outlined),
              activeIcon: Icon(Icons.timeline),
              label: "Activity",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: "Profile",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              activeIcon: Icon(Icons.settings),
              label: "Settings",
            ),
          ],
        ),
      ),
    );
  }

  /// TIP CARD

  Widget tipCard(String title, String desc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Row(
        children: [
          Container(
            height: 42,
            width: 42,

            decoration: BoxDecoration(
              color: const Color(0xFFF5B800),
              borderRadius: BorderRadius.circular(10),
            ),

            child: const Icon(Icons.lightbulb, color: Colors.white, size: 22),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A1A),
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  desc,
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ACHIEVEMENT

  Widget achievement(bool unlocked) {
    return Container(
      margin: const EdgeInsets.only(right: 10),

      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 14),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),

        border: Border.all(
          color: unlocked ? const Color(0xFFF5B800) : Colors.grey.shade300,
          width: 1.0,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 36,
            width: 36,

            decoration: BoxDecoration(
              color: unlocked ? const Color(0xFFFFF4CC) : Colors.grey.shade200,

              shape: BoxShape.circle,
            ),

            child: Icon(
              unlocked ? Icons.star : Icons.lock,
              color: unlocked ? const Color(0xFFF5B800) : Colors.grey,
              size: 20,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            unlocked ? "Unlocked" : "Locked",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: unlocked ? const Color(0xFF1A1A1A) : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget periodButton(String value) {
    final isActive = period == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          period = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFF5B800) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          value,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget progressSection() {
    return SizedBox(
      height: 170,
      width: 170,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(170, 170),
            painter: ProgressRingPainter(),
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                "Overall Progress",
                style: TextStyle(fontSize: 12, color: Color(0xFF1A1A1A)),
              ),

              SizedBox(height: 4),

              Text(
                "75%",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A1A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget periodSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            children: [
              periodButton("Week"),
              periodButton("Month"),
              periodButton("Year"),
            ],
          ),
        ),
      ],
    );
  }

  Widget tabsSection() {
    return TabBar(
      controller: tabController,
      labelColor: const Color(0xffF5B800),
      unselectedLabelColor: Colors.grey,
      indicatorColor: const Color(0xffF5B800),
      tabs: const [
        Tab(text: "Tokens Earned"),
        Tab(text: "My Closet"),
      ],
    );
  }

  Widget tokenCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "2,500",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A1A),
                ),
              ),

              SizedBox(height: 4),

              Text(
                "Tokens",
                style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 14),
              ),
            ],
          ),

          Container(
            height: 40,
            width: 40,

            decoration: const BoxDecoration(
              color: Color(0xFFF5B800),
              shape: BoxShape.circle,
            ),

            child: const Icon(Icons.attach_money, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget tipsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Insightful Tips",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        tipCard("Stay Active", "Complete tasks daily to earn more tokens."),
        tipCard("Invite Friends", "Earn rewards by inviting your friends."),
      ],
    );
  }

  Widget achievementsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Achievements",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              achievement(true),
              achievement(true),
              achievement(false),
              achievement(false),
            ],
          ),
        ),
      ],
    );
  }

  Widget inviteBanner() {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: const Color(0xffFEF0DC),
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TITLE
          const Text(
            "Invite Friends",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A1A),
            ),
          ),

          const SizedBox(height: 6),

          /// DESCRIPTION
          const Text(
            "Invite your friends and earn rewards together.",
            style: TextStyle(fontSize: 14, color: Colors.black54),
          ),

          const SizedBox(height: 16),

          /// BUTTON
          SizedBox(
            width: double.infinity,

            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffF5B800),

                padding: const EdgeInsets.symmetric(vertical: 14),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),

              onPressed: () {},

              child: const Text(
                "Invite Now",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProgressRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final stroke = 22.0;

    final rect = Rect.fromLTWH(
      stroke / 2,
      stroke / 2,
      size.width - stroke,
      size.height - stroke,
    );

    final greyPaint = Paint()
      ..color = const Color(0xFFE5E5E5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;

    canvas.drawArc(rect, 0, 2 * 3.1416, false, greyPaint);

    final colors = [
      const Color(0xFFE53935), // red
      const Color(0xFF43A047), // green
      const Color(0xFF1E88E5), // blue
      const Color(0xFF8E24AA), // purple
    ];

    double startAngle = -3.1416 / 2;
    final sweep = (2 * 3.1416 * 0.75) / 4;

    for (var color in colors) {
      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(rect, startAngle, sweep, false, paint);

      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
