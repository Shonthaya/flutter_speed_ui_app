import 'package:flutter/material.dart';
import 'package:flutter_awsome_app/views/d04_ui.dart';

class D03Ui extends StatefulWidget {
  const D03Ui({super.key});

  @override
  State<D03Ui> createState() => _D03UiState();
}

class _D03UiState extends State<D03Ui> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Positioned(
                top: 16,
                left: 16,
                child: Align(
                  alignment: Alignment.topLeft,
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.arrow_back_ios_new, size: 35.0),
                  ),
                ),
              ),
              SizedBox(
                height: 70.0,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Forgot Your Password?',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30.0,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Dont worry! It accurs Please enter the email',
                  style: TextStyle(
                      fontWeight: FontWeight.w100,
                      fontSize: 16.0,
                      color: Colors.grey),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'address linked with your account',
                  style: TextStyle(
                      fontWeight: FontWeight.w100,
                      fontSize: 16.0,
                      color: Colors.grey),
                ),
              ),
              SizedBox(
                height: 100,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  keyboardType: TextInputType.emailAddress,
                  obscureText: false,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    prefixIcon: Icon(
                      Icons.email,
                      color: Colors.grey,
                    ),
                    hintText: 'Email Address',
                    hintStyle: TextStyle(color: Colors.grey),
                    contentPadding: EdgeInsets.all(30),
                  ),
                ),
              ),
              SizedBox(
                height: 100.0,
              ),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => D04Ui(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E232C), // สีดำตามรูป
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Send Code",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 270,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account?",
                    style: TextStyle(fontSize: 16.0),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'SING UP',
                      style: TextStyle(color: Color(0xFF35C2C1)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
