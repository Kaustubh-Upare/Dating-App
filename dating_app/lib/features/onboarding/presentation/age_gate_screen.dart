import 'package:dating_app/core/theme/app_spacing.dart';
import 'package:dating_app/core/widgets/app_button.dart';
import 'package:dating_app/core/widgets/app_text_field.dart';
import 'package:dating_app/features/auth/domain/age.dart';
import 'package:dating_app/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:dating_app/features/onboarding/presentation/age_gate_controller.dart';
import 'package:dating_app/features/onboarding/presentation/widgets/date_of_birth_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class AgeGateScreen extends ConsumerStatefulWidget {
  const AgeGateScreen({super.key});

  @override
  ConsumerState<AgeGateScreen> createState() => _AgeGateScreenState();
}

class _AgeGateScreenState extends ConsumerState<AgeGateScreen> {
  final _birthDateController = TextEditingController();
  DateTime? _birthDate;
  String? _errorMessage;
  bool _isPicking = false;

  @override
  void dispose() {
    _birthDateController.dispose();
    super.dispose();
  }

  Future<void> _pickBirthDate() async {
    if (_isPicking) {
      return;
    }
    _isPicking = true;

    final now = DateTime.now();
    final initialDate =
        _birthDate ?? DateTime(now.year - 18, now.month, now.day);
    try {
      final selected = await DateOfBirthPickerSheet.show(
        context,
        initialDate: initialDate,
        maximumDate: now,
      );
      if (selected != null) {
        _birthDateController.text = _formatDate(selected);
        setState(() {
          _birthDate = selected;
          _errorMessage = null;
        });
      }
    } finally {
      _isPicking = false;
    }
  }

  void _submit() {
    final birthDate = _birthDate;
    if (birthDate == null) {
      setState(() => _errorMessage = 'Select your date of birth.');
      return;
    }
    if (!isAtLeast18(birthDate, DateTime.now())) {
      setState(
        () => _errorMessage = 'You must be 18 or older to use this app.',
      );
      return;
    }
    ref.read(ageGateConfirmedProvider.notifier).confirm();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Before we start',
      accent: 'start',
      subtitle: 'This app is for adults. Enter your date of birth to continue.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(
            label: 'Date of birth',
            hintText: 'Select a date',
            prefixIcon: Icons.cake_outlined,
            readOnly: true,
            onTap: _pickBirthDate,
            canRequestFocus: false,
            enableInteractiveSelection: false,
            controller: _birthDateController,
          ),
          AuthBannerSlot(message: _errorMessage),
          const SizedBox(height: AppSpacing.lg),
          AppButton(label: 'Continue', onPressed: _submit),
          const SizedBox(height: AppSpacing.md),
          Text(
            'You must be at least 18 years old to use this app.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }
}
