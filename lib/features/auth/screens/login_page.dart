import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:learning_firebase/constants/colors/color_palletes.dart';
import 'package:learning_firebase/features/auth/screens/signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final topGap = constraints.maxHeight * 0.30;
          return SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Stack(
                children: [
                  Container(
                    height: constraints.maxHeight * 0.35,
                    width: double.infinity,
                    color: ColorPalletes.primaryColor,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SafeArea(
                      bottom: false,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: SizedBox(
                              height: 80,
                              width: 80,
                              child: SvgPicture.asset(
                                'assets/images/logo.svg',
                                color: ColorPalletes.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Login',
                            style: TextStyle(
                              color: ColorPalletes.white,
                              fontSize: 30,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Please login to your account',
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Positioned(
                    top: topGap,
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: Container(
                      
                      padding: const EdgeInsets.all(26.0),
                      decoration: BoxDecoration(
                        color: ColorPalletes.white,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(24.0),
                          topRight: Radius.circular(24.0),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.15),
                            blurRadius: 10.0,
                            offset: const Offset(0, -5),
                          ),
                        ],
                      ),

                      child: SingleChildScrollView(
                        physics: const NeverScrollableScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'Welcome Back',
                              style: TextStyle(
                                color: ColorPalletes.textDark,
                                fontSize: 24.0,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              'Please enter your email and password',
                              style: TextStyle(
                                color: ColorPalletes.textDark.withOpacity(0.6),
                                fontSize: 14.0,
                              ),
                            ),

                            const SizedBox(height: 20.0),

                            TextFormField(
                              controller: _emailController,
                              decoration: _inputDecoration('Email'),
                            ),

                            const SizedBox(height: 8.0),

                            TextFormField(
                              controller: _passwordController,
                              obscureText: !_isPasswordVisible,
                              decoration: _inputDecoration('Password').copyWith(
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _isPasswordVisible
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                    color: ColorPalletes.textField,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _isPasswordVisible = !_isPasswordVisible;
                                    });
                                  },
                                ),
                              ),
                            ),

                            const SizedBox(height: 8.0),

                            Row(
                              children: [
                                Checkbox(
                                  value: _rememberMe,
                                  activeColor: ColorPalletes.primaryColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4.0),
                                  ),
                                  onChanged: (value) {
                                    setState(() {
                                      _rememberMe = value ?? false;
                                    });
                                  },
                                ),
                                const Text('Remember me'),

                                const Spacer(),
                                TextButton(
                                  onPressed: () {
                                    // Handle forgot password
                                  },
                                  child: Text(
                                    'Forgot Password?',
                                    style: TextStyle(
                                      color: ColorPalletes.primaryColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12.0),
                            ElevatedButton(
                              onPressed: () {
                                // Handle login action
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ColorPalletes.primaryColor,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16.0,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                              ),
                              child: const Text(
                                'Sign In',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),

                            SizedBox(height: 30.0),

                            Row(
                              children: [
                                Expanded(
                                  child: Divider(
                                    color: ColorPalletes.borderColor,
                                    thickness: 1.0,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0,
                                  ),
                                  child: Text(
                                    'or continue with',
                                    style: TextStyle(
                                      color: ColorPalletes.textDark.withOpacity(
                                        0.6,
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Divider(
                                    color: ColorPalletes.borderColor,
                                    thickness: 1.0,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            SizedBox(
                              width: double.infinity,
                              height: 48.0,
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  // Handle Google Sign-In
                                },
                                icon: SizedBox(
                                  height: 24.0,
                                  width: 24.0,
                                  child: SvgPicture.asset(
                                    'assets/icons/google_icon.svg',
                                  ),
                                ),
                                label: Text(
                                  'Sign in with Google',
                                  style: TextStyle(
                                    color: ColorPalletes.textDark,
                                    fontSize: 16.0,
                                  ),
                                ),
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(
                                    color: ColorPalletes.borderColor,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: 30.0),
                            Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Don't have an account? ",
                                    style: TextStyle(
                                      color: ColorPalletes.textDark.withOpacity(
                                        0.6,
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      // Handle navigation to Sign Up page
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const SignUpUser(),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      'Sign Up',
                                      style: TextStyle(
                                        color: ColorPalletes.primaryColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

InputDecoration _inputDecoration(String label) {
  return InputDecoration(
    hint: Text(label),
    contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
    fillColor: ColorPalletes.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.0),
      borderSide: BorderSide(color: ColorPalletes.textField),
    ),
  );
}
