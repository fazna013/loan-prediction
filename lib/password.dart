
import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class PasswordPage extends StatefulWidget {
  const PasswordPage({super.key});

  @override
  State<PasswordPage> createState() => _PasswordPageState();
}

class _PasswordPageState extends State<PasswordPage> {
  static const primary = Color(0xFF00412F);
  static const background = Color(0xFFF8FAF6);
  static const grey = Color(0xFF64716A);
  static const border = Color(0xFFBFC9C2);

  final emailController = TextEditingController();
  final otpController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  int step = 0;
  int otp = 0;
  int seconds = 30;

  bool hidePassword = true;
  bool hideConfirm = true;

  Timer? timer;

  @override
  void dispose() {
    timer?.cancel();
    emailController.dispose();
    otpController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  void sendOTP() {
    if (!emailController.text.trim().contains('@')) {
      message('Enter a valid email address');
      return;
    }

    generateOTP();

    setState(() {
      step = 1;
    });
  }

  void generateOTP() {
    otp = Random.secure().nextInt(900000) + 100000;

    otpController.clear();
    timer?.cancel();

    setState(() {
      seconds = 30;
    });

    timer = Timer.periodic(
      const Duration(seconds: 1),
      (t) {
        if (seconds > 0) {
          setState(() {
            seconds--;
          });
        } else {
          t.cancel();
        }
      },
    );

    // Demo only: OTP displayed for testing.
    message('Demo OTP: $otp');
  }

  void resendOTP() {
    if (seconds != 0) return;
    generateOTP();
  }

  void verifyOTP() {
    if (otpController.text.trim().length != 6) {
      message('Enter the 6-digit verification code');
      return;
    }

    if (int.tryParse(otpController.text.trim()) != otp) {
      message('Incorrect verification code');
      return;
    }

    timer?.cancel();

    setState(() {
      step = 2;
    });
  }

  void resetPassword() {
    if (passwordController.text.length < 6) {
      message('Password must contain at least 6 characters');
      return;
    }

    if (passwordController.text != confirmController.text) {
      message('Passwords do not match');
      return;
    }

    setState(() {
      step = 3;
    });
  }

  Widget heading(String title, String subtitle) {
    return Column(
      children: [
        const Icon(
          Icons.lock_reset_outlined,
          color: primary,
          size: 65,
        ),
        const SizedBox(height: 18),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: primary,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: grey,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget textField({
    required String label,
    required TextEditingController controller,
    IconData icon = Icons.lock_outline,
    bool obscure = false,
    VoidCallback? toggle,
    TextInputType keyboard = TextInputType.text,
    int? maxLength,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboard,
      maxLength: maxLength,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        suffixIcon: toggle == null
            ? null
            : IconButton(
                onPressed: toggle,
                icon: Icon(
                  obscure
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
        border: const OutlineInputBorder(),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: primary, width: 1.5),
        ),
      ),
    );
  }

  Widget actionButton(String title, VoidCallback action) {
    return SizedBox(
      height: 50,
      width: double.infinity,
      child: FilledButton(
        onPressed: action,
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          shape: const StadiumBorder(),
        ),
        child: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget emailStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        heading(
          'Forgot password?',
          'Enter your registered email address. '
              'We will send you a verification code.',
        ),
        const SizedBox(height: 30),
        textField(
          label: 'Email address',
          controller: emailController,
          icon: Icons.email_outlined,
          keyboard: TextInputType.emailAddress,
        ),
        const SizedBox(height: 22),
        actionButton('Send verification code', sendOTP),
      ],
    );
  }

  Widget verificationStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        heading(
          'Verify your email',
          'Enter the 6-digit verification code sent to '
              '${emailController.text}',
        ),
        const SizedBox(height: 30),
        textField(
          label: 'Verification code',
          controller: otpController,
          icon: Icons.verified_user_outlined,
          keyboard: TextInputType.number,
          maxLength: 6,
        ),
        const SizedBox(height: 20),
        actionButton('Verify code', verifyOTP),
        const SizedBox(height: 12),
        Center(
          child: TextButton(
            onPressed: seconds == 0 ? resendOTP : null,
            child: Text(
              seconds == 0
                  ? 'Resend code'
                  : 'Resend code in ${seconds}s',
            ),
          ),
        ),
        Center(
          child: TextButton(
            onPressed: () {
              setState(() {
                step = 0;
              });
            },
            child: const Text('Change email address'),
          ),
        ),
      ],
    );
  }

  Widget resetStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        heading(
          'Create new password',
          'Choose a new password for your account.',
        ),
        const SizedBox(height: 30),
        textField(
          label: 'New password',
          controller: passwordController,
          obscure: hidePassword,
          toggle: () {
            setState(() {
              hidePassword = !hidePassword;
            });
          },
        ),
        const SizedBox(height: 18),
        textField(
          label: 'Confirm new password',
          controller: confirmController,
          obscure: hideConfirm,
          toggle: () {
            setState(() {
              hideConfirm = !hideConfirm;
            });
          },
        ),
        const SizedBox(height: 22),
        actionButton('Reset password', resetPassword),
      ],
    );
  }

  Widget successStep() {
    return Column(
      children: [
        const Icon(
          Icons.check_circle_outline,
          size: 75,
          color: primary,
        ),
        const SizedBox(height: 20),
        const Text(
          'Password updated!',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: primary,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Your password has been reset successfully. '
          'You can now sign in using your new password.',
          textAlign: TextAlign.center,
          style: TextStyle(color: grey, height: 1.5),
        ),
        const SizedBox(height: 28),
        actionButton('Back to login', () {
          Navigator.pop(context);
        }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        title: const Text('Password recovery'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: border),
              ),
              child: step == 0
                  ? emailStep()
                  : step == 1
                      ? verificationStep()
                      : step == 2
                          ? resetStep()
                          : successStep(),
            ),
          ),
        ),
      ),
    );
  }
}
