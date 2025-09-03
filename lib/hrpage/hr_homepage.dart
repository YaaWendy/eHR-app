import 'package:flutter/material.dart';
import '../hrchat.dart';
import '../login_page.dart';
import '../screens/family_page.dart';
import '../screens/incentive_page.dart';
import '../screens/leave_page.dart';
import '../screens/logout.dart';
import '../screens/my_drawer_header.dart';
import '../screens/others_page.dart';
import '../screens/qualification_page.dart';
import 'hrdashboard.dart';

class HRHomePage extends StatefulWidget {
  final DrawerSection currentPage;
  final dynamic data;

  const HRHomePage({super.key, required this.currentPage, required this.data});

  @override
  _HRHomePageState createState() => _HRHomePageState();
}

class _HRHomePageState extends State<HRHomePage> {
  var currentPage = DrawerSection.hrdashboard;
  bool _isFabOpen = false;

  void _toggleFab() {
    setState(() {
      _isFabOpen = !_isFabOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
   StatefulWidget container = HRDashboard(data: widget.data, imgUrl: '');

if (currentPage == DrawerSection.leave) {
  container = const LeavePage();
} else if (currentPage == DrawerSection.qualification) {
  container = const QualificationPage();
} else if (currentPage == DrawerSection.family) {
  container = const FamilyPage();
} else if (currentPage == DrawerSection.Incentives) {
  container = const IncentivePage();
} else if (currentPage == DrawerSection.others) {
  container = const OtherPage();
} else if (currentPage == DrawerSection.logout) {
  container = const Logout();
}

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      appBar: AppBar(
        backgroundColor: Colors.green[700],
        title: const Text(
          "Dashboard",
          style: TextStyle(fontSize: 16),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: container,
      drawer: Drawer(
        child: Container(
          child: Column(
            children: [
              const MyHeaderDrawer(),
              const SizedBox(
                height: 20,
              ),
              MyDrawerList(),
            ],
          ),
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: _isFabOpen ? 150.0 : 0.0,
            child: Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  FloatingActionButton(
                    child: const Icon(Icons.message),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const HRChat(data: [],)
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10.0),
                  FloatingActionButton(
                    child: const Icon(Icons.notifications_active),
                    onPressed: () {
                      
                    },
                  ),
                  const SizedBox(height:20.0)
                ],
              ),
            ),
          ),
          FloatingActionButton(
            onPressed: _toggleFab,
            child: Icon(
              _isFabOpen ? Icons.close : Icons.add,
            ),
          ),

       //  ListView.builder(
       //    itemCount: 1,
          // physics: BouncingScrollPhysics(),
       //    itemBuilder: (context, index) {
       //    return HRChat();
       //    }
       //
       // ),

        ],
      ),
    );
  }

  Widget MyDrawerList() {
    return Container(
      padding: const EdgeInsets.only(
        top: 15,
      ),
      child: Column(
        children: [
          menuItem(1, "Dashboard", Icons.house_rounded,
              currentPage == DrawerSection.hrdashboard ? true : false),
          menuItem(2, "Leave", Icons.send_time_extension,
              currentPage == DrawerSection.leave ? true : false),
          const Divider(
            thickness: 1,
          ),
          menuItem(3, "Qualification", Icons.school,
              currentPage == DrawerSection.qualification ? true : false),
          menuItem(4, "Family", Icons.family_restroom,
              currentPage == DrawerSection.family ? true : false),
          menuItem(5, "Incentives", Icons.money_outlined,
              currentPage == DrawerSection.Incentives ? true : false),
          const Divider(
            thickness: 1,
          ),
          menuItem(6, "Others", Icons.devices_other,
              currentPage == DrawerSection.others ? true : false),
          menuItem(7, "Logout", Icons.logout,
              currentPage == DrawerSection.logout ? true : false),
        ],
      ),
    );
  }

  Widget menuItem(int id, String title, IconData icon, bool selected) {
    return Material(
      color: selected ? Colors.grey[300] : Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.pop(context);
          setState(() {
            if (id == 1) {
              currentPage = DrawerSection.hrdashboard;
            } else if (id == 2) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LeavePage()),
              );
            } else if (id == 3) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const QualificationPage()),
              );
            } else if (id == 4) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FamilyPage()),
              );
            } else if (id == 5) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const IncentivePage()),
              );
            } else if (id == 6) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const OtherPage()),
              );
            } else if (id == 7) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            }
          });
        },
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Row(
            children: [
              Expanded(
                child: Icon(
                  icon,
                  size: 20,
                  color: Colors.black,
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

    );
  }
}

enum DrawerSection {
  hrdashboard,
  leave,
  qualification,
  family,
  Incentives,
  others,
  logout,
}
