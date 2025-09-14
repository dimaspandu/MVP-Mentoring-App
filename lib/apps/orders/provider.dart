import 'dart:async';

import 'package:flutter/material.dart';

class ProviderListOrders extends ChangeNotifier {
  var _orders = [];
  int _viewedIndex = 0;
  bool _copiedTextVisible = false;

  get orders => _orders;
  get viewedIndex => _viewedIndex;
  get copiedTextVisible => _copiedTextVisible;

  void setOrders(dynamic value) {
    _orders.add(value);
    notifyListeners();
  }

  void setOrdersViewed(int value) {
    _viewedIndex = value;
    notifyListeners();
  }

  void setOrdersStatus(String status) {
    _orders[_viewedIndex]['status'] = status;
    notifyListeners();
  }

  void setCopiedTextVisible(bool value) {
    _copiedTextVisible = value;

    if (_copiedTextVisible) {
      Timer(Duration(milliseconds: 500), () {
        _copiedTextVisible = false;
        notifyListeners();
      }); // reset
    }

    notifyListeners();
  }

}

final providerListOrders = ProviderListOrders();
