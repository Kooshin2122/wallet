import 'package:flutter/material.dart';
import 'package:wallet/widgets/shared/app_text.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colorScheme.surface,
              colorScheme.surface,
              colorScheme.surfaceContainer,
            ],
          ),
        ),
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () => FocusScope.of(context).unfocus(),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 6),
                        AppText(
                          'Welcome back',
                          size: AppTextSize.xl3,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          'Sign in to continue',
                          size: AppTextSize.md,
                          color: colorScheme.onSurfaceVariant,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 28),

                        // Username (no border, surface background)
                        AppText(
                          'Username',
                          size: AppTextSize.sm,
                          color: colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          textInputAction: TextInputAction.next,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          cursorColor: colorScheme.onSurfaceVariant,
                          decoration: InputDecoration(
                            hintText: 'Enter your username',
                            filled: true,
                            fillColor: colorScheme.surfaceContainerHighest
                                .withOpacity(
                                  Theme.of(context).brightness ==
                                          Brightness.light
                                      ? 0.5
                                      : 0.4,
                                ),
                            prefixIcon: Icon(
                              Icons.person_3_outlined,
                              color: colorScheme.onSurfaceVariant,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 16,
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // Password (no border, surface background)
                        AppText(
                          'Password',
                          size: AppTextSize.sm,
                          color: colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        _PasswordField(colorScheme: colorScheme),

                        const SizedBox(height: 24),

                        // Sign in button (Material + InkWell to control foreground/background exactly)
                        SizedBox(
                          height: 52,
                          child: Material(
                            color: colorScheme.primary,
                            borderRadius: BorderRadius.circular(10),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(10),
                              onTap: () {},
                              child: Center(
                                child: AppText(
                                  'Sign in',
                                  size: AppTextSize.md,
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.onPrimary,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Footer note
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.lock_outline_rounded,
                              size: 16,
                              color: colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 8),
                            AppText(
                              'Your credentials are encrypted',
                              size: AppTextSize.sm,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ],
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

class _PasswordField extends StatefulWidget {
  final ColorScheme colorScheme;
  const _PasswordField({required this.colorScheme});

  @override
  State<_PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<_PasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: _obscure,
      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      cursorColor: widget.colorScheme.onSurfaceVariant,
      decoration: InputDecoration(
        hintText: 'Enter your password',
        filled: true,
        fillColor: widget.colorScheme.surfaceContainerHighest.withOpacity(
          Theme.of(context).brightness == Brightness.light ? 0.5 : 0.4,
        ),

        prefixIcon: Icon(
          Icons.lock_clock_outlined,
          color: widget.colorScheme.onSurfaceVariant,
        ),
        suffixIcon: IconButton(
          onPressed: () => setState(() => _obscure = !_obscure),
          icon: Icon(
            _obscure
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            color: widget.colorScheme.onSurfaceVariant,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }
}
