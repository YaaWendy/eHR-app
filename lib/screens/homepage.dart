import 'package:demo1/login_page.dart';
import 'package:demo1/screens/chat_list.dart';
import 'package:flutter/material.dart';
import 'dashboard.dart';
import 'incentive_page.dart';
import 'logout.dart';
import 'others_page.dart';
import 'qualification_page.dart';
import 'family_page.dart';
import 'leave_page.dart';
import 'my_drawer_header.dart';

class HomePage extends StatefulWidget {
  final DrawerSections currentPage;
  final dynamic data;

  const HomePage({super.key, required this.currentPage, required this.data});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var currentPage = DrawerSections.dashboard;
  // var data = DrawerSections.dashboard;

 @override
Widget build(BuildContext context) {
  StatefulWidget container = Dashboard(data: widget.data, imgUrl: '');

  if (currentPage == DrawerSections.leave) {
    container = const LeavePage();
  } else if (currentPage == DrawerSections.qualification) {
    container = const QualificationPage();
  } else if (currentPage == DrawerSections.family) {
    container = const FamilyPage();
  } else if (currentPage == DrawerSections.Incentives) {
    container = const IncentivePage();
  } else if (currentPage == DrawerSections.others) {
    container = const OtherPage();
  } else if (currentPage == DrawerSections.logout) {
    container = const Logout();
  }

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      appBar: AppBar(
        backgroundColor: Colors.green[700],
        title: const Text("Dashboard", style: TextStyle(fontSize: 16),),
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
              // ElevatedButton(onPressed: (){},
              // child: const Text('Logout'))
            ],
          ),
        ),
      ),
       floatingActionButton: FloatingActionButton(
         child: const Icon(Icons.message),
         onPressed: (){
           Navigator.push(context, MaterialPageRoute(builder: (context) => ChatList(data: widget.data),
           ),
           );
         },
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
              currentPage == DrawerSections.dashboard ? true : false),
          menuItem(2, "Leave", Icons.send_time_extension,
                currentPage == DrawerSections.leave ? true : false),
          const Divider(
            thickness: 1,
          ),
          menuItem(3, "Qualification", Icons.school,
              currentPage == DrawerSections.qualification ? true : false),
          menuItem(4, "Family", Icons.family_restroom,
              currentPage == DrawerSections.family ? true : false),
          menuItem(5, "Incentives", Icons.money_outlined,
              currentPage == DrawerSections.Incentives ? true : false),
          const Divider(
            thickness: 1,
          ),

          menuItem(6, "Others", Icons.devices_other,
              currentPage == DrawerSections.others ? true : false),
          menuItem(7, "Logout", Icons.logout,
              currentPage == DrawerSections.logout ? true : false),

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
              currentPage = DrawerSections.dashboard;
            } else if (id == 2) {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const LeavePage()));
            } else if (id == 3) {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const QualificationPage()));
            } else if (id == 4) {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const FamilyPage()));
            } else if (id == 5) {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const IncentivePage()));
            } else if (id == 6) {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const OtherPage()));
            } else if (id == 7) {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen()));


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

enum DrawerSections {
  dashboard,
  leave,
  qualification,
  family,
  Incentives,
  others,
  logout,
}





