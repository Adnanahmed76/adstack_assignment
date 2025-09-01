import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool wished = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      // 👉 drawer only for mobile
      drawer: isMobile ? _mobileDrawer() : null,
      appBar: isMobile
          ? AppBar(title: const Text("Dashboard")) // appbar only for mobile
          : null,
      body: Row(
        children: [
          if (!isMobile) _sideMenu(), // sidebar only for tablet/web
          // 👇 main content area
          Expanded(
            flex: 3,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _topBanner(),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: _projects()),
                      const SizedBox(width: 16),
                      Expanded(child: _topCreators()),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _performanceChart(),
                  if (isMobile) ...[
                    // 👈 extra info directly below for mobile
                    const SizedBox(height: 16),
                    _calendar(),
                    const SizedBox(height: 16),
                    _todayBirthday(),
                    const SizedBox(height: 16),
                    _anniversary(),
                  ],
                ],
              ),
            ),
          ),

          // 👉 right panel only for tablet/web
          if (!isMobile)
            Expanded(
              flex: 1,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _calendar(),
                    const SizedBox(height: 16),
                    _todayBirthday(),
                    const SizedBox(height: 16),
                    _anniversary(),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  // 👇 Drawer with ONLY dashboard for mobile
  Widget _mobileDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: const [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.deepPurple),
            child: Text(
              "Menu",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          ListTile(leading: Icon(Icons.dashboard), title: Text("Dashboard")),
        ],
      ),
    );
  }

  // 👇 Sidebar with all options (tablet/web)
  Widget _sideMenu() {
    return Container(
      width: 200,
      color: Colors.grey.shade100,
      child: Column(
        children: const [
          DrawerHeader(child: Text("Menu", style: TextStyle(fontSize: 20))),
          ListTile(leading: Icon(Icons.dashboard), title: Text("Dashboard")),
          ListTile(leading: Icon(Icons.people), title: Text("Employees")),
          ListTile(leading: Icon(Icons.settings), title: Text("Settings")),
        ],
      ),
    );
  }

  // 👇 Example widgets
  Widget _topBanner() => Container(
    height: 150,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      gradient: const LinearGradient(
        colors: [Colors.deepPurple, Colors.blueAccent],
      ),
    ),
    child: const Center(
      child: Text(
        "Top Rating Project",
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
    ),
  );

  Widget _projects() => Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Projects",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          ListTile(title: Text("Hospital App"), subtitle: Text("On Progress")),
          ListTile(title: Text("E-Commerce"), subtitle: Text("Completed")),
        ],
      ),
    ),
  );

  Widget _topCreators() => Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Top Creators",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text("Adnan Ahmed"),
            subtitle: Text("Flutter Dev"),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text("Ali Khan"),
            subtitle: Text("Backend Dev"),
          ),
        ],
      ),
    ),
  );

  Widget _performanceChart() => Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: SizedBox(
      height: 200,
      child: Center(child: Text("Chart Placeholder")),
    ),
  );

  Widget _calendar() => Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: const SizedBox(
      height: 150,
      child: Center(child: Text("Calendar Widget")),
    ),
  );

  Widget _todayBirthday() => Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text("Today Birthday 🎂", style: TextStyle(fontSize: 18)),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              setState(() => wished = !wished);
            },
            child: Text(wished ? "Wished 🎉" : "Send Wishes"),
          ),
        ],
      ),
    ),
  );

  Widget _anniversary() => Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: const [
          Text("Work Anniversaries 🏆", style: TextStyle(fontSize: 18)),
          SizedBox(height: 8),
          ListTile(title: Text("Sara Khan - 3 years")),
          ListTile(title: Text("Owais Ali - 1 year")),
        ],
      ),
    ),
  );
}
