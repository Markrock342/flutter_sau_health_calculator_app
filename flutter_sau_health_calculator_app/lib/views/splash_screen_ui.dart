import 'package:flutter/material.dart';
import 'home_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    // หนวงเวลา เนื่องจากฟังก์ชันนี้ไปเปิดให้ปไปหน้าจอ HomeUi แบบอ่อนกลับไม่ได้
    Future.delayed(Duration(seconds: 3), () async {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeUi()),
      );
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepOrange,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment:
              CrossAxisAlignment.center, // Added to center horizontally
          children: [
            Image.asset('assets/images/logo.png', width: 180, height: 180),
            SizedBox(height: 20.0),
            Text(
              'Body Health Calculator',
              style: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center, // Added to center text
            ),
            SizedBox(height: 20.0),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
