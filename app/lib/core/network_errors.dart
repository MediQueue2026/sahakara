import 'dart:async';

import 'package:firebase_core/firebase_core.dart';

bool isNetworkError(Object error) {
  if (error is TimeoutException) return true;

  if (error is FirebaseException) {
    final code = error.code.toLowerCase();
    if (code.contains('network') ||
        code.contains('unavailable') ||
        code.contains('deadline-exceeded') ||
        code.contains('timeout')) {
      return true;
    }
  }

  final message = error.toString().toLowerCase();
  return message.contains('network') ||
      message.contains('socketexception') ||
      message.contains('failed host lookup') ||
      message.contains('connection timed out') ||
      message.contains('connection reset');
}
