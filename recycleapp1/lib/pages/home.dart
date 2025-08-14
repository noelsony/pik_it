import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:random_string/random_string.dart';
import 'package:recycleapp1/pages/thankyou.dart';
import 'package:recycleapp1/services/database.dart';
import 'package:recycleapp1/services/shared_pref.dart';
import 'package:intl/intl.dart';

class Home extends StatefulWidget {
  String address;
  File selectedImage;
  Home({required this.address, required this.selectedImage});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool garbage = true, wheel = false, car = false, loading = false;
  bool house = true,
      auto = false,
      plastic = false,
      electronic = false,
      organic = false,
      metal = false,
      glass = false,
      dangerous = false,
      animal = false;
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
      extendBody: true,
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
                "Trash fits in",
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
                      garbage
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xff31eeb3),
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/garbage.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              garbage = true;
                              wheel = false;
                              car = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/garbage.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Garbage bag",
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
                      wheel
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xff31eeb3),
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/wheel.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              garbage = false;
                              wheel = true;
                              car = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/wheel.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Wheelbarrow",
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
                      car
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xff31eeb3),
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/car.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              garbage = false;
                              wheel = false;
                              car = true;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/car.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Car needed",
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
                "Type of Trash",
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
                                color: Color(0xff31eeb3),
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/house.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              house = true;
                              auto = false;
                              plastic = false;
                              electronic = false;
                              organic = false;
                              metal = false;
                              glass = false;
                              dangerous = false;
                              animal = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/house.png",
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
                      auto
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xff31eeb3),
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/auto.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              house = false;
                              auto = true;
                              plastic = false;
                              electronic = false;
                              organic = false;
                              metal = false;
                              glass = false;
                              dangerous = false;
                              animal = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/auto.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Automotive",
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
                      plastic
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xff31eeb3),
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/plastic.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              house = false;
                              auto = false;
                              plastic = true;
                              electronic = false;
                              organic = false;
                              metal = false;
                              glass = false;
                              dangerous = false;
                              animal = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/plastic.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Plastic",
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
                      electronic
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xff31eeb3),
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/electric.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              house = false;
                              auto = false;
                              plastic = false;
                              electronic = true;
                              organic = false;
                              metal = false;
                              glass = false;
                              dangerous = false;
                              animal = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/electric.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Electronic",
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
                      organic
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xff31eeb3),
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/organic.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              house = false;
                              auto = false;
                              plastic = false;
                              electronic = false;
                              organic = true;
                              metal = false;
                              glass = false;
                              dangerous = false;
                              animal = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/organic.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Organic",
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
                      metal
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xff31eeb3),
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/metal.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              house = false;
                              auto = false;
                              plastic = false;
                              electronic = false;
                              organic = false;
                              metal = true;
                              glass = false;
                              dangerous = false;
                              animal = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/metal.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Metal",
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
                      glass
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xff31eeb3),
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/glass.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              house = false;
                              auto = false;
                              plastic = false;
                              electronic = false;
                              organic = false;
                              metal = false;
                              glass = true;
                              dangerous = false;
                              animal = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/glass.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Glass",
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
                      dangerous
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xff31eeb3),
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/danger.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              house = false;
                              auto = false;
                              plastic = false;
                              electronic = false;
                              organic = false;
                              metal = false;
                              glass = false;
                              dangerous = true;
                              animal = false;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/danger.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Dangerous",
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
                      animal
                          ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xff31eeb3),
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset(
                                "images/cat.png",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: () {
                              house = false;
                              auto = false;
                              plastic = false;
                              electronic = false;
                              organic = false;
                              metal = false;
                              glass = false;
                              dangerous = false;
                              animal = true;
                              setState(() {});
                            },
                            child: Image.asset(
                              "images/cat.png",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                      Text(
                        "Animal Carcass",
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
                    "TrashFit":
                        garbage
                            ? "Garbage Bag"
                            : wheel
                            ? "Wheelbarrow"
                            : "Car needed",
                    "Type":
                        house
                            ? "Household"
                            : auto
                            ? "Automotive"
                            : plastic
                            ? "Plastic"
                            : electronic
                            ? "Electronic"
                            : organic
                            ? "Organic"
                            : metal
                            ? "Metal"
                            : glass
                            ? "Glass"
                            : dangerous
                            ? "Dangerous"
                            : "Animal Carcass",
                  };
                  await DatabaseMethods().addUserTrash(addRequest, id!, addId);
                  await DatabaseMethods().addAdminTrash(addRequest, addId);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.green,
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
                    MaterialPageRoute(builder: (context) => ThankYou()),
                  );
                },
                child: Container(
                  height: 50,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: Color(0xff31eeb3),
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
