import 'package:flutter/material.dart';
import '../services/auth/auth_service.dart';
import '../components/my_button.dart';
import '../components/my_textfield.dart';
import '../utils/solo_colors.dart';

class RegisterPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwController = TextEditingController();
  final TextEditingController _confirm_pwController = TextEditingController();
  final void Function()? onTap;

  RegisterPage({super.key, required this.onTap});

  void register(BuildContext context) async {
    final auth = AuthService();
    if (_pwController.text == _confirm_pwController.text) {
      try {
        await auth.signUpWithEmailPassword(_emailController.text, _pwController.text);
      } catch (e) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: SoloColors.primary,
            title: const Text("Error", style: TextStyle(color: Colors.white)),
            content: Text(e.toString(), style: const TextStyle(color: Colors.white70)),
          ),
        );
      }
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: SoloColors.primary,
          title: const Text("Error", style: TextStyle(color: Colors.white)),
          content: const Text("Passwords don't match!", style: TextStyle(color: Colors.white70)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/register_bg.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.black.withOpacity(0.65),
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Icon(Icons.forum_rounded, size: 80, color: SoloColors.accent),
                  const SizedBox(height: 30),
                  const Text(
                    "Create Account",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const Text(
                    "Join the SoloChat community", // Обновлено название
                    style: TextStyle(color: Colors.white60, fontSize: 16),
                  ),
                  const SizedBox(height: 50),

                  MyTextField(hintText: "Email", obscuretext: false, controller: _emailController),
                  const SizedBox(height: 15),
                  MyTextField(hintText: "Password", obscuretext: true, controller: _pwController),
                  const SizedBox(height: 15),
                  MyTextField(hintText: "Confirm password", obscuretext: true, controller: _confirm_pwController),

                  const SizedBox(height: 30),
                  MyButton(text: "Register", onTap: () => register(context)),

                  const SizedBox(height: 30),
                  Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      const Text("Already a member? ", style: TextStyle(color: Colors.white70)),
                      GestureDetector(
                        onTap: onTap,
                        child: const Text("Login now", style: TextStyle(fontWeight: FontWeight.bold, color: SoloColors.accent)),
                      ),
                    ],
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