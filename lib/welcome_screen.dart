import 'package:flutter/material.dart';
import 'wave_clipper.dart';

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final pink = Color.fromARGB(255, 4, 172, 244); // mid-pink used in design

    return Scaffold(
      body: Stack(
        children: [
          // Top pink waved area
          ClipPath(
            clipper: TopWaveClipper(),
            child: Container(
              height: MediaQuery.of(context).size.height * 0.55,
              color: pink,
              // You could put a subtle pattern or image here if you want.
              child: Padding(
                padding: const EdgeInsets.only(top: 60.0, left: 20),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    'Abdirahman Ceimoy', // designer credit in original mock; optional
                    style: TextStyle(
                      color: Colors.black.withOpacity(0.6),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // White bottom area with welcome text and continue button
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.6,
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 28, vertical: 36),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 28),
                  Text(
                    'Welcome',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Kani Waa Design Yar oo Aad U fudud ',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
                  Spacer(),
                  // Continue (circular arrow) button bottom-right
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/signin');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: pink,
                          shape: CircleBorder(),
                          padding: EdgeInsets.all(16),
                          elevation: 6,
                        ),
                        child: Icon(Icons.arrow_forward, color: Colors.white),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
