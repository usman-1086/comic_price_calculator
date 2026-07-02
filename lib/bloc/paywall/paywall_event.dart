import 'package:equatable/equatable.dart';

abstract class PaywallEvent extends Equatable {
  const PaywallEvent();

  @override
  List<Object?> get props => [];
}

class SelectPlan extends PaywallEvent {
  final String planType;
  const SelectPlan(this.planType);

  @override
  List<Object?> get props => [planType];
}

class ToggleFreeTrial extends PaywallEvent {
  final bool isEnabled;
  const ToggleFreeTrial(this.isEnabled);

  @override
  List<Object?> get props => [isEnabled];
}

class ProcessSubscription extends PaywallEvent {
  const ProcessSubscription();
}

class RestorePurchases extends PaywallEvent {
  const RestorePurchases();
}