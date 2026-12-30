import 'package:material_ui/material_ui.dart';

import '../main.dart';
import '../theme.dart';
import '../widgets/common.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hide = true;

  void _logIn() {
    if (!_form.currentState!.validate()) return;
    Navigator.pushNamedAndRemoveUntil(context, Routes.dashboard, (_) => false);
  }

  @override
  void dispose() {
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
              const SizedBox(height: 38),
              Text('Welcome back',
                  style: AppTheme.brand(size: 38)),
              const SizedBox(height: 8),
              const Text('Sign in to continue your circle.',
                  style: TextStyle(color: AppColors.muted, fontSize: 15)),
              const SizedBox(height: 32),
              Form(
                key: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const FieldLabel('Email address'),
                    AuthField(
                      controller: _email,
                      hint: 'you@example.com',
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) => value != null &&
                              value.contains('@')
                          ? null
                          : 'Enter a valid email',
                    ),
                    const SizedBox(height: 20),
                    const FieldLabel('Password'),
                    AuthField(
                      controller: _password,
                      hint: 'Enter your password',
                      obscure: _hide,
                      validator: (value) =>
                          value != null && value.isNotEmpty
                              ? null
                              : 'Password is required',
                      suffix: IconButton(
                        onPressed: () => setState(() => _hide = !_hide),
                        icon: Icon(_hide
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined),
                      ),
                    ),
                    const SizedBox(height: 28),
                    PrimaryButton(label: 'Log in', onPressed: _logIn),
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
                    const SizedBox(height: 26),
                    Center(
                      child: TextButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, Routes.signup),
                        child: const Text('New to the circle? Create account',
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
