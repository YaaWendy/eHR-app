import 'dart:convert';

List<User>
userFromMap(String str) => List<User>.from(json.decode(str).map((x) => User.fromMap(x)));

String userToMap(List<User> data) => json.encode(List<dynamic>.from(data.map((x) => x.toMap())));
class User {
  User({
    required this.fullname,
    required this.gender,
    required this.station_name,
    required this.division_name,
    required this.unit_name,
    required this.staff_id,
    required this.dob,
    required this.marital_status,
    required this.department_name,
    required this.district_name,
    required this.region_name,
    required this.hometown,
  });

  String fullname;
  String gender;
  String station_name;
  String division_name;
  String unit_name;
  String staff_id;
  String dob;
  String marital_status;
  String department_name;
  String district_name;
  String region_name;
  String hometown;


  factory User.fromMap(Map<String, dynamic> json) => User(
    fullname: json["full_name"] ?? '',
    gender: json["gender"] ?? '',
    station_name: json["station_name"] ?? '',
    division_name: json["division_name"] ?? '',
    unit_name: json["unit_name"] ?? '',
    staff_id: json["staff_id"] ?? '',
    dob: json["dob"] ?? '',
    marital_status: json["marital_status"] ?? '',
    department_name: json["department_name"] ?? '',
    district_name: json["district_name"] ?? '',
    region_name: json["region_name"] ?? '',
    hometown: json["hometown"] ?? '',
  );

  Map<String, dynamic> toMap() => {
    "full_name" : fullname,
    "gender" : gender,
    "station_name" : station_name,
    "division_name" : division_name,
    "unit_name" : unit_name,
    "staff_id" : staff_id,
    "dob" : dob,
    "marital_status" : marital_status,
    "department_name" : department_name,
    "hometown" : hometown,
    "district_name" : district_name,
    "region_name" : region_name,
  };
}