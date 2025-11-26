import 'package:flutter/material.dart';

class PalindromeNumber extends StatefulWidget {
  const PalindromeNumber({super.key});

  @override
  State<PalindromeNumber> createState() => _PalindromeNumberState();
}

class _PalindromeNumberState extends State<PalindromeNumber> {
  int number = 0;
  String result = " ";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 204, 155, 152),
      appBar: AppBar(
        title: Text("Palindrome NUmber"),
        backgroundColor: const Color.fromARGB(255, 204, 155, 153),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            SizedBox(height: 18),
            TextField(
              onChanged: (value) {
                number = int.parse(value);
              },
              decoration: InputDecoration(
                labelText: "Enter number",
                hintText: "e.g 131",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    result = palindrome(number: number);
                  });
                },
                child: Text("Check", style: TextStyle(fontSize: 20)),
              ),
            ),

            SizedBox(height: 8),
            Text("Result is : $result", style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}

int reverse({required int number}) {
  int revNumber = 0;
  while (number > 0) {
    revNumber = revNumber * 10 + number % 10;
    number = (number / 10).toInt();
  }
  return revNumber;
}

String palindrome({required int number}) {
  int revNumber = reverse(number: number);
  if (revNumber == number) {
    return "$number is palindrom number";
  } else {
    return "$number is not palindrome number ";
  }
}
