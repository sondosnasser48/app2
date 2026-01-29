import 'package:flutter/material.dart';

class ValidationIndicators extends StatelessWidget {
  final bool isLengthValid;
  final bool hasNumber;
  final bool passwordsMatch;

  const ValidationIndicators({
    super.key,
    required this.isLengthValid,
    required this.hasNumber,
    required this.passwordsMatch,
  });

  Widget buildRow(String text, bool isValid) {
    return Row(
      children: [
        Icon(
          isValid ? Icons.check_circle : Icons.cancel,
          color: isValid ? Colors.green : Colors.red,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            fontSize: 13,
            color: isValid ? Colors.green : Colors.red,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildRow("At least 8 characters", isLengthValid),
        buildRow("Contains a number", hasNumber),
        buildRow("Passwords match", passwordsMatch),
      ],
    );
  }
}
