  import 'package:book_in/features/auth/login/presentation/login_screen.dart';
  import 'package:book_in/features/auth/signUp/provider/signUp_provider.dart';
  import 'package:book_in/features/auth/widgets/textFieldCustom.dart';
  import 'package:flutter/material.dart';
  import 'package:provider/provider.dart';

  class SignupScreen extends StatefulWidget {
    const SignupScreen({super.key});

    @override
    State<SignupScreen> createState() => _SignupScreenState();
  }

  class _SignupScreenState extends State<SignupScreen> {
    @override
    void dispose() {
      super.dispose();
      _userNameController.dispose();
      _emailController.dispose();
      _passwordController.dispose();
    }

    final TextEditingController _userNameController = TextEditingController();
    final TextEditingController _emailController = TextEditingController();
    final TextEditingController _passwordController = TextEditingController();

    @override
    Widget build(BuildContext context) {
      final mediaQuery = MediaQuery.of(context);
      final keyboardHeight = mediaQuery.viewInsets.bottom;

      return GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor:  Colors.white,
          resizeToAvoidBottomInset: false, // prevent scaffold resizing
          body: Stack(
            children: [
              // Fixed background
              Positioned.fill(
                child: Image.asset(
                  "assets/images/explo(2).jpeg",
                  fit: BoxFit.cover,
                ),
              ),

              // Card moves up with keyboard
              Center(
                child: AnimatedPadding(
                  duration: const Duration(milliseconds: 250),
                  padding: EdgeInsets.only(bottom: keyboardHeight),
                  curve: Curves.easeOut,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 40,
                    ),
                    child: Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      // ignore: deprecated_member_use
                      color: Colors.white.withOpacity(0.5),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Center(
                              child: Text(
                                "Sign Up",
                                style: TextStyle(
                                  color: Colors.black87,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),

                            Textfieldcustom(
                              type: TextInputType.name,
                              text: "User Name",
                              icon: Icons.person,
                              controller: _userNameController,
                            ),

                            const SizedBox(height: 12),
                            Textfieldcustom(
                              autofillHints: [AutofillHints.email],
                              type: TextInputType.emailAddress,
                              text: "Email",
                              icon: Icons.email,
                              controller: _emailController,
                            ),

                            const SizedBox(height: 12),
                            Textfieldcustom(
                              type: TextInputType.number,
                              text: "Password",
                              icon: Icons.lock,
                              obst: true,
                              controller: _passwordController,
                            ),

                            const SizedBox(height: 20),
                            Consumer<SignupProvider>(
                              builder: (context, provalue, child) {
                                return ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blueAccent,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  onPressed: () async {
                                    FocusScope.of(context).unfocus();
                                    if (_userNameController.text.isNotEmpty &&
                                        _emailController.text.isNotEmpty &&
                                        _passwordController.text.isNotEmpty) {
                                      await provalue.handleSignUp(
                                        userName: _userNameController.text.trim(),
                                        email: _emailController.text.trim(),
                                        password: _passwordController.text.trim(),
                                        context: context,
                                      );
                                      if (provalue.logined) {
                                        _emailController.clear();
                                        _passwordController.clear();
                                        _userNameController.clear();
                                      }
                                    } else {
                                            ScaffoldMessenger.of(context).hideCurrentSnackBar();

                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          backgroundColor: const Color.fromARGB(
                                            255,
                                            62,
                                            62,
                                            62,
                                          ),
                                          content: Text(
                                            "All fields are required.",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                  child: provalue.isLoading
                                      ? CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        )
                                      : Text(
                                          "Sign Up",
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.white,
                                          ),
                                        ),
                                );
                              },
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "Already have an account?",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    FocusScope.of(context).unfocus();

                                    Navigator.push(
                                      context,
                                      PageRouteBuilder(
                                        pageBuilder:
                                            (
                                              context,
                                              animation,
                                              secondaryAnimation,
                                            ) => const LoginScreen(),
                                        transitionDuration:
                                            Duration.zero, // no transition
                                        reverseTransitionDuration: Duration
                                            .zero, // no reverse transition
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    " Login",
                                    style: TextStyle(
                                      color: Colors.blueAccent,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
