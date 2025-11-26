import 'package:assignment2/screens/area_of_circle_screen.dart';
import 'package:assignment2/screens/arithmetic_screen.dart';
import 'package:assignment2/screens/palindrome_number.dart';
import 'package:assignment2/screens/simple_screen.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 136, 205, 138),
      appBar: AppBar(
        title: Text("Dashboard"),
        backgroundColor: const Color.fromARGB(255, 136, 205, 138),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(6),
        child: Column(
          children: [
            SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => const ArithmeticScreen(),
                    ),
                  );
                },
                child: Text("Arithmetic", style: TextStyle(fontSize: 20)),
              ),
            ),

            SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => AreaOfCircleScreen(),
                    ),
                  );
                },
                child: Text("Area of Circle", style: TextStyle(fontSize: 20)),
              ),
            ),

            SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => const SimpleinterestScreen(),
                    ),
                  );
                },
                child: Text("Simple Interest", style: TextStyle(fontSize: 20)),
              ),
            ),

            SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => const PalindromeNumber(),
                    ),
                  );
                },
                child: Text("Palindrome", style: TextStyle(fontSize: 20)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
