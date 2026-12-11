import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Tracks whether the user has passed the 18+ age gate in this session.
///
/// In-memory only for Phase 2; persistence arrives with the backend phase.
final ageGateConfirmedProvider = NotifierProvider<AgeGateController, bool>(
  AgeGateController.new,
);

class AgeGateController extends Notifier<bool> {
  @override
  bool build() => false;

  void confirm() => state = true;
}
