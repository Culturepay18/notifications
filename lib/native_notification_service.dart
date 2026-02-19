import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class NativeNotificationService {
  static const MethodChannel _channel = MethodChannel(
    'com.example.notification/native_notifications',
  );

  bool get _isAndroidDevice =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<bool> requestPermission() async {
    if (!_isAndroidDevice) {
      return false;
    }

    try {
      final granted = await _channel.invokeMethod<bool>('requestPermission');
      return granted ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  Future<void> showImmediateNotification() async {
    await _invoke('showImmediate');
  }

  Future<void> scheduleNotification() async {
    await _invoke('scheduleNotification');
  }

  Future<void> scheduleRepeatingNotification() async {
    await _invoke('scheduleRepeatingNotification');
  }

  Future<void> showBigTextNotification() async {
    await _invoke('showBigTextNotification');
  }

  Future<void> cancelRepeatingNotification() async {
    await _invoke('cancelRepeatingNotification');
  }

  Future<void> _invoke(String method) async {
    if (!_isAndroidDevice) {
      throw UnsupportedError(
        'Demo sa a fet pou Android nan vesyon aktyel la.',
      );
    }

    try {
      await _channel.invokeMethod<void>(method);
    } on MissingPluginException {
      throw UnsupportedError(
        'Native channel notifikasyon an pa disponib.',
      );
    }
  }
}
