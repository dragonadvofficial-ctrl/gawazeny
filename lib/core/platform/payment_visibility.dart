import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;

/// External payment methods (Vodafone Cash, InstaPay, voucher codes) are
/// hidden on iOS: Apple requires digital subscriptions to use In-App
/// Purchase, so the iOS release ships free with no payment entry points.
/// Android and web keep the existing external payment flow unchanged.
bool get hideExternalPayments => !kIsWeb && Platform.isIOS;
