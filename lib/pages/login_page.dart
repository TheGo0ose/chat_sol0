import 'package:flutter/material.dart';
import '../Components/my_button.dart';
import '../Components/my_textfield.dart';
import '../services/auth/auth_service.dart';
import '../utils/solo_colors.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwController = TextEditingController();
  final void Function()? onTap;

  LoginPage({super.key, required this.onTap});

  void login(BuildContext context) async {
    final authService = AuthService();
    try {
      await authService.signInWithEmailPassword(_emailController.text, _pwController.text);
    } catch (e) {
      showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: SoloColors.primary,
            title: const Text("Error", style: TextStyle(color: Colors.white)),
            content: Text(e.toString(), style: const TextStyle(color: Colors.white70)),
          )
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
            image: AssetImage("assets/images/login_bg.jpg"),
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
                children: [
                  const Icon(Icons.auto_awesome_rounded, size: 80, color: SoloColors.accent),
                  const SizedBox(height: 30),
                  const Text(
                    "Welcome Back",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Connect with your SoloChat team", // Обновлено название
                    style: TextStyle(color: Colors.white60, fontSize: 16),
                  ),
                  const SizedBox(height: 50),

                  MyTextField(hintText: "Email", obscuretext: false, controller: _emailController),
                  const SizedBox(height: 15),
                  MyTextField(hintText: "Password", obscuretext: true, controller: _pwController),

                  const SizedBox(height: 30),
                  MyButton(text: "Sign In", onTap: () => login(context)),

                  const SizedBox(height: 30),
                  Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      const Text("Not a member? ", style: TextStyle(color: Colors.white70)),
                      GestureDetector(
                        onTap: onTap,
                        child: const Text("Register now", style: TextStyle(fontWeight: FontWeight.bold, color: SoloColors.accent)),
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