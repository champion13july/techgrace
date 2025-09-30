import 'dart:io';

import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:jv_scan_new/core/utils/shr_helper.dart';

import 'api_helper.dart';

class SubscriptionManager {
  final InAppPurchase _iap = InAppPurchase.instance;

  SubscriptionManager();

  // Initialize connection for iOS purchases
  Future<bool> initConnection() async {
    if (!Platform.isIOS) return false;
    print("await _iap.isAvailable() => ${await _iap.isAvailable()}");
    return await _iap.isAvailable();
  }

  // Load products from the App Store using product IDs
  Future<List<ProductDetails>> loadProducts(List<String> productIds) async {
    final response = await _iap.queryProductDetails(productIds.toSet());

    print("response =< ${response.notFoundIDs}");
    print("response =< ${response.error?.code}");
    print("response =< ${response.error?.message}");
    print("response =< ${response.error?.details}");
    print("response =< ${response.error?.source}");
    print("response =< ${response.productDetails}");

    return response.productDetails;
  }

  // Purchase the selected product
  Future<void> purchaseProduct(ProductDetails product) async {
    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();

    print("map['user_id'] ${map['user_id']}");

    final purchaseParam = PurchaseParam(
      productDetails: product,
      applicationUserName: map['user_id'], // This ties user to purchase
    );
    await _iap.buyNonConsumable(purchaseParam: purchaseParam);
  }

  // Listen for purchase status updates and handle them
  void listenToPurchases(Function(String receipt, String productId) onSuccess) {
    _iap.purchaseStream.listen((purchases) async {
      for (final purchase in purchases) {
        if (purchase.status == PurchaseStatus.purchased) {
          final receiptData = purchase.verificationData.serverVerificationData;
          final productId = purchase.productID;
          await _iap.completePurchase(purchase);
          onSuccess(receiptData, productId);
        } else if (purchase.status == PurchaseStatus.error) {
          debugPrint("Purchase Error: ${purchase.error}");
        }
      }
    });
  }

  // Notify backend of the subscription intent before purchase
  Future<void> notifyServerIntent(String productId) async {
    await ApiHelper.apiHelper.notifyServerIntent(
      productId: productId,
    );
  }

  // Send Apple receipt to backend for verification after purchase
  Future<void> sendReceiptToBackend(String receipt, String productId) async {
    await ApiHelper.apiHelper.sendReceiptToBackend(
      receiptData: receipt,
      productId: productId,
    );
  }
}
