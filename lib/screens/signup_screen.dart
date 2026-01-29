import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/password_field.dart';
import '../widgets/validation_indicators.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isLengthValid = false;
  bool hasNumber = false;
  bool passwordsMatch = true;

  void validatePassword(String password, String confirmPassword) {
    setState(() {
      isLengthValid = password.length >= 8;
      hasNumber = password.contains(RegExp(r'[0-9]'));
      passwordsMatch = password == confirmPassword;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],


      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: const Text(
          "Create Account",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ListView(
          children: [

            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Join the community",
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Enter your details to get started",
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF673398),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Input fields
            CustomTextField(label: "Email Address", controller: emailController),
            const SizedBox(height: 12),
            CustomTextField(label: "Phone Number", controller: phoneController, isPhone: true),
            const SizedBox(height: 12),
            PasswordField(
              label: "Password",
              controller: passwordController,
              onChanged: () => validatePassword(passwordController.text, confirmPasswordController.text),
            ),
            const SizedBox(height: 12),
            PasswordField(
              label: "Confirm Password",
              controller: confirmPasswordController,
              onChanged: () => validatePassword(passwordController.text, confirmPasswordController.text),
            ),
            const SizedBox(height: 10),


            ValidationIndicators(
              isLengthValid: isLengthValid,
              hasNumber: hasNumber,
              passwordsMatch: passwordsMatch,
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF7C3AED),
                minimumSize: const Size(double.infinity, 52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => validatePassword(passwordController.text, confirmPasswordController.text),
              child: const Text(
                "Sign Up",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Already have an account?",
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF673398)
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  "Log In",
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF7C3AED),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
        const Text(
          "By signing up, you agree to our Terms of Service and Privacy Policy",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey,
          ),
        ),
          ],
        ),
      ),
    );
  }
}
