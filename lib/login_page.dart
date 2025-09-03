import 'dart:convert';
import 'package:demo1/sharedpref.dart';
import 'package:demo1/screens/homepage.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import 'hrpage/hr_homepage.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late String errormsg;
  late bool error, showprogress, success;
  late bool _isPasswordVisible = false;
  late String staff_id, password;
  final _formKey = GlobalKey<FormState>();
  var logger = Logger();

  final TextEditingController _staff_id = TextEditingController();
  late final TextEditingController _password = TextEditingController();

  startLogin(BuildContext context) async {
    String apiurl = "http://192.168.137.232/ehumanis/staff_login.php"; 
    print(staff_id);
    print(password);

    var response = await http.post(Uri.parse(apiurl), body: {
      'staff_id': staff_id, 
      'password': password,  
    });

    logger.d(response.body);
    if (response.statusCode == 200) {
      var jsondata = json.decode(response.body);

      if (jsondata is Map<String, dynamic>) {
        if (jsondata.containsKey("success") && jsondata["success"]) {
          setState(() {
            error = false;    
            success = true;
          });

          String sId = jsondata["s_id"].toString();
          SharedPref.getInstance().then((sharedPref) {
            sharedPref.storeSId(sId);
          });

          String staffId = jsondata["staff_id"].toString();
          SharedPref.getInstance().then((sharedPref) {
            sharedPref.storeStaff(staffId);
          });

          String stationID = jsondata["station_id"].toString();
          SharedPref.getInstance().then((sharedPref) {
            sharedPref.storeStationID(stationID);
          });

          String divisionID = jsondata["division_id"].toString();
          SharedPref.getInstance().then((sharedPref) {
            sharedPref.storeDivisionID(divisionID);
          });

          String regionID = jsondata["region_id"].toString();
          SharedPref.getInstance().then((sharedPref) {
            sharedPref.storeRegionID(regionID);
          });

          String userRole = jsondata["user_role"].toString();
          SharedPref.getInstance().then((sharedPref) {
            sharedPref.storeUserRole(userRole);
          });

          String idHr = jsondata["id_hr"].toString();
          SharedPref.getInstance().then((sharedPref) {
            sharedPref.storeIdHr(idHr);
          });

          String name = jsondata["firstname"].toString();
          SharedPref.getInstance().then((sharedPref) {
            sharedPref.storeName(name);
          });

            if(userRole == '6' ){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) => HomePage(currentPage: DrawerSections.dashboard, data: jsondata['data']),
                ),
              );
            }else if(userRole == '5' || userRole == '4' || userRole == '3'){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) => HRHomePage(currentPage: DrawerSection.hrdashboard, data: jsondata['data']),
                ),
              );
            }

        } else {
          if (jsondata.containsKey("error")) {
            setState(() {
              error = true;   
              success = false;
              errormsg = jsondata["message"];
            });
          }
        }
      } else {
       setState(() {
          error = false;
          errormsg = "Invalid response format";
        });
      }
    }
  }

  @override
  void initState() {
    SharedPref.initialize(); 
    staff_id = "";
    password = "";
    errormsg = "";
    error = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 50),
            child:
            // Container(
            //     height: 180,
            //     width: 180,
            //     child: Image.asset('assets/images/Fc.jpg')
            // ),
            CircleAvatar(
              backgroundColor: Colors.amber,
              radius: 50,
              child: Image.asset('assets/images/Fc.jpg'),
            )
          ),
          const Center(child: Text('eHUMANIS', style: TextStyle(fontSize: 30, color: Colors.green))
          ),
          Form(
            key: _formKey,
            child:
            Padding(
              padding: const EdgeInsets.only(left: 40, right: 40, top: 40),
              child: Column(
                children: [
                  TextFormField(
                    controller: _staff_id,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Enter StaffID",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.account_circle_rounded),
                    ),
                    validator: (value) {
                      if (value!.isNotEmpty && value.length > 1) {
                        return null;
                      } else if (value.isEmpty) {
                        return 'enter staff_id';
                      } else {
                        return null;
                      }
                    },
                    onChanged: (value){
                
                      staff_id = value;
                    },
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: TextFormField(
                        controller: _password,
                        keyboardType: TextInputType.visiblePassword,
                        obscureText: !_isPasswordVisible,
                        decoration: InputDecoration(
                          labelText: "Enter Password",
                          border: const OutlineInputBorder(),
                          prefixIcon: const Icon(Icons.lock),
                          suffixIcon: IconButton(
                            icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off),
                            onPressed: () {
                              setState(() {
                                _isPasswordVisible = !_isPasswordVisible;
                              });
                            },
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Enter Password';
                          } else if (value.length < 5) {
                            return 'Enter at least 5 characters';
                          } else {
                            return null;
                          }
                        },
                      onChanged: (value) {
                       
                        password = value;
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Container(
                    height: 45,
                    width: 500,
                    decoration: const BoxDecoration(
                      // borderRadius: BorderRadius.circular(100),
                      gradient: LinearGradient(colors: [Colors.green, Colors.green]),
                    ),
                    child: MaterialButton(
                      onPressed: (() {
                        if (!_formKey.currentState!.validate()) {
                          return;
                        }
                        print('Password :${_password.text}');
                        startLogin(context);
                      }),
                      child: const Text("Login", style: TextStyle(fontSize: 20, color: Colors.white)),
                    ),

                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}









