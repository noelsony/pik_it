import 'package:flutter/material.dart';
import 'package:recycleapp1/pages/w_history.dart';

class WThankYou extends StatefulWidget {
  const WThankYou({super.key});

  @override
  State<WThankYou> createState() => _WThankYouState();
}

class _WThankYouState extends State<WThankYou> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Text(
                "THANK YOU FOR\nUPLOADING!",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 34.0,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 30.0,),
            GestureDetector(
              onTap: (){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> WHistory()));
              },
              child: Container(
                height: 50,
                width: MediaQuery.of(context).size.width/1.5,
                decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(10)), child: Center(
                  child: Text(
                    "DONE",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),),
            ),
          ],
        ),
      ),
    );
  }
}
