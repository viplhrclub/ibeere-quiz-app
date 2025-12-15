import 'package:flutter/material.dart';
import 'package:flutterquiz/core/theme/app_theme.dart';
import 'package:flutterquiz/core/theme/gradients.dart';
import 'package:flutterquiz/ui/widgets/decorative_elements.dart';

class SignUpScreenNew extends StatefulWidget {
  const SignUpScreenNew({super.key});

  @override
  State<SignUpScreenNew> createState() => _SignUpScreenNewState();
}

class _SignUpScreenNewState extends State<SignUpScreenNew> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _referralController = TextEditingController();
  bool _obscurePassword = true;
  bool _hasReferralCode = false;
  int _selectedAvatarIndex = 0;

  final List<String> _avatarPaths = [
    'assets/config/profile/1.svg',
    'assets/config/profile/2.svg',
    'assets/config/profile/3.svg',
    'assets/config/profile/4.svg',
    'assets/config/profile/5.svg',
    'assets/config/profile/6.svg',
    'assets/config/profile/7.svg',
    'assets/config/profile/8.svg',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _referralController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: IbeereColors.gray700),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ConfettiBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(IbeereSpacing.xl),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Create Account',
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
                    'Choose your avatar',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: IbeereTypography.base,
                      color: IbeereColors.gray600,
                      fontFamily: IbeereTypography.fontFamily,
                    ),
                  ),
                  const SizedBox(height: IbeereSpacing.xl),
                  _buildAvatarSelector(),
                  const SizedBox(height: IbeereSpacing.xl),
                  _buildTextField(
                    controller: _nameController,
                    label: 'Enter your name',
                    icon: Icons.person_outline,
                  ),
                  const SizedBox(height: IbeereSpacing.lg),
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
                  const SizedBox(height: IbeereSpacing.lg),
                  Row(
                    children: [
                      Icon(Icons.card_giftcard_outlined,
                          color: IbeereColors.gray500),
                      const SizedBox(width: IbeereSpacing.sm),
                      const Text(
                        'I have an invitation Code',
                        style: TextStyle(
                          fontSize: IbeereTypography.base,
                          color: IbeereColors.gray700,
                          fontFamily: IbeereTypography.fontFamily,
                        ),
                      ),
                      const Spacer(),
                      Switch(
                        value: _hasReferralCode,
                        onChanged: (value) {
                          setState(() {
                            _hasReferralCode = value;
                          });
                        },
                        activeColor: IbeereColors.primary,
                      ),
                    ],
                  ),
                  if (_hasReferralCode) ...[
                    const SizedBox(height: IbeereSpacing.lg),
                    _buildTextField(
                      controller: _referralController,
                      label: 'Enter referral Code here',
                      icon: Icons.confirmation_number_outlined,
                    ),
                  ],
                  const SizedBox(height: IbeereSpacing.xxxl),
                  GradientButton(
                    text: 'Continue',
                    onPressed: () {},
                    height: 56,
                    gradient: IbeereGradients.pink,
                  ),
                  const SizedBox(height: IbeereSpacing.xl),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Already have an account? ',
                        style: TextStyle(
                          color: IbeereColors.gray600,
                          fontSize: IbeereTypography.base,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          'Sign In',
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

  Widget _buildAvatarSelector() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _avatarPaths.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedAvatarIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedAvatarIndex = index;
              });
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: IbeereSpacing.sm),
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: isSelected ? IbeereGradients.pink : null,
                  border: !isSelected
                      ? Border.all(color: IbeereColors.gray300, width: 2)
                      : null,
                  boxShadow: isSelected ? const [IbeereShadows.md] : null,
                ),
                padding: EdgeInsets.all(isSelected ? 3 : 0),
                child: CircleAvatar(
                  backgroundColor:
                      isSelected ? Colors.white : IbeereColors.gray100,
                  child: Icon(
                    Icons.person,
                    size: 40,
                    color: isSelected
                        ? IbeereColors.primary
                        : IbeereColors.gray500,
                  ),
                ),
              ),
            ),
          );
        },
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
}
