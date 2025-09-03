import 'package:demo1/widgets/edit_profile_pic.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../sharedpref.dart';

class HRDashboard extends StatefulWidget {
  final List<dynamic> data;
  final String imgUrl;

  const HRDashboard({super.key, required this.data, required this.imgUrl});

  @override
  _HRDashboardState createState() => _HRDashboardState();

}

class _HRDashboardState extends State<HRDashboard> {
  String? sId; // Variable to store the retrieved s_id value
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    SharedPref.initialize(); // Add this line to initialize SharedPref
    retrieveSId(); // Call the method to retrieve the s_id value from shared preferences
    // storeStaffNumber(); // Call the method to store the staff number
  }

  Future<void> retrieveSId() async {
    final sharedPref = await SharedPref.getInstance();
    final retrievedSId = sharedPref.getSId(); // Use getSId method from SharedPref class
    setState(() {
      sId = retrievedSId;
    });
  }

  Future<void> _pickImageFromCamera() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      // Process the picked image file
    }
  }

  Future<void> _pickImageFromGallery() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      // Process the picked image file
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(child:
            const ProfilePic(imgUrl: ''),
              onTap: () {
                //tap to zoom
              },
            ),

            Padding(
              padding: const EdgeInsets.only(left: 5),
              child: Center(
                child: Visibility(
                  visible: false,
                  child: Text(
                    '$sId',
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ),
            ),

            const SizedBox(
              height: 5,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 5, top: 15),
              child: Center(
                child: Text(
                  ' Name: ${widget.data[0]['name']}',
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            Padding(
              padding: const EdgeInsets.only(right: 95, bottom: 8),
              child: Center(
                child: Text(
                  'Gender: ${widget.data[0]['gender']}',
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 24, bottom: 10),
              child: Center(
                child: Text(
                  'Station: ${widget.data[0]['station']} ',
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(right: 15, bottom: 10),
              child: Center(
                child: Text(
                  'Division: ${widget.data[0]['division']}',
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 18, bottom: 10),
              child: Center(
                child: Text(
                  'Unit: ${widget.data[0]['unit']}',
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ),

            const SizedBox(
              height: 5,
            ),
            SafeArea(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Padding(
                  padding: const EdgeInsets.all(5.0,),
                  child: Card(
                    shadowColor: Colors.green,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Text(
                              'Staff Number : ${widget.data[0]['staffnumber']} ',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          const Divider(
                            thickness: 1,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Text(
                              'Grade : ${widget.data[0]['grade']}',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          const Divider(
                            thickness: 1,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Text(
                              'Catergory : ${widget.data[0]['category']}',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          const Divider(
                            thickness: 1,
                          ),

                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Text(
                              'Date Of Birth : ${widget.data[0]['dob']} ',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          const Divider(
                            thickness: 1,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Text(
                              'Marital Status : ${widget.data[0]['marital']} ',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          const Divider(
                            thickness: 1,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Text(
                              'Department : ${widget.data[0]['department']} ',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          const Divider(
                            thickness: 1,
                          ),

                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Text(
                              'District : ${widget.data[0]['district']} ',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          const Divider(
                            thickness: 1,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Text(
                              'Region : ${widget.data[0]['region']} ',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          const Divider(
                            thickness: 1,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Text(
                              'First Appointment : ${widget.data[0]['appointment']}',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          const Divider(
                            thickness: 1,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Text(
                              'Home : ${widget.data[0]['hometown']} ',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                ),
              ),

            ),

          ],


        ),

      ],
    );
  }
}
