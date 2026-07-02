import 'package:equatable/equatable.dart';

class PaywallState extends Equatable {
  final String selectedPlan;
  final bool isFreeTrialEnabled;
  final bool isLoading;
  final bool isPurchaseSuccess;

  const PaywallState({
    required this.selectedPlan,
    required this.isFreeTrialEnabled,
    this.isLoading = false,
    this.isPurchaseSuccess = false,
  });

  PaywallState copyWith({
    String? selectedPlan,
    bool? isFreeTrialEnabled,
    bool? isLoading,
    bool? isPurchaseSuccess,
  }) {
    return PaywallState(
      selectedPlan: selectedPlan ?? this.selectedPlan,
      isFreeTrialEnabled: isFreeTrialEnabled ?? this.isFreeTrialEnabled,
      isLoading: isLoading ?? this.isLoading,
      isPurchaseSuccess: isPurchaseSuccess ?? this.isPurchaseSuccess,
    );
  }

  @override
  List<Object?> get props => [selectedPlan, isFreeTrialEnabled, isLoading, isPurchaseSuccess];
}