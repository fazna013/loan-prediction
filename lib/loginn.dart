
import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

import 'password.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with TickerProviderStateMixin {

  static const primary = Color(0xFF00412F);
  static const background = Color(0xFFF8FAF6);
  static const secondary = Color(0xFFCDE9DA);

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  late AnimationController pageController;
  late AnimationController logoController;
  late AnimationController floatingController;

  late Animation<double> fadeAnimation;
  late Animation<Offset> slideAnimation;
  late Animation<double> logoScale;
  late Animation<double> logoRotation;

  bool hidePassword = true;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    pageController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    floatingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);

    fadeAnimation = CurvedAnimation(
      parent: pageController,
      curve: Curves.easeIn,
    );

    slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.18),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: pageController,
        curve: Curves.easeOutCubic,
      ),
    );

    logoScale = CurvedAnimation(
      parent: logoController,
      curve: Curves.elasticOut,
    );

    logoRotation = Tween<double>(
      begin: -0.15,
      end: 0,
    ).animate(
      CurvedAnimation(
        parent: logoController,
        curve: Curves.easeOutBack,
      ),
    );

    pageController.forward();
    logoController.forward();
  }

  @override
  void dispose() {
    pageController.dispose();
    logoController.dispose();
    floatingController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> signIn() async {
    if (!formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sign in successful!'),
        backgroundColor: primary,
        duration: Duration(seconds: 1),
      ),
    );

    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginPage(),
      ),
    );
  }

  Widget animatedField({
    required int index,
    required Widget child,
  }) {
    final start = index * 0.12;

    return AnimatedBuilder(
      animation: pageController,
      builder: (context, _) {
        final progress = CurvedAnimation(
          parent: pageController,
          curve: Interval(
            start,
            math.min(start + 0.65, 1.0),
            curve: Curves.easeOutCubic,
          ),
        ).value;

        return Opacity(
          opacity: progress,
          child: Transform.translate(
            offset: Offset(0, 25 * (1 - progress)),
            child: child,
          ),
        );
      },
    );
  }

  Widget inputField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required IconData icon,
    bool password = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: primary,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 9),
        TextFormField(
          controller: controller,
          obscureText: password && hidePassword,
          keyboardType: password
              ? TextInputType.visiblePassword
              : TextInputType.emailAddress,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: primary),
            suffixIcon: password
                ? IconButton(
                    icon: Icon(
                      hidePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: primary,
                    ),
                    onPressed: () {
                      setState(() {
                        hidePassword = !hidePassword;
                      });
                    },
                  )
                : null,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 18,
              horizontal: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: secondary),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: secondary),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(
                color: primary,
                width: 1.5,
              ),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your ${password ? 'password' : 'email'}';
            }

            if (!password &&
                !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                    .hasMatch(value)) {
              return 'Enter a valid email address';
            }

            if (password && value.length < 6) {
              return 'Password must contain at least 6 characters';
            }

            return null;
          },
        ),
      ],
    );
  }

  Widget floatingCircle({
    required double size,
    required double left,
    required double top,
    required double phase,
  }) {
    return AnimatedBuilder(
      animation: floatingController,
      builder: (context, child) {
        final movement = math.sin(
          floatingController.value * math.pi * 2 + phase,
        ) * 15;

        return Positioned(
          left: left,
          top: top + movement,
          child: child!,
        );
      },
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: secondary.withValues(alpha: 0.35),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: Stack(
        children: [

          // Floating background decorations
          Positioned.fill(
            child: IgnorePointer(
              child: Stack(
                children: [
                  floatingCircle(
                    size: 170,
                    left: -65,
                    top: 90,
                    phase: 0,
                  ),
                  floatingCircle(
                    size: 120,
                    left: MediaQuery.of(context).size.width - 65,
                    top: 360,
                    phase: 2,
                  ),
                  floatingCircle(
                    size: 90,
                    left: 35,
                    top: 650,
                    phase: 4,
                  ),
                ],
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 25,
                ),
                child: FadeTransition(
                  opacity: fadeAnimation,
                  child: SlideTransition(
                    position: slideAnimation,
                    child: Column(
                      children: [

                        const SizedBox(height: 15),

                        // Animated logo
                        ScaleTransition(
                          scale: logoScale,
                          child: AnimatedBuilder(
                            animation: logoRotation,
                            builder: (context, child) {
                              return Transform.rotate(
                                angle: logoRotation.value,
                                child: child,
                              );
                            },
                            child: Container(
                              height: 85,
                              width: 85,
                              decoration: BoxDecoration(
                                color: primary,
                                borderRadius: BorderRadius.circular(27),
                                boxShadow: [
                                  BoxShadow(
                                    color: primary.withValues(alpha: 0.22),
                                    blurRadius: 22,
                                    offset: const Offset(0, 9),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.account_balance_wallet_outlined,
                                color: Colors.white,
                                size: 43,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        animatedField(
                          index: 1,
                          child: const Column(
                            children: [
                              Text(
                                'CrediLens AI',
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: primary,
                                ),
                              ),
                              SizedBox(height: 7),
                              Text(
                                'Smart Loan Eligibility Prediction',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Login card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: secondary,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: primary.withValues(alpha: 0.06),
                                blurRadius: 25,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Form(
                            key: formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                animatedField(
                                  index: 2,
                                  child: const Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Welcome Back!',
                                        style: TextStyle(
                                          fontSize: 26,
                                          fontWeight: FontWeight.bold,
                                          color: primary,
                                        ),
                                      ),
                                      SizedBox(height: 7),
                                      Text(
                                        'Sign in to continue to your account.',
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 28),

                                animatedField(
                                  index: 3,
                                  child: inputField(
                                    label: 'Email Address',
                                    hint: 'Enter your email',
                                    controller: emailController,
                                    icon: Icons.email_outlined,
                                  ),
                                ),

                                const SizedBox(height: 22),

                                animatedField(
                                  index: 4,
                                  child: inputField(
                                    label: 'Password',
                                    hint: 'Enter your password',
                                    controller: passwordController,
                                    icon: Icons.lock_outline,
                                    password: true,
                                  ),
                                ),

                                animatedField(
                                  index: 5,
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                const PasswordPage(),
                                          ),
                                        );
                                      },
                                      child: const Text(
                                        'Forgot Password?',
                                        style: TextStyle(
                                          color: primary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 12),

                                // Animated sign in button
                                animatedField(
                                  index: 6,
                                  child: SizedBox(
                                    width: double.infinity,
                                    height: 55,
                                    child: ElevatedButton(
                                      onPressed:
                                          isLoading ? null : signIn,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: primary,
                                        foregroundColor: Colors.white,
                                        disabledBackgroundColor: primary,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                        ),
                                      ),
                                      child: AnimatedSwitcher(
                                        duration: const Duration(
                                          milliseconds: 300,
                                        ),
                                        child: isLoading
                                            ? const SizedBox(
                                                key: ValueKey('loading'),
                                                height: 23,
                                                width: 23,
                                                child:
                                                    CircularProgressIndicator(
                                                  color: Colors.white,
                                                  strokeWidth: 2,
                                                ),
                                              )
                                            : const Text(
                                                'Sign In',
                                                key: ValueKey('signin'),
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight:
                                                      FontWeight.bold,
                                                ),
                                              ),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 20),

                                animatedField(
                                  index: 7,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      const Flexible(
                                        child: Text(
                                          "Don't have an account?",
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  const LoginPage(),
                                            ),
                                          );
                                        },
                                        child: const Text(
                                          'Create Account',
                                          style: TextStyle(
                                            color: primary,
                                            fontWeight: FontWeight.bold,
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

                        const SizedBox(height: 25),

                        const Text(
                          'Your financial journey starts here.',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),

                        const SizedBox(height: 15),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
