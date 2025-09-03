import 'dart:convert';
import 'package:demo1/sharedpref.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class EducationPage extends StatefulWidget {
  final String sId;

  const EducationPage({super.key, required this.sId});

  @override
  _EducationPageState createState() => _EducationPageState();
}

class EducationDetails {
  final String institution;
  final String education_level;
  final String start_date;
  final String end_date;
  final String qualification;

  EducationDetails({
    required this.institution,
    required this.education_level,
    required this.start_date,
    required this.end_date,
    required this.qualification,
  });

  factory EducationDetails.fromJson(Map<String, dynamic> json) {
    return EducationDetails(
      institution: json['institution'],
      education_level: json['education_level'],
      start_date: json['start_date'],
      end_date: json['end_date'],
      qualification: json['qualification'],
    );
  }
}
class _EducationPageState extends State<EducationPage> {
  String? sId;
  List<EducationDetails> _educationDetailsList = [];

  @override
  void initState() {
    super.initState();
    SharedPref.initialize();
    retrieveSId();
  }

  Future<void> retrieveSId() async {
    final sharedPref = await SharedPref.getInstance();
    final retrievedSId = sharedPref.getSId();
    setState(() {
      sId = retrievedSId;
    });
    fetchEducationDetails();
  }

  Future<void> fetchEducationDetails() async {
    try {
      var url = Uri.parse("http://192.168.137.232/ehumanis/education.php");
      var response = await http.post(
        url,
        body: {'s_id': sId!},
      );

      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);
        List<EducationDetails> educationDetailsList = [];
        for (var item in jsonData['edu_data']) {
          EducationDetails educationDetails = EducationDetails.fromJson(item);
          educationDetailsList.add(educationDetails);
        }
        setState(() {
          _educationDetailsList = educationDetailsList;
        });
      } else {
        throw Exception('Failed to load education details');
      }
    } catch (error) {
      print('Error fetching education details: $error');
    }
  }

  List<Widget> buildEducationTables() {
    List<Widget> tables = [];

    // Group education details by qualification
    Map<String, List<EducationDetails>> groupedDetails = {};
    for (var educationDetails in _educationDetailsList) {
      if (!groupedDetails.containsKey(educationDetails.qualification)) {
        groupedDetails[educationDetails.qualification] = [];
      }
      groupedDetails[educationDetails.qualification]!.add(educationDetails);
    }

    // Create a table for each qualification
    groupedDetails.forEach((qualification, detailsList) {
      List<Widget> detailWidgets = detailsList.map((educationDetails) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                text: 'Institution: ',
                style: const TextStyle(color: Colors.black),
                children: [
                  TextSpan(text: educationDetails.institution,
                      style: const TextStyle(color: Colors.blueGrey)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            RichText(
              text: TextSpan(
                text: 'Level: ',
                style: const TextStyle(color: Colors.black),
                children: [
                  TextSpan(text: educationDetails.education_level,
                      style: const TextStyle(color: Colors.blueGrey)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            RichText(
              text: TextSpan(
                text: 'Start date: ',
                style: const TextStyle(color: Colors.black),
                children: [
                  TextSpan(text: educationDetails.start_date,
                      style: const TextStyle(color: Colors.blueGrey)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            RichText(
              text: TextSpan(
                text: 'End date: ',
                style: const TextStyle(color: Colors.black),
                children: [
                  TextSpan(text: educationDetails.end_date,
                      style: const TextStyle(color: Colors.blueGrey)),
                ],
              ),
            ),
          ],
        );
      }).toList();

      tables.add(
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Qualification: $qualification',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ...detailWidgets,
                ],
              ),
            ),
          ));
    });

    return tables;
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> educationTables = buildEducationTables();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[700],
        title: const Text('Education', style: TextStyle(fontSize: 16), ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SizedBox(
        height: MediaQuery
            .of(context)
            .size
            .height - AppBar().preferredSize.height - MediaQuery
            .of(context)
            .padding
            .top,
        child: Column(
          children: [
            const SizedBox(height: 25),
            Container(
              height: 80,
              width: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(170),
                image: const DecorationImage(
                  image: AssetImage('assets/images/education1.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: ListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  children: educationTables,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

