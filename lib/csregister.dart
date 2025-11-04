// lib/screens/register_screen.dart
import 'package:flutter/material.dart';
// import 'package:planora/api/api_register.dart';
import 'package:planora/api/regisetrapi.dart';
import 'package:planora/cslogin.dart'; 

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final ApiRegister api = ApiRegister();
  bool isLoading = false;

  Future<void> handleRegister() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    bool success = await api.registerUser(
      context,
      Email: emailController.text.trim(),
      firstName: firstNameController.text.trim(),
     
      password: passwordController.text.trim(),
    );

    setState(() => isLoading = false);

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(' Registration successful')),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Login()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(' Registration failed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.black,
        width: double.infinity,
        height: double.infinity,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 120),
                const Text(
                  'Create an account',
                  style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Book your entire trip in one place, with free access to member prices and points.',
                  style: TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 50),

          
            TextFormField(
  controller: emailController,
  style: const TextStyle(color: Colors.white),
  decoration: _buildInputDecoration('Email Address'),
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Enter your email address';
    } 
    else if (!value.contains('@gmail.com')) {
      return 'Email must be a @gmail.com ';
    }
    return null;
  },
),

                const SizedBox(height: 30),
                

              
                TextFormField(
                  controller: firstNameController,
                  style: const TextStyle(color: Colors.white),
                  decoration: _buildInputDecoration('First Name'),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Enter your first name' : null,
                ),
                const SizedBox(height: 30),

               
                TextFormField(
                  controller: lastNameController,
                  style: const TextStyle(color: Colors.white),
                  decoration: _buildInputDecoration('Last Name'),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Enter your last name' : null,
                ),
                const SizedBox(height: 30),

              TextFormField(
  controller: passwordController,
  obscureText: true,
  style: const TextStyle(color: Colors.white),
  decoration: _buildInputDecoration('Password'),
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Enter the password';
    } else if (value.length < 6) {
      return 'Password must be at least 6 characters';
  }
  }
),

                const SizedBox(height: 50),

              
                Center(
                  child: ElevatedButton(
                    onPressed: isLoading ? null : handleRegister,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      fixedSize: const Size(200, 50),
                    ),
                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'SUBMIT',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 26),

               
                Row(
                  children: [
                    const Text(
                      'Already have an account?',
                      style: TextStyle(color: Colors.white),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const Login()),
                        );
                      },
                      child: const Text(
                        'Sign In',
                        style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      filled: true,
      fillColor: const Color.fromARGB(255, 17, 17, 17),
    );
  }
}
