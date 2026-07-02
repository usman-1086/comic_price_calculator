import 'dart:async';
import 'package:in_app_purchase/in_app_purchase.dart';

class InAppPurchaseRepository {
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;

  final bool isTesting = true;

  final StreamController<List<PurchaseDetails>> _mockStreamController =
  StreamController<List<PurchaseDetails>>.broadcast();

  Stream<List<PurchaseDetails>> get purchaseStream =>
      isTesting ? _mockStreamController.stream : _inAppPurchase.purchaseStream;

  static const String weeklyId = 'weekly_subscription_id';
  static const String yearlyId = 'yearly_subscription_id';
  static const String lifetimeId = 'lifetime_consumable_id';

  Future<bool> isStoreAvailable() async {
    try {
      if (isTesting) return true;
      return await _inAppPurchase.isAvailable();
    } catch (e) {
      throw Exception("Store availability check failed: ${e.toString()}");
    }
  }

  Future<void> buyPlan(String planType) async {
    try {
      final bool available = await isStoreAvailable();
      if (!available) throw Exception('Google Play Store is currently unavailable.');

      if (isTesting) {
        await Future.delayed(const Duration(seconds: 1));
        final fakePurchase = PurchaseDetails(
          purchaseID: 'mock_id_${DateTime.now().millisecondsSinceEpoch}',
          productID: '${planType}_id',
          verificationData: PurchaseVerificationData(
            localVerificationData: 'mock',
            serverVerificationData: 'mock',
            source: 'mock',
          ),
          transactionDate: DateTime.now().millisecondsSinceEpoch.toString(),
          status: PurchaseStatus.purchased,
        );
        _mockStreamController.add([fakePurchase]);
        return;
      }

      String targetProductId = weeklyId;
      if (planType == 'yearly') targetProductId = yearlyId;
      if (planType == 'lifetime') targetProductId = lifetimeId;

      final ProductDetailsResponse response =
      await _inAppPurchase.queryProductDetails({targetProductId});

      if (response.notFoundIDs.isNotEmpty) {
        throw Exception('Product ID ($targetProductId) not found in Play Console.');
      }

      if (response.productDetails.isEmpty) {
        throw Exception('No product details returned from Play Store.');
      }

      final ProductDetails productDetails = response.productDetails.first;
      final PurchaseParam purchaseParam = PurchaseParam(productDetails: productDetails);

      if (planType == 'lifetime') {
        await _inAppPurchase.buyConsumable(purchaseParam: purchaseParam);
      } else {
        await _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
      }

    } catch (e) {
      throw Exception('Purchase Failed: ${e.toString()}');
    }
  }

  Future<void> restoreAllPurchases() async {
    try {
      final bool available = await isStoreAvailable();
      if (!available) throw Exception('Store not available');

      if (isTesting) {
        await Future.delayed(const Duration(seconds: 1));
        final fakeRestore = PurchaseDetails(
          purchaseID: 'mock_restore_123',
          productID: 'weekly_id',
          verificationData: PurchaseVerificationData(localVerificationData: 'mock', serverVerificationData: 'mock', source: 'mock'),
          transactionDate: DateTime.now().millisecondsSinceEpoch.toString(),
          status: PurchaseStatus.restored,
        );
        _mockStreamController.add([fakeRestore]);
        return;
      }

      await _inAppPurchase.restorePurchases();
    } catch (e) {
      throw Exception('Restore Failed: ${e.toString()}');
    }
  }

  Future<void> completeTransaction(PurchaseDetails purchaseDetails) async {
    if (!isTesting && purchaseDetails.pendingCompletePurchase) {
      await _inAppPurchase.completePurchase(purchaseDetails);
    }
  }
}