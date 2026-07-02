import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../../repository/in_app_purchase_repository.dart';
import 'paywall_event.dart';
import 'paywall_state.dart';

class PaywallBloc extends Bloc<PaywallEvent, PaywallState> {
  final InAppPurchaseRepository _purchaseRepository;
  StreamSubscription<List<PurchaseDetails>>? _subscription;

  PaywallBloc(this._purchaseRepository)
      : super(const PaywallState(selectedPlan: 'weekly', isFreeTrialEnabled: true)) {

    _subscription = _purchaseRepository.purchaseStream.listen(
      _onPurchaseUpdate,
      onError: (error) {
        add(const ToggleFreeTrial(false));
      },
    );

    on<SelectPlan>((event, emit) {
      if (event.planType == 'weekly') {
        emit(state.copyWith(selectedPlan: event.planType, isFreeTrialEnabled: true));
      } else {
        emit(state.copyWith(selectedPlan: event.planType, isFreeTrialEnabled: false));
      }
    });

    on<ToggleFreeTrial>((event, emit) {
      emit(state.copyWith(isFreeTrialEnabled: event.isEnabled));
    });

    on<ProcessSubscription>((event, emit) async {
      emit(state.copyWith(isLoading: true, isPurchaseSuccess: false));
      try {
        await _purchaseRepository.buyPlan(state.selectedPlan);
      } catch (e) {
        emit(state.copyWith(isLoading: false));
      }
    });

    on<RestorePurchases>((event, emit) async {
      emit(state.copyWith(isLoading: true, isPurchaseSuccess: false));
      try {
        await _purchaseRepository.restoreAllPurchases();
      } catch (e) {
        emit(state.copyWith(isLoading: false));
      }
    });
  }

  void _onPurchaseUpdate(List<PurchaseDetails> purchaseDetailsList) async {
    for (var purchaseDetails in purchaseDetailsList) {
      if (purchaseDetails.status == PurchaseStatus.error ||
          purchaseDetails.status == PurchaseStatus.canceled) {

        await _purchaseRepository.completeTransaction(purchaseDetails);
        emit(state.copyWith(isLoading: false));

      } else if (purchaseDetails.status == PurchaseStatus.purchased ||
          purchaseDetails.status == PurchaseStatus.restored) {

        await _purchaseRepository.completeTransaction(purchaseDetails);

        emit(state.copyWith(
          isLoading: false,
          isFreeTrialEnabled: false,
          isPurchaseSuccess: true,
        ));
      }
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}