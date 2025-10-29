// lib/src/features/auth/presentation/screens/login_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../application/login_cubit.dart';
import '../../application/login_state.dart';
import '../widgets/app_logo.dart';
import '../widgets/animated_login_button.dart';
import '../../../../shared/widgets/custom_text_form_field.dart';
import '../../../../shared/widgets/custom_checkbox_tile.dart';
import '../../../../shared/widgets/debug_panel.dart';
import '../../core/utils/form_validators.dart';
import '../../core/utils/debouncer.dart';
import '../../../../core/theme/app_theme.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(body: const SafeArea(child: LoginForm())),
    );
  }
}

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  late final Debouncer _validationDebouncer;

  bool _isEmailValid = false;
  bool _isPasswordValid = false;

  @override
  void initState() {
    super.initState();
    _validationDebouncer = Debouncer(milliseconds: 300);
    _emailController.addListener(_onEmailChanged);
    _passwordController.addListener(_onPasswordChanged);
  }

  @override
  void dispose() {
    _validationDebouncer.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  void _onEmailChanged() {
    _validationDebouncer.run(() {
      if (mounted) {
        setState(() {
          _isEmailValid = FormValidators.isValidEmail(_emailController.text);
        });
      }
    });
  }

  void _onPasswordChanged() {
    _validationDebouncer.run(() {
      if (mounted) {
        setState(() {
          _isPasswordValid = FormValidators.isValidPassword(
            _passwordController.text,
          );
        });
      }
    });
  }

  void _handleLogin() {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState!.validate()) {
      context.read<LoginCubit>().login(
        _emailController.text,
        _passwordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        switch (state) {
          case LoginSuccess():
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('¡Bienvenido ${state.userEmail}!')),
            );
          case LoginFailure():
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          case LoginInitial():
          case LoginLoading():
            break;
        }
      },
      child: SingleChildScrollView(
        padding: 24.padding,
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              40.verticalSpace,

              // Logo responsivo
              const AppLogo(),
              32.verticalSpace,

              // Sección de encabezado
              _buildHeader(context),
              40.verticalSpace,

              // Campos del formulario
              _buildEmailField(),
              20.verticalSpace,
              _buildPasswordField(),
              20.verticalSpace,

              // Checkbox Remember Me
              _buildRememberMeCheckbox(),
              32.verticalSpace,

              // Botón de login
              _buildLoginButton(),
              20.verticalSpace,

              // Enlace de ayuda
              _buildHelpLink(),
              20.verticalSpace,

              // Panel de debug (solo en desarrollo)
              _buildDebugPanel(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          'Welcome Back',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        8.verticalSpace,
        Text(
          'Sign in to your account',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildEmailField() {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (previous, current) => previous.isLoading != current.isLoading,
      builder: (context, state) {
        return CustomTextFormField(
          label: 'Email Address',
          hintText: 'test@javerage.com',
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          focusNode: _emailFocusNode,
          enabled: !state.isLoading,
          onFieldSubmitted: (_) => _passwordFocusNode.requestFocus(),
          validator: FormValidators.validateEmail,
          suffixIcon: _emailController.text.isNotEmpty
              ? Icon(
                  _isEmailValid ? Icons.check_circle : Icons.error,
                  color: _isEmailValid
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.error,
                )
              : null,
        );
      },
    );
  }

  Widget _buildPasswordField() {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (previous, current) => previous.isLoading != current.isLoading,
      builder: (context, state) {
        return CustomTextFormField(
          label: 'Password',
          hintText: 'secret4',
          controller: _passwordController,
          isPassword: true,
          textInputAction: TextInputAction.done,
          focusNode: _passwordFocusNode,
          enabled: !state.isLoading,
          onFieldSubmitted: (_) => _handleLogin(),
          validator: FormValidators.validatePassword,
          prefixIcon: _passwordController.text.isNotEmpty
              ? Icon(
                  _isPasswordValid ? Icons.check_circle : Icons.error,
                  color: _isPasswordValid
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.error,
                )
              : null,
        );
      },
    );
  }

  Widget _buildRememberMeCheckbox() {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (previous, current) =>
          previous.isRememberMeChecked != current.isRememberMeChecked ||
          previous.isLoading != current.isLoading,
      builder: (context, state) {
        return CustomCheckboxTile(
          title: 'Remember Me',
          subtitle: 'Keep me signed in',
          value: state.isRememberMeChecked,
          enabled: !state.isLoading,
          onChanged: (value) {
            context.read<LoginCubit>().toggleRememberMe(value ?? false);
          },
        );
      },
    );
  }

  Widget _buildLoginButton() {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (previous, current) => previous.isLoading != current.isLoading,
      builder: (context, state) {
        final isFormValid = _isEmailValid && _isPasswordValid;

        return AnimatedLoginButton(
          isLoading: state.isLoading,
          isEnabled: isFormValid,
          onPressed: _handleLogin,
          text: 'Login',
        );
      },
    );
  }

  Widget _buildHelpLink() {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (previous, current) => previous.isLoading != current.isLoading,
      builder: (context, state) {
        return TextButton(
          onPressed: state.isLoading
              ? null
              : () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Credenciales válidas:\nEmail: test@javerage.com\nPassword: secret4',
                      ),
                    ),
                  );
                },
          child: const Text('Forgot Password?'),
        );
      },
    );
  }

  Widget _buildDebugPanel() {
    if (_emailController.text.isEmpty && _passwordController.text.isEmpty) {
      return const SizedBox.shrink();
    }

    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        final debugInfo =
            'Email Valid: ${_isEmailValid ? "✓" : "✗"} | '
            'Password Valid: ${_isPasswordValid ? "✓" : "✗"} | '
            'Form Valid: ${_isEmailValid && _isPasswordValid ? "✓" : "✗"} | '
            'State: ${state.runtimeType.toString().replaceAll('Login', '')}';

        return DebugPanel(
          title: state.isLoading
              ? 'Processing Login...'
              : 'Form Status (Real-time)',
          info: debugInfo,
          isLoading: state.isLoading,
        );
      },
    );
  }
}
