import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wallet/screens/main/home/screens/deposit/dp_amount.dart';
import 'package:wallet/widgets/shared/app_text.dart';
import 'package:wallet/widgets/shared/blinking_cursor.dart';
import 'package:wallet/widgets/shared/numeric_keypad.dart';

class DepositScreen extends StatefulWidget {
  const DepositScreen({super.key});

  @override
  State<DepositScreen> createState() => _DepositScreenState();
}

class _DepositScreenState extends State<DepositScreen>
    with SingleTickerProviderStateMixin {
  String _phoneNumber = '';
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onNumberPressed(String number) {
    setState(() {
      if (_phoneNumber.isEmpty) {
        _animationController.forward();
      }
      _phoneNumber += number;
    });
  }

  void _onBackspacePressed() {
    setState(() {
      if (_phoneNumber.isNotEmpty) {
        _phoneNumber = _phoneNumber.substring(0, _phoneNumber.length - 1);
        if (_phoneNumber.isEmpty) {
          _animationController.reverse();
        }
      }
    });
  }

  void _onClearAll() {
    setState(() {
      _phoneNumber = '';
      _animationController.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final backgroundColor = colorScheme.brightness == Brightness.light
        ? colorScheme.surfaceContainer
        : colorScheme.surface;
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: AppText('Deposit Money', size: AppTextSize.lg),
        backgroundColor: backgroundColor,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Section 1: Message and text-input section
            Expanded(
              flex: 2,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Animated placeholder and text
                    AnimatedBuilder(
                      animation: _fadeAnimation,
                      builder: (context, child) {
                        return Column(
                          children: [
                            // Placeholder text with fade-in animation
                            Opacity(
                              opacity: _phoneNumber.isEmpty
                                  ? 1.0
                                  : _fadeAnimation.value,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Blinking cursor in placeholder
                                  if (_phoneNumber.isEmpty)
                                    BlinkingCursor(color: colorScheme.primary),
                                  AppText(
                                    'Enter Player ID',
                                    size: _phoneNumber.isEmpty
                                        ? AppTextSize.xl2
                                        : AppTextSize.sm,
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ],
                              ),
                            ),
                            // Phone number text with fade-in animation
                            if (_phoneNumber.isNotEmpty)
                              Opacity(
                                opacity: _fadeAnimation.value,
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      AppText(
                                        _phoneNumber,
                                        size: AppTextSize.xl3,
                                        color: colorScheme.primary,
                                      ),
                                      // Blinking cursor
                                      BlinkingCursor(
                                        color: colorScheme.primary,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),

                    // Paste button with icon and text
                  ],
                ),
              ),
            ),
            // Section 2: Keypad and button
            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  NumericKeypad(
                    showPasteKey: true,
                    backgroundColor: backgroundColor,
                    onNumberPressed: _onNumberPressed,
                    onBackspacePressed: _onBackspacePressed,
                    onClearAll: _onClearAll,
                  ),
                  SizedBox(height: 16),
                  // Continue button - always visible
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeIn,
                    padding: const EdgeInsets.only(bottom: 16),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.85,
                      child: ElevatedButton(
                        onPressed: _phoneNumber.isNotEmpty
                            ? () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const DpAmountScreen(),
                                  ),
                                );
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _phoneNumber.isNotEmpty
                              ? colorScheme.primary
                              : colorScheme.surfaceContainerHighest,
                          foregroundColor: _phoneNumber.isNotEmpty
                              ? colorScheme.onPrimary
                              : colorScheme.onSurfaceVariant,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text(
                              'CONTINUE',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                            ),
                            // SizedBox(width: 8),
                            // Icon(Icons.arrow_right_alt, size: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
