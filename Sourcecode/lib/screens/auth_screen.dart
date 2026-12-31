import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import '../widgets/brand.dart';
import '../widgets/labeled_field.dart';
import '../widgets/pill_button.dart';

// Satu formulir untuk dua tampilan yang memakai kolom email dan sandi yang sama.
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, required this.auth, required this.onLogin});
  final AuthService auth;
  final ValueChanged<String?> onLogin;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _repeat = TextEditingController();
  bool _register = false;
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _repeat.dispose();
    super.dispose();
  }

  void _switchMode() {
    FocusScope.of(context).unfocus();
    final email = _email.text.trim();
    _form.currentState?.reset();
    _email.text = email;
    _name.clear();
    _password.clear();
    _repeat.clear();
    setState(() => _register = !_register);
  }

  void _message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _submit() async {
    if (_busy || !_form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _busy = true);
    final email = normalizeEmail(_email.text);
    try {
      if (_register) {
        final created = await widget.auth.register(_name.text, email, _password.text);
        if (!mounted) return;
        if (created) {
          _switchMode();
          _message('Akun berhasil dibuat. Silakan masuk.');
        } else {
          _message('Email sudah terdaftar di perangkat ini.');
        }
      } else {
        final accepted = await widget.auth.login(email, _password.text);
        if (!mounted) return;
        if (accepted) {
          widget.onLogin(email);
        } else {
          _message('Email atau kata sandi salah.');
        }
      }
    } catch (_) {
      if (mounted) _message('Akun lokal tidak dapat diproses. Coba lagi.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<void>(
      canPop: !_register && !_busy,
      onPopInvokedWithResult: (popped, _) {
        if (!popped && _register && !_busy) _switchMode();
      },
      child: Scaffold(
        body: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: SingleChildScrollView(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsets.fromLTRB(24, _register ? 56 : 72, 24, 28),
                child: AbsorbPointer(
                  absorbing: _busy,
                  child: Form(
                    key: _form,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (!_register) ...[
                          const Brand(small: true),
                          const SizedBox(height: 23),
                        ],
                        Text(_register ? 'Buat akun' : 'Masuk', style: Styles.large),
                        const SizedBox(height: 17),
                        if (_register) ...[
                          const Text('Akun disimpan di perangkat ini.',
                              style: TextStyle(color: Palette.muted, fontSize: 14)),
                          const SizedBox(height: 16),
                          LabeledField(
                            key: const ValueKey('name'),
                            label: 'Nama',
                            hint: 'Nama kamu',
                            controller: _name,
                            validator: (name) => (name ?? '').trim().isEmpty
                                ? 'Nama wajib diisi.'
                                : null,
                          ),
                          const SizedBox(height: 16),
                        ],
                        LabeledField(
                          key: const ValueKey('email'),
                          label: 'Email',
                          hint: 'nama@email.com',
                          controller: _email,
                          keyboardType: TextInputType.emailAddress,
                          validator: validateEmail,
                        ),
                        const SizedBox(height: 16),
                        LabeledField(
                          key: const ValueKey('password'),
                          label: 'Kata sandi',
                          hint: 'Minimal 8 karakter',
                          controller: _password,
                          obscure: true,
                          validator: validatePassword,
                          action: _register ? TextInputAction.next : TextInputAction.done,
                          onSubmitted: _register ? null : (_) => _submit(),
                        ),
                        if (_register) ...[
                          const SizedBox(height: 16),
                          LabeledField(
                            key: const ValueKey('repeat'),
                            label: 'Ulangi kata sandi',
                            hint: 'Ketik lagi',
                            controller: _repeat,
                            obscure: true,
                            validator: (v) => v != _password.text ? 'Kata sandi berbeda.' : null,
                            action: TextInputAction.done,
                            onSubmitted: (_) => _submit(),
                          ),
                        ],
                        const SizedBox(height: 17),
                        PillButton(
                          label: _busy ? 'Memproses…' : (_register ? 'Daftar' : 'Masuk'),
                          onPressed: _busy ? null : _submit,
                        ),
                        if (!_register) ...[
                          const SizedBox(height: 17),
                          PillButton(
                            label: 'Masuk sebagai tamu',
                            background: Palette.yellow,
                            foreground: Palette.ink,
                            onPressed: () => widget.onLogin(null),
                          ),
                        ],
                        const SizedBox(height: 18),
                        TextButton(
                          onPressed: _busy ? null : _switchMode,
                          child: Text(_register
                              ? 'Sudah punya akun? Masuk'
                              : 'Belum punya akun? Daftar'),
                        ),
                      ],
                    ),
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
