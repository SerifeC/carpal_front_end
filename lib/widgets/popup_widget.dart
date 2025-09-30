import 'package:flutter/material.dart';

class PopupWidget extends StatelessWidget {
  final String title;
  final String message;
  final List<PopupAction> actions;
  final bool isDismissible;
  final Color? backgroundColor;
  final Color? textColor;

  const PopupWidget({
    super.key,
    required this.title,
    required this.message,
    this.actions = const [],
    this.isDismissible = true,
    this.backgroundColor,
    this.textColor,
  });

  static void show(
    BuildContext context, {
    required String title,
    required String message,
    List<PopupAction> actions = const [],
    bool isDismissible = true,
    Color? backgroundColor,
    Color? textColor,
  }) {
    showDialog(
      context: context,
      barrierDismissible: isDismissible,
      builder: (context) => PopupWidget(
        title: title,
        message: message,
        actions: actions,
        isDismissible: isDismissible,
        backgroundColor: backgroundColor,
        textColor: textColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: backgroundColor ?? Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Başlık
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: textColor ?? Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 15),
            
            // Mesaj
            Text(
              message,
              style: TextStyle(
                fontSize: 16,
                color: textColor ?? Colors.black54,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 20),
            
            // Butonlar
            if (actions.isNotEmpty)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: actions.map((action) => 
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: ElevatedButton(
                        onPressed: () {
                          if (Navigator.of(context).canPop()) {
                            Navigator.of(context).pop();
                          }
                          action.onPressed();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: action.backgroundColor ?? Colors.blue,
                          foregroundColor: action.textColor ?? Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(action.text),
                      ),
                    ),
                  ),
                ).toList(),
              )
            else
              ElevatedButton(
                onPressed: () {
                  if (Navigator.of(context).canPop()) {
                    Navigator.of(context).pop();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Tamam'),
              ),
          ],
        ),
      ),
    );
  }
}

class PopupAction {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;

  const PopupAction({
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
  });
}

// Özel popup türleri
class ConfirmationPopup extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onConfirm;
  final VoidCallback? onCancel;
  final String confirmText;
  final String cancelText;

  const ConfirmationPopup({
    super.key,
    required this.title,
    required this.message,
    required this.onConfirm,
    this.onCancel,
    this.confirmText = 'Evet',
    this.cancelText = 'Hayır',
  });

  static void show(
    BuildContext context, {
    required String title,
    required String message,
    required VoidCallback onConfirm,
    VoidCallback? onCancel,
    String confirmText = 'Evet',
    String cancelText = 'Hayır',
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => ConfirmationPopup(
        title: title,
        message: message,
        onConfirm: onConfirm,
        onCancel: onCancel,
        confirmText: confirmText,
        cancelText: cancelText,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopupWidget(
      title: title,
      message: message,
      actions: [
        PopupAction(
          text: cancelText,
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            }
            onCancel?.call();
          },
          backgroundColor: Colors.grey,
        ),
        PopupAction(
          text: confirmText,
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            }
            onConfirm();
          },
          backgroundColor: Colors.red,
        ),
      ],
    );
  }
}

class LoadingPopup extends StatelessWidget {
  final String message;

  const LoadingPopup({
    super.key,
    this.message = 'Yükleniyor...',
  });

  static void show(BuildContext context, {String message = 'Yükleniyor...'}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => LoadingPopup(message: message),
    );
  }

  static void hide(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 20),
            Text(
              message,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class SuccessPopup extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback? onOk;

  const SuccessPopup({
    super.key,
    this.title = 'Başarılı',
    required this.message,
    this.onOk,
  });

  static void show(
    BuildContext context, {
    String title = 'Başarılı',
    required String message,
    VoidCallback? onOk,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => SuccessPopup(
        title: title,
        message: message,
        onOk: onOk,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopupWidget(
      title: title,
      message: message,
      backgroundColor: Colors.green.shade50,
      textColor: Colors.green.shade800,
      actions: [
        PopupAction(
          text: 'Tamam',
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            }
            onOk?.call();
          },
          backgroundColor: Colors.green,
        ),
      ],
    );
  }
}

class ErrorPopup extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback? onOk;

  const ErrorPopup({
    super.key,
    this.title = 'Hata',
    required this.message,
    this.onOk,
  });

  static void show(
    BuildContext context, {
    String title = 'Hata',
    required String message,
    VoidCallback? onOk,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => ErrorPopup(
        title: title,
        message: message,
        onOk: onOk,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopupWidget(
      title: title,
      message: message,
      backgroundColor: Colors.red.shade50,
      textColor: Colors.red.shade800,
      actions: [
        PopupAction(
          text: 'Tamam',
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            }
            onOk?.call();
          },
          backgroundColor: Colors.red,
        ),
      ],
    );
  }
}



