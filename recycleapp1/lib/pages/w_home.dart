import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:random_string/random_string.dart';
import 'package:recycleapp1/pages/w_thankyou.dart';
import 'package:recycleapp1/services/database.dart';
import 'package:recycleapp1/services/shared_pref.dart';
import 'package:intl/intl.dart';

class WHome extends StatefulWidget {
  String address;
  File selectedImage;
  WHome({required this.address, required this.selectedImage});

  @override
  State<WHome> createState() => _WHomeState();
}

class _WHomeState extends State<WHome> {
  bool ankle =true, knee = false, waist = false, shoulder = false, loading = false;
  bool house = true,
      road = false,
      path = false,
      river = false,
      other = false;
  String? id, name, image;

  getthesharedpref() async {
    id = await SharedpreferenceHelper().getUserId();
    name = await SharedpreferenceHelper().getUserName();
    image = await SharedpreferenceHelper().getUserImage();
    setState(() {});
  }

  ontheload() async {
    await getthesharedpref();
    setState(() {});
  }

  @override
  void initState() {
    ontheload();
    super.initState();
  }

  TextEditingController addtionalcontroller = new TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(top: 40.0, left: 20.0, right: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Specify Details",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5.0),
              Text(
                "Depth of Water",
                style: TextStyle(
                  color: const Color.fromARGB(155, 0, 0, 0),
                  fontSize: 18.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 5.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      ankle
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.blue,
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/ankle.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              ankle = true;
                              knee = false;
                              waist = false;
                              shoulder = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/ankle.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Ankle height",
                        style: TextStyle(
                          color: const Color.fromARGB(155, 0, 0, 0),
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                Column(
                    children: [
                      knee
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.blue,
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/knee.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              ankle = false;
                              knee = true;
                              waist = false;
                              shoulder = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/knee.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Knee height",
                        style: TextStyle(
                          color: const Color.fromARGB(155, 0, 0, 0),
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      waist
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.blue,
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/waist.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              ankle = false;
                              knee = false;
                              waist = true;
                              shoulder = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/waist.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Waist height",
                        style: TextStyle(
                          color: const Color.fromARGB(155, 0, 0, 0),
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  ],
                ),
              SizedBox(height: 5.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      shoulder
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.blue,
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/shoulder.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              ankle = false;
                              knee = false;
                              waist = false;
                              shoulder = true;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/shoulder.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Shoulder height",
                        style: TextStyle(
                          color: const Color.fromARGB(155, 0, 0, 0),
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20.0),
              Text(
                "Water Location",
                style: TextStyle(
                  color: const Color.fromARGB(155, 0, 0, 0),
                  fontSize: 18.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 5.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      house
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.blue,
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/whouse.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              house = true;
                              road = false;
                              path = false;
                              river = false;
                              other = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/whouse.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Household",
                        style: TextStyle(
                          color: const Color.fromARGB(155, 0, 0, 0),
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      road
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.blue,
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/road.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              house = false;
                              road = true;
                              path = false;
                              river = false;
                              other = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/road.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Road",
                        style: TextStyle(
                          color: const Color.fromARGB(155, 0, 0, 0),
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      path
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.blue,
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/path.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              house = false;
                              road = false;
                              path = true;
                              river = false;
                              other = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/path.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Footpath",
                        style: TextStyle(
                          color: const Color.fromARGB(155, 0, 0, 0),
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 5.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      river
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.blue,
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/river.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              house = false;
                              road = false;
                              path = false;
                              river = true;
                              other = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/river.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "River Bed",
                        style: TextStyle(
                          color: const Color.fromARGB(155, 0, 0, 0),
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      other
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.blue,
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/other.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              house = false;
                              road = false;
                              path = false;
                              river = false;
                              other = true;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/other.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Other",
                        style: TextStyle(
                          color: const Color.fromARGB(155, 0, 0, 0),
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 25.0),
              Text(
                "Additional Information",
                style: TextStyle(
                  color: const Color.fromARGB(155, 0, 0, 0),
                  fontSize: 18.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
              TextField(
                controller: addtionalcontroller,
                decoration: InputDecoration(hintText: "Enter here"),
              ),
              SizedBox(height: 20.0),
              GestureDetector(
                onTap: () async {
                  setState(() {
                    loading = true;
                  });
                  DateTime date = DateTime.now();
                  String formattedDate = DateFormat('d MMM, yyyy').format(date);
                  print(formattedDate);
                  String addId = randomAlphaNumeric(10);

                  Reference firebaseStorageRef = FirebaseStorage.instance
                      .ref()
                      .child("blogImage")
                      .child(addId);

                  final UploadTask task = firebaseStorageRef.putFile(
                    widget.selectedImage,
                  );

                  var downloadUrl = await (await task).ref.getDownloadURL();
                  Map<String, dynamic> addRequest = {
                    "Image": downloadUrl,
                    "Address": widget.address,
                    "Additional": addtionalcontroller.text,
                    "Name": name,
                    "Date":formattedDate,
                    "Depth":
                        ankle
                            ? "Ankle height"
                            : knee
                            ? "Knee height"
                            : waist
                            ? "Waist height"
                            : "Shoulder height",
                    "Location":
                        house
                            ? "Household"
                            : road
                            ? "Road"
                            : path
                            ? "Footpath"
                            : river
                            ? "Riverbed"
                            : "Other",
                  };
                  await DatabaseMethods().addUserWater(addRequest, id!, addId);
                  await DatabaseMethods().addAdminWater(addRequest, addId);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.blue,
                      content: Text(
                        "Trash Added Successfully!",
                        style: TextStyle(
                          fontSize: 20.0,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => WThankYou()),
                  );
                },
                child: Container(
                  height: 50,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      loading
                          ? Center(child: CircularProgressIndicator(color: Colors.white,))
                          : Text(
                            "Upload",
                            style: TextStyle(
                              color: const Color.fromARGB(228, 0, 0, 0),
                              fontSize: 20.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                      SizedBox(width: 10.0),
                      Icon(Icons.arrow_forward),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30.0),
            ],
          ),
        ),
      ),
    );
  }
}
