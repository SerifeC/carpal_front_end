import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../widgets/gradient_background.dart';
import '../widgets/rounded_button.dart';
import '../widgets/popup_widget.dart';
import '../services/auth_service.dart';
import '../services/error_handler.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _resetPassword() async {
    if (_emailController.text.isEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('E-posta Gerekli'),
          content: const Text('Şifre sıfırlama e-postası göndermek için e-posta adresinizi girin'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Tamam'),
            ),
          ],
        ),
      );
      return;
    }

    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      await authService.sendPasswordResetEmail(_emailController.text.trim());
      
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('E-posta Gönderildi'),
            content: Text('${_emailController.text} adresine şifre sıfırlama bağlantısı gönderildi'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Tamam'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        String errorMessage = 'E-posta gönderilemedi';
        if (e.toString().contains('user-not-found')) {
          errorMessage = 'Bu e-posta adresi ile kayıtlı kullanıcı bulunamadı';
        } else if (e.toString().contains('invalid-email')) {
          errorMessage = 'Geçersiz e-posta adresi formatı';
        }
        
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Hata'),
            content: Text(errorMessage),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Tamam'),
              ),
            ],
          ),
        );
      }
    }
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      print('Giriş denemesi: ${_emailController.text.trim()}');
      
      final result = await authService.signInWithEmailAndPassword(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );
      
      print('Giriş sonucu: ${result?.user?.email}');
      
      if (mounted) {
        // Başarılı giriş sonrası direkt ana menüye git
        context.go('/main-menu');
      }
    } catch (e) {
      print('Giriş hatası: $e');
      if (mounted) {
        String errorMessage = 'Beklenmeyen bir hata oluştu';
        String errorTitle = 'Giriş Hatası';
        
        // Hata tipine göre mesaj belirle
        if (e.toString().contains('user-not-found')) {
          errorMessage = 'Bu e-posta adresi ile kayıtlı kullanıcı bulunamadı';
          errorTitle = 'E-posta Hatası';
        } else if (e.toString().contains('wrong-password')) {
          errorMessage = 'Girdiğiniz şifre yanlış';
          errorTitle = 'Şifre Hatası';
        } else if (e.toString().contains('invalid-email')) {
          errorMessage = 'Geçersiz e-posta adresi formatı';
          errorTitle = 'E-posta Hatası';
        } else if (e.toString().contains('user-disabled')) {
          errorMessage = 'Bu hesap devre dışı bırakılmış';
          errorTitle = 'Hesap Hatası';
        } else if (e.toString().contains('too-many-requests')) {
          errorMessage = 'Çok fazla başarısız deneme. Lütfen daha sonra tekrar deneyin';
          errorTitle = 'Çok Fazla Deneme';
        } else if (e.toString().contains('network-request-failed')) {
          errorMessage = 'İnternet bağlantınızı kontrol edin';
          errorTitle = 'Bağlantı Hatası';
        }
        
        // Basit dialog göster
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(errorTitle),
            content: Text(errorMessage),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Tamam'),
              ),
            ],
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: GradientBackground(
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: MediaQuery.of(context).size.height - 40,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(60),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Image.asset(
                          'assets/images/cerrahpasa_logo.png',
                          width: 80,
                          height: 80,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 40),
                      
                      // Başlık
                      const Text(
                        'Giriş Yap',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 30),
                      
                      // Email alanı
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: 'E-posta',
                          prefixIcon: const Icon(Icons.email, color: Colors.white70),
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.9),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'E-posta adresi gerekli';
                          }
                          if (!value.contains('@')) {
                            return 'Geçerli bir e-posta adresi girin';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      
                      // Şifre alanı
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: 'Şifre',
                          prefixIcon: const Icon(Icons.lock, color: Colors.white70),
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.9),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Şifre gerekli';
                          }
                          if (value.length < 6) {
                            return 'Şifre en az 6 karakter olmalı';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 30),
                      
                      // Giriş butonu
                      RoundedButton(
                        text: _isLoading ? 'Giriş yapılıyor...' : 'Giriş Yap',
                        onPressed: _isLoading ? null : _login,
                        width: double.infinity,
                        height: 50,
                      ),
                      const SizedBox(height: 20),
                      
                      // Şifremi unuttum butonu
                      TextButton(
                        onPressed: _resetPassword,
                        child: const Text(
                          'Şifremi Unuttum',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 10),
                      
                      // Kayıt ol linki
                      TextButton(
                        onPressed: () => context.go('/register'),
                        child: const Text(
                          'Hesabınız yok mu? Kayıt olun',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
