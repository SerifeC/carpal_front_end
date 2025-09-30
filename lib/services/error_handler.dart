import 'package:flutter/material.dart';
import '../widgets/popup_widget.dart';

class ErrorHandler {
  static void showError(BuildContext context, String error, {String? title}) {
    String errorMessage = _getUserFriendlyErrorMessage(error);
    
    ErrorPopup.show(
      context,
      title: title ?? 'Hata',
      message: errorMessage,
    );
  }

  static void showSuccess(BuildContext context, String message, {String? title, VoidCallback? onOk}) {
    SuccessPopup.show(
      context,
      title: title ?? 'Başarılı',
      message: message,
      onOk: onOk,
    );
  }

  static void showLoading(BuildContext context, {String message = 'Yükleniyor...'}) {
    LoadingPopup.show(context, message: message);
  }

  static void hideLoading(BuildContext context) {
    LoadingPopup.hide(context);
  }

  static void showConfirmation(
    BuildContext context, {
    required String title,
    required String message,
    required VoidCallback onConfirm,
    VoidCallback? onCancel,
    String confirmText = 'Evet',
    String cancelText = 'Hayır',
  }) {
    ConfirmationPopup.show(
      context,
      title: title,
      message: message,
      onConfirm: onConfirm,
      onCancel: onCancel,
      confirmText: confirmText,
      cancelText: cancelText,
    );
  }

  static String _getUserFriendlyErrorMessage(String error) {
    // Firebase Auth hataları
    if (error.contains('invalid-credential')) {
      return 'E-posta adresi veya şifre hatalı. Lütfen bilgilerinizi kontrol edin.';
    } else if (error.contains('user-not-found')) {
      return 'Bu e-posta adresi ile kayıtlı kullanıcı bulunamadı.';
    } else if (error.contains('wrong-password')) {
      return 'Şifre hatalı. Lütfen şifrenizi kontrol edin.';
    } else if (error.contains('email-already-in-use')) {
      return 'Bu e-posta adresi zaten kullanımda. Lütfen farklı bir e-posta adresi deneyin.';
    } else if (error.contains('weak-password')) {
      return 'Şifre çok zayıf. Lütfen daha güçlü bir şifre seçin.';
    } else if (error.contains('invalid-email')) {
      return 'Geçersiz e-posta adresi. Lütfen doğru formatta bir e-posta adresi girin.';
    } else if (error.contains('too-many-requests')) {
      return 'Çok fazla deneme yapıldı. Lütfen bir süre sonra tekrar deneyin.';
    } else if (error.contains('user-disabled')) {
      return 'Bu hesap devre dışı bırakılmış. Lütfen destek ekibi ile iletişime geçin.';
    } else if (error.contains('network-request-failed')) {
      return 'İnternet bağlantınızı kontrol edin ve tekrar deneyin.';
    } else if (error.contains('timeout')) {
      return 'İşlem zaman aşımına uğradı. Lütfen tekrar deneyin.';
    }
    
    // Firebase Firestore hataları
    else if (error.contains('permission-denied')) {
      return 'Bu işlem için yetkiniz bulunmuyor.';
    } else if (error.contains('unavailable')) {
      return 'Servis şu anda kullanılamıyor. Lütfen daha sonra tekrar deneyin.';
    } else if (error.contains('unauthenticated')) {
      return 'Oturum süreniz dolmuş. Lütfen tekrar giriş yapın.';
    }
    
    // Kamera hataları
    else if (error.contains('camera-permission')) {
      return 'Kamera izni gerekli. Lütfen ayarlardan kamera iznini verin.';
    } else if (error.contains('camera-not-available')) {
      return 'Kamera kullanılamıyor. Lütfen cihazınızı kontrol edin.';
    }
    
    // Genel hatalar
    else if (error.contains('not-found')) {
      return 'Aranan öğe bulunamadı.';
    } else if (error.contains('already-exists')) {
      return 'Bu öğe zaten mevcut.';
    } else if (error.contains('invalid-argument')) {
      return 'Geçersiz bilgi girişi. Lütfen bilgilerinizi kontrol edin.';
    } else if (error.contains('resource-exhausted')) {
      return 'Kaynak yetersiz. Lütfen daha sonra tekrar deneyin.';
    } else if (error.contains('failed-precondition')) {
      return 'İşlem için gerekli koşullar sağlanamadı.';
    } else if (error.contains('aborted')) {
      return 'İşlem iptal edildi.';
    } else if (error.contains('out-of-range')) {
      return 'Geçersiz değer aralığı.';
    } else if (error.contains('unimplemented')) {
      return 'Bu özellik henüz desteklenmiyor.';
    } else if (error.contains('internal')) {
      return 'Sunucu hatası. Lütfen daha sonra tekrar deneyin.';
    } else if (error.contains('unavailable')) {
      return 'Servis kullanılamıyor. Lütfen daha sonra tekrar deneyin.';
    } else if (error.contains('data-loss')) {
      return 'Veri kaybı oluştu. Lütfen tekrar deneyin.';
    }
    
    // Bilinmeyen hatalar
    else {
      return 'Beklenmeyen bir hata oluştu. Lütfen tekrar deneyin.';
    }
  }

  // Hata loglama (gelecekte analytics için)
  static void logError(String error, {String? context, Map<String, dynamic>? metadata}) {
    // TODO: Firebase Crashlytics veya başka bir analytics servisi entegre edilebilir
    print('Error logged: $error');
    if (context != null) print('Context: $context');
    if (metadata != null) print('Metadata: $metadata');
  }
}



