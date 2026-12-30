import 'package:material_ui/material_ui.dart';

import '../main.dart';
import '../theme.dart';
import '../widgets/common.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hide = true;
  bool _agreed = false;

  void _signUp() {
    final valid = _form.currentState!.validate();
    if (!valid || !_agreed) {
      if (!_agreed) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please accept the terms to continue')),
        );
      }
      return;
    }
    Navigator.pushNamedAndRemoveUntil(context, Routes.dashboard, (_) => false);
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BrandTitle(size: 25),
              const SizedBox(height: 34),
              Text('Join the circle',
                  style: AppTheme.brand(size: 38)),
              const SizedBox(height: 8),
              const Text('Create your account and start finding good things.',
                  style: TextStyle(color: AppColors.muted, fontSize: 15)),
              const SizedBox(height: 30),
              Form(
                key: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const FieldLabel('Full name'),
                    AuthField(
                      controller: _name,
                      hint: 'Your full name',
                      validator: (value) =>
                          value != null && value.trim().isNotEmpty
                              ? null
                              : 'Name is required',
                    ),
                    const SizedBox(height: 18),
                    const FieldLabel('Email address'),
                    AuthField(
                      controller: _email,
                      hint: 'you@example.com',
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) =>
                          value != null && value.contains('@')
                              ? null
                              : 'Enter a valid email',
                    ),
                    const SizedBox(height: 18),
                    const FieldLabel('Password'),
                    AuthField(
                      controller: _password,
                      hint: 'At least 8 characters',
                      obscure: _hide,
                      validator: (value) =>
                          value != null && value.length >= 8
                              ? null
                              : 'At least 8 characters',
                      suffix: IconButton(
                        onPressed: () => setState(() => _hide = !_hide),
                        icon: Icon(_hide
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: _agreed,
                          activeColor: AppColors.orange,
                          onChanged: (value) =>
                              setState(() => _agreed = value ?? false),
                        ),
                        const Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(top: 12),
                            child: Text(
                                'I agree to the Terms and Privacy Policy.'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    PrimaryButton(
                        label: 'Create account', onPressed: _signUp),
                    const SizedBox(height: 22),
                    const OrDivider(),
                    const SizedBox(height: 22),
                    SocialButton(
                        label: 'Continue with Google',
                        icon: const GoogleIcon(),
                        onPressed: () {}),
                    const SizedBox(height: 12),
                    SocialButton(
                        label: 'Continue with Facebook',
                        icon: const FacebookIcon(),
                        onPressed: () {}),
                    const SizedBox(height: 24),
                    Center(
                      child: TextButton(
                        onPressed: () =>
                            Navigator.pushReplacementNamed(context, Routes.login),
                        child: const Text('Already part of the circle? Log in',
                            style: TextStyle(color: AppColors.rust)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
