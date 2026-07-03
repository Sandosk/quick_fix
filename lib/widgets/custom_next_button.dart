import 'package:flutter/material.dart';

class CustomNextButton extends StatelessWidget {
  final String buttonText;
  final Widget nextScreen;

  const CustomNextButton({
    super.key,
    required this.buttonText,
    required this.nextScreen,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 355,
      height: 40,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xff005088),
          foregroundColor: Color(0xffFFFFFF),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => nextScreen),
          );
        },
        child: Text(
          buttonText,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
