import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:learning_firebase/constants/colors/color_palletes.dart';
import 'package:learning_firebase/core/validators/auth_validator.dart';
import 'package:learning_firebase/features/auth/screens/login_page.dart';
import 'package:learning_firebase/features/auth/widgets/signup_widgets/password_checker.dart';

class SignUpUser extends StatefulWidget {
  const SignUpUser({super.key});

  @override
  State<SignUpUser> createState() => _SignUpUserState();
}

class _SignUpUserState extends State<SignUpUser> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _firstnameController = TextEditingController();
  final TextEditingController _lastnameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  void _runValidation() {
    final pass = _passwordController.text.trim();
    final confirmPass = _confirmPasswordController.text.trim();
    final result = passwordValidation(pass, confirmPass);

    // final email = _emailController.text.trim();
    setState(() {
      _passState = result;
      // _isEmailValid = emailValidation(email)['isValid'] ?? false;
    });
  }

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_runValidation);
    _confirmPasswordController.addListener(_runValidation);
    // _emailController.addListener(_runValidation);
    _runValidation();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _firstnameController.dispose();
    _lastnameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Map<String, bool> _passState = {
    'hasMin': false,
    'hasUpper': false,
    'hasLower': false,
    'hasDigit': false,
    'hasSpecial': false,
    'matches': false,
    'isValid': false,
  };
  // bool _isEmailValid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: ColorPalletes.primaryColor,
      appBar: AppBar(
        title: const Text('Sign Up', style: TextStyle(color: Colors.white)),
        backgroundColor: ColorPalletes.primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final maxHeight = constraints.maxHeight;
          return SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: maxHeight),
              child: Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(26.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24.0),
                        topRight: Radius.circular(24.0),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 2,
                          offset: const Offset(0, -5),
                        ),
                      ],
                    ),
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Create an account',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: ColorPalletes.textDark,
                            ),
                          ),
                          Text(
                            'Sign up to get started!',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w200,
                              color: ColorPalletes.textLight,
                            ),
                          ),
                          SizedBox(height: 24),
                          TextFormField(
                            controller: _usernameController,
                            decoration: InputDecoration(hintText: 'Username'),
                          ),
                          SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: _firstnameController,
                                  decoration: InputDecoration(
                                    hintText: 'Firstname',
                                  ),
                                ),
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: TextFormField(
                                  controller: _lastnameController,
                                  decoration: InputDecoration(
                                    hintText: 'Lastname',
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          TextFormField(
                            controller: _emailController,
                            decoration: InputDecoration(hintText: 'Email'),
                          ),
                          SizedBox(height: 12),
                          TextFormField(
                            controller: _passwordController,
                            obscureText: !_isPasswordVisible,
                            decoration: InputDecoration(
                              hintText: 'Password',
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _isPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _isPasswordVisible = !_isPasswordVisible;
                                  });
                                },
                              ),
                            ),
                          ),
                          SizedBox(height: 12),
                          TextFormField(
                            controller: _confirmPasswordController,
                            obscureText: !_isConfirmPasswordVisible,
                            decoration: InputDecoration(
                              hintText: 'Confirm Password',
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _isConfirmPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _isConfirmPasswordVisible =
                                        !_isConfirmPasswordVisible;
                                  });
                                },
                              ),
                            ),
                          ),
                          SizedBox(height: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Here you can add password validation widgets
                              PasswordChecker(
                                text: 'At least 8 characters',
                                ok: _passState['hasMin'] ?? false,
                              ),
                              PasswordChecker(
                                text: 'Contains uppercase letter',
                                ok: _passState['hasUpper'] ?? false,
                              ),
                              PasswordChecker(
                                text: 'Contains lowercase letter',
                                ok: _passState['hasLower'] ?? false,
                              ),
                              PasswordChecker(
                                text: 'Contains a digit',
                                ok: _passState['hasDigit'] ?? false,
                              ),
                              PasswordChecker(
                                text: 'Contains a special character',
                                ok: _passState['hasSpecial'] ?? false,
                              ),
                              PasswordChecker(
                                text: 'Passwords match',
                                ok: _passState['matches'] ?? false,
                              ),
                            ],
                          ),
                          SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: () {
                              // Handle sign up logic here
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ColorPalletes.primaryColor,
                              padding: EdgeInsets.symmetric(vertical: 16.0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                            child: Text(
                              'Sign Up',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(height: 24),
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
                                  'or sign up with',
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
                          SizedBox(height: 30),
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
                                'Sign up with Google',
                                style: TextStyle(
                                  color: ColorPalletes.textDark,
                                  fontWeight: FontWeight.w500,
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
                          SizedBox(height: 12),
                          Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "Already have an account? ",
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
                                            const LoginPage(),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    'Log In',
                                    style: TextStyle(
                                      color: ColorPalletes.primaryColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 100),
                        ],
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
