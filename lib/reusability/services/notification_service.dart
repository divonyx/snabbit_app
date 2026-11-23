import 'dart:io';
import 'package:flutter/services.dart';
import '../utils/utils.dart';

class NotificationService {
  static const MethodChannel _channel = MethodChannel(
    'com.snabbit.app/notifications',
  );

  static Future<bool> requestPermission() async {
    if (!Platform.isAndroid) return true;
    try {
      final bool? granted = await _channel.invokeMethod<bool>(
        'requestPermission',
      );
      return granted ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> isPermissionGranted() async {
    if (!Platform.isAndroid) return true;
    try {
      final bool? granted = await _channel.invokeMethod<bool>(
        'checkPermission',
      );
      return granted ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<void> requestPermissionOnFirstInstall() async {
    try {
      final granted = await isPermissionGranted();
      if (!granted) {
        final result = await requestPermission();
        if (result) {
          Future.delayed(const Duration(milliseconds: 1500), () {
            showWelcomeNotification();
          });
        }
      }
    } catch (_) {}
  }

  static Future<bool> showNotification({
    required String title,
    required String body,
    int? id,
  }) async {
    if (!Platform.isAndroid) return false;
    try {
      final bool? success = await _channel
          .invokeMethod<bool>('showNotification', {
            'id': id ?? (DateTime.now().millisecondsSinceEpoch % 100000),
            'title': title,
            'body': body,
          });
      return success ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<void> showWelcomeNotification() async {
    await showNotification(
      id: 1001,
      title: 'Welcome to Snabbit! 🎉',
      body:
          'Explore trusted house help, deep cleaning & daily chores at your doorstep.',
    );
  }

  static Future<void> showBookingConfirmedNotification({
    required String service,
    required String date,
    required String time,
  }) async {
    await showNotification(
      id: 2001,
      title: 'Booking Confirmed! 🎉',
      body: '$service is scheduled for $date at $time.',
    );
  }

  static Future<void> showBookingCancelledNotification({
    required String service,
  }) async {
    await showNotification(
      id: 2002,
      title: 'Booking Cancelled',
      body: 'Your $service booking has been cancelled.',
    );
  }

  static Future<void> showWalletNotification({
    required num amount,
    required String type,
  }) async {
    await showNotification(
      id: 3001,
      title: 'Snabbit Wallet Updated 💳',
      body: '₹$amount has been credited to your Snabbit Wallet.',
    );
  }
}
