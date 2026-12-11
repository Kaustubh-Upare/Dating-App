import 'package:dating_app/core/animation/app_motion.dart';
import 'package:dating_app/core/theme/app_spacing.dart';
import 'package:dating_app/core/widgets/app_button.dart';
import 'package:dating_app/core/widgets/app_text_field.dart';
import 'package:dating_app/features/auth/domain/auth_exception.dart';
import 'package:dating_app/features/auth/presentation/auth_providers.dart';
import 'package:dating_app/features/auth/presentation/validators.dart';
import 'package:dating_app/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isSubmitting = false;
  bool _sent = false;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      await ref
          .read(authRepositoryProvider)
          .sendPasswordReset(email: _emailController.text.trim());
      if (mounted) {
        setState(() => _sent = true);
      }
    } on AuthException catch (error) {
      if (mounted) {
        setState(() => _errorMessage = error.message);
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Reset your password',
      accent: 'password',
      subtitle:
          'Enter the email you signed up with and we will send a reset '
          'link.',
      child: AnimatedSize(
        duration: AppMotion.medium,
        curve: AppMotion.enter,
        alignment: Alignment.topCenter,
        child: AnimatedSwitcher(
          duration: AppMotion.medium,
          switchInCurve: AppMotion.enter,
          switchOutCurve: Curves.easeIn,
          layoutBuilder: (currentChild, previousChildren) => Stack(
            alignment: Alignment.topCenter,
            children: [...previousChildren, ?currentChild],
          ),
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.03),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },
          child: _sent
              ? KeyedSubtree(
                  key: const ValueKey('sent'),
                  child: _buildSent(context),
                )
              : KeyedSubtree(key: const ValueKey('form'), child: _buildForm()),
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(
            controller: _emailController,
            label: 'Email',
            hintText: 'you@example.com',
            prefixIcon: Icons.mail_outline,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.email],
            validator: validateEmail,
          ),
          AuthBannerSlot(message: _errorMessage),
          const SizedBox(height: AppSpacing.lg),
          AppButton(
            label: 'Send reset link',
            isLoading: _isSubmitting,
            onPressed: _submit,
          ),
          const SizedBox(height: AppSpacing.sm),
          TextButton(
            onPressed: _isSubmitting ? null : () => context.go('/login'),
            child: const Text('Back to sign in'),
          ),
          const SizedBox(height: AppSpacing.sm),
          const DemoModeNote(),
        ],
      ),
    );
  }

  Widget _buildSent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const AuthBanner(
          isError: false,
          message:
              'If an account exists for that email, a reset link has been '
              'sent.',
        ),
        const SizedBox(height: AppSpacing.lg),
        AppButton(
          label: 'Back to sign in',
          onPressed: () => context.go('/login'),
        ),
      ],
    );
  }
}
