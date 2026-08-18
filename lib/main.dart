import 'package:flutter/material.dart';

void main() {
  runApp(const IDCardApp());
}

class IDCardApp extends StatelessWidget {
  const IDCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      // debugShowCheckedModeBanner : means that the debug banner in the top right corner of the app will not be shown.
      debugShowCheckedModeBanner: false,
      title: 'College ID Card',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const IDCardScreen(),
    );
  }
}

class IDCardScreen extends StatelessWidget {
  const IDCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,

      appBar: AppBar(
        title: const Text(
          'College ID Card',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 330,
            height: 520,

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  blurRadius: 15,
                  spreadRadius: 2,
                  offset: const Offset(0, 8),
                ),
              ],
            ),

            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),

              child: Column(
                children: [

                  
                  // TOP BLUE SECTION
                 

                  Container(
                    height: 105,
                    width: double.infinity,

                    decoration: const BoxDecoration(
                      color: Color(0xFF062B78),

                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(80),
                        bottomRight: Radius.circular(80),
                      ),
                    ),

                    child: Column(
                      children: [

                        const SizedBox(height: 12),

                        // College Logo
                        Image.asset(
                          'assets/Images/logo-before (1).webp',
                          height: 45,
                          width: 70,
                          fit: BoxFit.contain,
                        ),

                        const SizedBox(height: 5),

                        const Text(
                          'P.E.S College of Engineering',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                 
                  // STUDENT PHOTO
                  

                  const SizedBox(height: 12),

                  Container(
                    width: 125,
                    height: 150,

                    padding: const EdgeInsets.all(3),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: const Color(0xFF062B78),
                        width: 3,
                      ),
                    ),

                    child: Image.asset(
                      'assets/Images/PHOTO.jpeg',
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: 15),

                  
                  // STUDENT NAME
                  

                  const Text(
                    'CHAUKADE ANIKET',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),

                  const SizedBox(height: 3),

                  const Text(
                    'DATTA',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 18),

                 
                  // STUDENT ID
                 

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [

                      Text(
                        'Student ID : ',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        '5407044',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  
                  // BARCODE
                 

                  Container(
                    height: 40,
                    width: 220,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: Colors.black,
                        width: 1,
                      ),
                    ),

                    child: CustomPaint(
                      painter: BarcodePainter(),
                    ),
                  ),

                  const SizedBox(height: 15),

                 
                  // VALIDITY
                  

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [

                      Text(
                        'Validity : ',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        '2024 - 2028',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  
                  // BOTTOM BLUE SECTION
                  

                  Container(
                    width: double.infinity,
                    height: 58,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: const BoxDecoration(
                      color: Color(0xFF062B78),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(60),
                        topRight: Radius.circular(60),
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        'P.E.S College of Engineering\nChhatrapati Sambhajinagar',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


// BARCODE PAINTER

class BarcodePainter extends CustomPainter {

  @override
  void paint(
    Canvas canvas,
    Size size,
  ) {

    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    double x = 5;

    final bars = [
      2, 1, 3, 1, 2, 2, 1, 4,
      2, 1, 1, 3, 2, 1, 4, 1,
      2, 3, 1, 2, 1, 4, 2, 1,
      3, 1, 2, 1, 3, 2, 4, 1,
      1, 3, 2, 1, 4, 2, 1, 3,
      2, 1, 2, 4, 1, 3, 2, 1,
    ];

    for (int i = 0; i < bars.length; i++) {

      double width = bars[i].toDouble();

      canvas.drawRect(
        Rect.fromLTWH(
          x,
          3,
          width,
          size.height - 6,
        ),
        paint,
      );

      x += width + 2;

      if (x > size.width - 5) {
        break;
      }
    }
  }

  @override
  bool shouldRepaint(
    covariant CustomPainter oldDelegate,
  ) {
    return false;
  }
}
  