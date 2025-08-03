import 'package:flutter/material.dart'; // Import ไลบรารี Material ของ Flutter
import 'package:google_fonts/google_fonts.dart';

void main() {
  // จุดเริ่มต้นของแอป Flutter
  runApp(const MyApp()); // บอก Flutter ว่าวิดเจ็ตใดคือรากฐานของแอป
}

// MyApp โดยทั่วไปคือวิดเจ็ตรากฐานของแอปพลิเคชันของคุณ
class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Constructor

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RESUME',
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 221, 221, 221),
      appBar: AppBar(
        title: Text(
          'RESUME',
          style: GoogleFonts.prompt(
            fontSize: 25,
            color: const Color.fromARGB(255, 0, 0, 0),
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        toolbarHeight: 50,
        leading: Icon(Icons.menu, size: 30.0),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.code, size: 30.0),
          ),
        ],
        backgroundColor: const Color.fromARGB(255, 249, 249, 249),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Center(child: ClipRRect(borderRadius: BorderRadius.circular(16.0))),
            const SizedBox(height: 0.0),
            Center(
              child: Image.asset('assets/Krit.jpg', height: 300, width: 300),
            ),
            const SizedBox(height: 20.0),
            Text(
              'ชื่อ-นามสุกล : กฤตธี ปานทอง',
              style: GoogleFonts.prompt(
                fontSize: 16.0,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(height: 10.0),
            Text(
              'ภูมิสำเนา     : พิษณุโลก',
              style: GoogleFonts.prompt(
                fontSize: 16.0,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(height: 10.0),
            Text(
              'งานอดิเรก   : เล่นเกม , ดูหนัง , ศึกษาหุ้น',
              style: GoogleFonts.prompt(
                fontSize: 16.0,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(height: 20.0),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 10.0,
                  horizontal: 125.0,
                ),
                decoration: BoxDecoration(
                  color: Colors.white, // พื้นหลังกล่อง
                  borderRadius: BorderRadius.circular(12.0), // มุมโค้งมน
                  border: Border.all(color: Colors.black, width: 1.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 4,
                      offset: const Offset(2, 2),
                    ),
                  ],
                ),
                child: Text(
                  'ประวัติการศึกษา',
                  style: GoogleFonts.prompt(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10.0),
            Container(
              width: double.infinity,
              height: 150.0,
              padding: const EdgeInsets.all(5.0), // พื้นที่ภายใน
              margin: const EdgeInsets.symmetric(
                vertical: 10.0,
              ), // พื้นที่ภายนอก (บน/ล่าง)
              decoration: BoxDecoration(
                color: const Color.fromARGB(
                  255,
                  192,
                  210,
                  212,
                ), // สีภายใน decoration
                borderRadius: BorderRadius.circular(12.0), // มุมโค้งมน
                border: Border.all(
                  color: const Color.fromARGB(255, 7, 7, 7),
                  width: 1.0,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'ประถมศึกษา : โรงเรียนอนุบาลพิษณุโลก        จบปี 2559',
                    style: GoogleFonts.prompt(fontSize: 14.0),
                  ),
                  const SizedBox(height: 10.0),
                  Text(
                    'มัธยมต้น     : โรงเรียนพิษณุโลกพิทยาคม     จบปี 2562',
                    style: GoogleFonts.prompt(fontSize: 14.0),
                  ),
                  const SizedBox(height: 10.0),
                  Text(
                    'มัธยมปลาย  : โรงเรียนพิษณุโลกพิทยาคม      จบปี 2565',
                    style: GoogleFonts.prompt(fontSize: 14.0),
                  ),
                  const SizedBox(height: 10.0),
                ],
              ),
            ),
            const SizedBox(height: 10.0),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 10.0,
                  horizontal: 16.0,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(color: Colors.black, width: 1.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 4,
                      offset: const Offset(2, 2),
                    ),
                  ],
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: Text(
                    'ปัจจุบันกำลังศึกษาอยู่ที่            มหาวิทยาลัยนเรศวร',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.prompt(
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
