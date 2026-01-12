import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:injectable/injectable.dart';
import 'package:mobile_app/core/core.dart';

@LazySingleton(as: ToastService)
class ToastServiceImpl implements ToastService {
  @override
  void showError(String message) {
    _showToast(message: message, backgroundColor: Colors.red.shade700);
  }

  @override
  void showSuccess(String message) {
    _showToast(message: message, backgroundColor: Colors.green.shade700);
  }

  @override
  void showInfo(String message) {
    _showToast(message: message, backgroundColor: Colors.blue.shade700);
  }

  @override
  void showWarning(String message) {
    _showToast(message: message, backgroundColor: Colors.orange.shade700);
  }

  void _showToast({required String message, required Color backgroundColor}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.TOP_LEFT,
      backgroundColor: backgroundColor,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }
}
