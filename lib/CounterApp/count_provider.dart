import 'package:flutter/material.dart';

class CountProvider extends ChangeNotifier {
  int _count = 0;

//getValue
  int getCount() => _count;

  //Events
  void increment() {
    _count++;
    notifyListeners();
  }

  void decrement() {
    if (_count > 0) {
      _count--;
      notifyListeners();
    }
  }
}