import 'package:flutter/material.dart';
import 'package:flutterquiz/core/theme/app_theme.dart';
import 'package:flutterquiz/core/theme/gradients.dart';
import 'package:flutterquiz/ui/widgets/decorative_elements.dart';

class SignInScreenNew extends StatefulWidget {
  const SignInScreenNew({super.key});

  @override
  State<SignInScreenNew> createState() => _SignInScreenNewState();
}

class _SignInScreenNewState extends State<SignInScreenNew> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ConfettiBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(IbeereSpacing.xl),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: IbeereSpacing.xxxl),
                  Center(
                    child: Container(
                      height: 120,
                      child: Image.asset(
                        'assets/images/login_acc.svg',
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.account_circle,
                            size: 120,
                            color: IbeereColors.primary,
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: IbeereSpacing.xxxl),
                  const Text(
                    'Welcome Back!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: IbeereTypography.xxxl,
                      fontWeight: IbeereTypography.bold,
                      color: IbeereColors.gray800,
                      fontFamily: IbeereTypography.fontFamily,
                    ),
                  ),
                  const SizedBox(height: IbeereSpacing.sm),
                  const Text(
                    'Sign in to continue',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: IbeereTypography.base,
                      color: IbeereColors.gray600,
                      fontFamily: IbeereTypography.fontFamily,
                    ),
                  ),
                  const SizedBox(height: IbeereSpacing.xxxl),
                  _buildTextField(
                    controller: _emailController,
                    label: 'Email or Phone',
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: IbeereSpacing.lg),
                  _buildTextField(
                    controller: _passwordController,
                    label: 'Password',
                    icon: Icons.lock_outline,
                    obscureText: _obscurePassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: IbeereColors.gray500,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: IbeereSpacing.md),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(
                          color: IbeereColors.primary,
                          fontSize: IbeereTypography.sm,
                          fontWeight: IbeereTypography.medium,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: IbeereSpacing.xl),
                  GradientButton(
                    text: 'Sign In',
                    onPressed: () {},
                    height: 56,
                    gradient: IbeereGradients.pink,
                  ),
                  const SizedBox(height: IbeereSpacing.xl),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: IbeereColors.gray300,
                          thickness: 1,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: IbeereSpacing.md,
                        ),
                        child: Text(
                          'Or continue with',
                          style: TextStyle(
                            color: IbeereColors.gray500,
                            fontSize: IbeereTypography.sm,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: IbeereColors.gray300,
                          thickness: 1,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: IbeereSpacing.xl),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildSocialButton(
                        icon: Icons.g_mobiledata,
                        onPressed: () {},
                      ),
                      const SizedBox(width: IbeereSpacing.lg),
                      _buildSocialButton(
                        icon: Icons.apple,
                        onPressed: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: IbeereSpacing.xxxl),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account? ",
                        style: TextStyle(
                          color: IbeereColors.gray600,
                          fontSize: IbeereTypography.base,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          'Sign Up',
                          style: TextStyle(
                            color: IbeereColors.primary,
                            fontSize: IbeereTypography.base,
                            fontWeight: IbeereTypography.semibold,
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
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: IbeereColors.surface,
        borderRadius: BorderRadius.circular(IbeereBorderRadius.lg),
        boxShadow: const [IbeereShadows.sm],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        style: const TextStyle(
          fontSize: IbeereTypography.base,
          fontFamily: IbeereTypography.fontFamily,
        ),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: IbeereColors.gray500),
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(IbeereBorderRadius.lg),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: IbeereColors.surface,
          contentPadding: const EdgeInsets.all(IbeereSpacing.lg),
        ),
      ),
    );
  }

  Widget _buildSocialButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: IbeereColors.surface,
        shape: BoxShape.circle,
        boxShadow: const [IbeereShadows.sm],
      ),
      child: IconButton(
        icon: Icon(icon, size: 32),
        color: IbeereColors.gray700,
        onPressed: onPressed,
      ),
    );
  }
}
