import 'package:flutter/material.dart';

class ListMapProvider extends ChangeNotifier{

   final List<Map<String, dynamic>> _mData = [];

  //events
  void addData(Map<String, dynamic> data){
  _mData.add(data);
    notifyListeners();
  }

  void updateData(int index, Map<String, dynamic> updateddata) {
    _mData[index] = updateddata;
      notifyListeners();
    // if (index >= 0 && index < _mData.length) {
    //   _mData[index] = updateddata;
    //   notifyListeners();
    // }
  }

  void deleteData(int index) {
    _mData.removeAt(index);
      notifyListeners();
  }

  List<Map<String, dynamic>> getData() => _mData;

}