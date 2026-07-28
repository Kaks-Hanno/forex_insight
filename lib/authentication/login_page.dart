import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../authentication/auth_services.dart';
import '../navigation/navigation.dart';
import '../last page/about_page.dart';
import '../forgot password/forgot_password_page.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AppNavigator {
  /// Helper method to navigate to MainNavigation with slide animation
  static void goToMainNavigation(BuildContext context) {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, __, ___) => const MainNavigation(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          final tween =
              Tween(begin: begin, end: end).chain(CurveTween(curve: Curves.easeOut));
          return SlideTransition(position: animation.drive(tween), child: child);
        },
      ),
    );
  }

  /// Helper method to navigate to ForgotPasswordPage with slide animation
  static void goToForgotPassword(BuildContext context) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const ForgotPasswordPage(),
        transitionsBuilder: (_, animation, __, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          final tween =
              Tween(begin: begin, end: end).chain(CurveTween(curve: Curves.easeOut));
          return SlideTransition(position: animation.drive(tween), child: child);
        },
      ),
    );
  }

  /// Helper method to navigate to AboutPage
  static void goToAboutPage(BuildContext context, int initialPage) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AboutPage(initialPage: initialPage),
      ),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with SingleTickerProviderStateMixin {
  late TabController _tab;

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _signupUsernameController = TextEditingController();
  final TextEditingController _signupEmailController = TextEditingController();
  final TextEditingController _signupPasswordController = TextEditingController();
  final TextEditingController _signupConfirmPasswordController =
      TextEditingController();

  bool _loginPasswordVisible = false;
  bool _signupPasswordVisible = false;
  bool _signupConfirmPasswordVisible = false;

  final AuthService _authService = AuthService();
  final GoogleSignIn _googleSignIn = GoogleSignIn.standard();

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
    _tab.addListener(() => setState(() {}));
  }

  void _showErrorMessage([String? message]) {
    showCupertinoDialog(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: const Text(
          "Incorrect Email or Password",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Text(message ?? "Please check your details and try again"),
        ),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "OK",
              style: TextStyle(color: Colors.greenAccent),
            ),
          ),
        ],
      ),
    );
  }

  void _onLoginSuccess() {
    AppNavigator.goToMainNavigation(context);
  }

  void _showGoogleConfirmationModal(GoogleSignInAccount googleUser) {
    final firstName = googleUser.displayName?.split(" ").first ?? "User";

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF152222).withOpacity(0.95),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Container(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Spacer(),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child:
                          const Icon(Icons.close, size: 28, color: Colors.greenAccent),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 16, color: Colors.white70),
                    children: [
                      const TextSpan(
                          text:
                              "By continuing, Google will share your name, email address, and profile picture with Forex Insight. See "),
                      TextSpan(
                        text: "Privacy Policy",
                        style: const TextStyle(
                            color: Colors.greenAccent,
                            decoration: TextDecoration.underline),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () => AppNavigator.goToAboutPage(context, 1),
                      ),
                      const TextSpan(text: " and "),
                      TextSpan(
                        text: "Terms of Service",
                        style: const TextStyle(
                            color: Colors.greenAccent,
                            decoration: TextDecoration.underline),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () => AppNavigator.goToAboutPage(context, 0),
                      ),
                      const TextSpan(text: "."),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Row(
  children: [
    CircleAvatar(
      radius: 28,
      backgroundImage: googleUser.photoUrl != null
          ? NetworkImage(googleUser.photoUrl!)
          : null,
      child: googleUser.photoUrl == null
          ? const Icon(Icons.person, size: 32, color: Colors.greenAccent)
          : null,
    ),
    const SizedBox(width: 15),

    Expanded(   // ⭐ THIS FIXES THE OVERFLOW
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            googleUser.displayName ?? "",
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            googleUser.email,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.white70,
            ),
            overflow: TextOverflow.ellipsis, // optional
          ),
        ],
      ),
    ),
  ],
),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      Navigator.pop(context);
                      try {
                        final googleAuth = await googleUser.authentication;
                        final credential = GoogleAuthProvider.credential(
                          idToken: googleAuth.idToken,
                          accessToken: googleAuth.accessToken,
                        );
                        final userCredential = await FirebaseAuth.instance
                            .signInWithCredential(credential);
                        if (userCredential.user != null) _onLoginSuccess();
                      } catch (e) {
                        _showErrorMessage();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.greenAccent,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(
                      "Continue as $firstName",
                      style: const TextStyle(
                          color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleGoogleSignIn() async {
    try {
      await _googleSignIn.signOut();
      final googleUser = await _googleSignIn.signIn();
      if (googleUser != null) _showGoogleConfirmationModal(googleUser);
    } catch (e) {
      _showErrorMessage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1616),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Center(
                child: Icon(Icons.lock, color: Colors.greenAccent, size: 80)),
            const SizedBox(height: 20),
            Center(
              child: TabBar(
                controller: _tab,
                labelColor: Colors.greenAccent,
                unselectedLabelColor: Colors.white54,
                indicatorColor: Colors.greenAccent,
                indicatorWeight: 3,
                labelStyle:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                unselectedLabelStyle:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                splashFactory: NoSplash.splashFactory,
                overlayColor: MaterialStateProperty.all(Colors.transparent),
                tabs: const [
                  Tab(text: "LOGIN"),
                  Tab(text: "SIGNUP"),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                _tab.index == 0
                    ? "Welcome back you've been missed"
                    : "Let's create an account for you",
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w500, color: Colors.white),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: TabBarView(
                controller: _tab,
                children: [_loginContent(), _signupContent()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Login Tab
  Widget _loginContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 20),
          _inputField(Icons.person, "Email", controller: _usernameController),
          const SizedBox(height: 15),
          _inputField(
            Icons.lock,
            "Password",
            controller: _passwordController,
            isPassword: true,
            isVisible: _loginPasswordVisible,
            toggleVisibility: () =>
                setState(() => _loginPasswordVisible = !_loginPasswordVisible),
          ),
          const SizedBox(height: 5),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => AppNavigator.goToForgotPassword(context),
              style: const ButtonStyle(
                overlayColor: MaterialStatePropertyAll(Colors.transparent),
                splashFactory: NoSplash.splashFactory,
                padding: MaterialStatePropertyAll(EdgeInsets.zero),
                minimumSize: MaterialStatePropertyAll(Size(0, 0)),
              ),
              child: const Text(
                "Forgot Password?",
                style: TextStyle(
                    color: Colors.greenAccent,
                    fontWeight: FontWeight.w500,
                    fontSize: 14),
              ),
            ),
          ),
          const SizedBox(height: 20),
          _submitButton("LOGIN", onPressed: () async {
            final email = _usernameController.text.trim();
            final password = _passwordController.text.trim();
            if (email.isEmpty || password.isEmpty) {
              _showErrorMessage();
              return;
            }
            try {
              final user = await _authService.login(email: email, password: password);
              if (user != null) _onLoginSuccess();
            } catch (e) {
              _showErrorMessage();
            }
          }),
          const SizedBox(height: 15),
          const Text(
            "Or continue with",
            style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 15),
          _socialLoginButtonNoHit(
            "Continue with Google",
            Colors.white,
            Colors.black,
            onPressed: _handleGoogleSignIn,
            imagePath: "assets/images/google.png",
          ),
          const SizedBox(height: 20),
          _termsTextLogin(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Signup Tab
  Widget _signupContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 10),
          _inputField(Icons.person, "Username", controller: _signupUsernameController),
          const SizedBox(height: 15),
          _inputField(Icons.email, "Email", controller: _signupEmailController),
          const SizedBox(height: 15),
          _inputField(
            Icons.lock,
            "Password",
            controller: _signupPasswordController,
            isPassword: true,
            isVisible: _signupPasswordVisible,
            toggleVisibility: () =>
                setState(() => _signupPasswordVisible = !_signupPasswordVisible),
          ),
          const SizedBox(height: 15),
          _inputField(
            Icons.lock,
            "Confirm Password",
            controller: _signupConfirmPasswordController,
            isPassword: true,
            isVisible: _signupConfirmPasswordVisible,
            toggleVisibility: () => setState(
                () => _signupConfirmPasswordVisible = !_signupConfirmPasswordVisible),
          ),
          const SizedBox(height: 20),
          _submitButton("SIGNUP", onPressed: () async {
            final username = _signupUsernameController.text.trim();
            final email = _signupEmailController.text.trim();
            final password = _signupPasswordController.text.trim();
            final confirmPassword = _signupConfirmPasswordController.text.trim();
            if (username.isEmpty ||
                email.isEmpty ||
                password.isEmpty ||
                confirmPassword.isEmpty) {
              _showErrorMessage();
              return;
            }
            try {
              final user = await _authService.signUp(
                  username: username,
                  email: email,
                  password: password,
                  confirmPassword: confirmPassword);
              if (user != null) _onLoginSuccess();
            } catch (e) {
              _showErrorMessage();
            }
          }),
          const SizedBox(height: 15),
          const Text(
            "Or continue with",
            style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 15),
          _socialLoginButtonNoHit(
            "Continue with Google",
            Colors.white,
            Colors.black,
            onPressed: _handleGoogleSignIn,
            imagePath: "assets/images/google.png",
          ),
          const SizedBox(height: 20),
          _termsTextSignup(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // INPUT FIELD
  Widget _inputField(IconData icon, String hint,
      {required TextEditingController controller,
      bool isPassword = false,
      bool isVisible = false,
      VoidCallback? toggleVisibility}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF122020),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.greenAccent.withOpacity(0.25)),
        boxShadow: [BoxShadow(blurRadius: 6, color: Colors.black.withOpacity(0.4))],
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword ? !isVisible : false,
        style: const TextStyle(color: Colors.white, fontSize: 16),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.greenAccent),
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white54),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(15),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    isVisible ? Icons.visibility : Icons.visibility_off,
                    color: Colors.greenAccent,
                  ),
                  onPressed: toggleVisibility,
                )
              : null,
        ),
      ),
    );
  }

  Widget _submitButton(String text, {required VoidCallback onPressed}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.greenAccent,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(
          text,
          style: const TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }

  Widget _socialLoginButtonNoHit(String text, Color backgroundColor, Color textColor,
      {required VoidCallback onPressed, String? imagePath}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.greenAccent.withOpacity(0.3))),
          shadowColor: Colors.transparent,
        ).copyWith(
          overlayColor: const MaterialStatePropertyAll(Colors.transparent),
          splashFactory: NoSplash.splashFactory,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (imagePath != null)
              Image.asset(imagePath, height: 24, width: 24, fit: BoxFit.contain)
            else
              const Text(
                "G",
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.black, fontSize: 22),
              ),
            const SizedBox(width: 10),
            Text(
              text,
              style: TextStyle(
                  color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  // TERMS
  Widget _termsTextLogin() {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: const TextStyle(
            color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
        children: [
          const TextSpan(text: "Your use of this app is subject to our "),
          TextSpan(
            text: "Terms of Service",
            style: const TextStyle(
                color: Colors.greenAccent, decoration: TextDecoration.underline),
            recognizer: TapGestureRecognizer()
              ..onTap = () => AppNavigator.goToAboutPage(context, 0),
          ),
          const TextSpan(text: " and "),
          TextSpan(
            text: "Privacy Policy",
            style: const TextStyle(
                color: Colors.greenAccent, decoration: TextDecoration.underline),
            recognizer: TapGestureRecognizer()
              ..onTap = () => AppNavigator.goToAboutPage(context, 1),
          ),
          const TextSpan(text: "."),
        ],
      ),
    );
  }

  Widget _termsTextSignup() {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: const TextStyle(
            color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
        children: [
          const TextSpan(text: "App use is subject to "),
          TextSpan(
            text: "Terms",
            style: const TextStyle(
                color: Colors.greenAccent, decoration: TextDecoration.underline),
            recognizer: TapGestureRecognizer()
              ..onTap = () => AppNavigator.goToAboutPage(context, 0),
          ),
          const TextSpan(text: " & "),
          TextSpan(
            text: "Privacy Policy",
            style: const TextStyle(
                color: Colors.greenAccent, decoration: TextDecoration.underline),
            recognizer: TapGestureRecognizer()
              ..onTap = () => AppNavigator.goToAboutPage(context, 1),
          ),
          const TextSpan(text: "."),
        ],
      ),
    );
  }
}
