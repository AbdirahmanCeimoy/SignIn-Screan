import 'package:flutter/material.dart';
import 'wave_clipper.dart';

class SignInScreen extends StatefulWidget {
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _remember = false;
  final pink = Color(0xFFFF9B9B);

  final TextEditingController emailController =
      TextEditingController(text: 'demo@email.com');
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // background: white; top clipped pink wave like design
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top pink wave
            ClipPath(
              clipper: TopWaveClipper(),
              child: Container(
                height: MediaQuery.of(context).size.height * 0.32,
                color: pink,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20.0, top: 16.0),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'Sign in',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // White form area
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    SizedBox(height: 12),

                    // Email
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Email', style: TextStyle(color: Colors.black87)),
                    ),
                    SizedBox(height: 6),
                    TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.email_outlined),
                        hintText: 'demo@email.com',
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: pink),
                        ),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Fadlan email geli';
                        return null;
                      },
                    ),

                    SizedBox(height: 14),

                    // Password
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Password', style: TextStyle(color: Colors.black87)),
                    ),
                    SizedBox(height: 6),
                    TextFormField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.lock_outline),
                        hintText: 'Enter your password',
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: pink),
                        ),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Fadlan password geli';
                        return null;
                      },
                    ),

                    SizedBox(height: 10),

                    // Remember & forgot
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Checkbox(
                              value: _remember,
                              onChanged: (val) {
                                setState(() => _remember = val ?? false);
                              },
                            ),
                            Text('Remember Me'),
                          ],
                        ),
                        TextButton(
                          onPressed: () {
                            // handle forgot password
                          },
                          child: Text('Forgot Password?'),
                        ),
                      ],
                    ),

                    SizedBox(height: 12),

                    // Login button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState?.validate() ?? false) {
                            // handle login logic
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Logging in...')),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: pink,
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text('Login', style: TextStyle(fontSize: 16)),
                      ),
                    ),

                    SizedBox(height: 12),

                    // Sign up link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't have an Account? "),
                        GestureDetector(
                          onTap: () {
                            // navigate to signup page if exists
                          },
                          child: Text(
                            'Sign up',
                            style: TextStyle(
                              color: pink,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      ],
                    ),

                    SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
