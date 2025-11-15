import 'package:flutter/material.dart';
import 'package:wallet/widgets/shared/app_text.dart';
import 'package:wallet/widgets/shared/blinking_cursor.dart';
import 'package:wallet/widgets/shared/numeric_keypad.dart';

class DpAmountScreen extends StatefulWidget {
  const DpAmountScreen({super.key});

  @override
  State<DpAmountScreen> createState() => _DpAmountScreenState();
}

class _DpAmountScreenState extends State<DpAmountScreen> {
  String _amount = '0';
  String? _selectedChip;
  final List<String> _defaultAmounts = [
    '100',
    '200',
    '300',
    '400',
    '500',
    '1,000',
    '1,500',
    '2,000',
    '5,000',
    '10,000',
  ];

  void _onAmountPressed(String number) {
    setState(() {
      if (_selectedChip != null) {
        _selectedChip = null;
        _amount = '0';
      }

      if (_amount == '0') {
        _amount = number;
      } else {
        _amount += number;
      }
    });
  }

  void _onAmountBackspacePressed() {
    setState(() {
      if (_selectedChip != null) {
        _selectedChip = null;
        _amount = '0';
        return;
      }

      if (_amount.length > 1) {
        _amount = _amount.substring(0, _amount.length - 1);
      } else {
        _amount = '0';
      }
    });
  }

  void _onClearAll() {
    setState(() {
      _amount = '0';
      _selectedChip = null;
    });
  }

  void _onChipSelected(String amount) {
    setState(() {
      _selectedChip = amount;
      _amount = amount.replaceAll(',', '');
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final backgroundColor = colorScheme.brightness == Brightness.light
        ? colorScheme.surfaceContainer
        : colorScheme.surface;
    //
    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(backgroundColor: backgroundColor, centerTitle: true),
      body: Container(
        color: backgroundColor,
        child: SafeArea(
          child: Column(
            children: [
              // Section 1: Message and text-input section
              Expanded(
                flex: 2,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // Profile and username
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Profile
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: colorScheme.onSurface.withOpacity(0.06),
                              shape: BoxShape.circle,
                            ),
                            child: const SizedBox(
                              width: 50,
                              height: 50,
                              child: CircleAvatar(
                                radius: 25,
                                backgroundImage: NetworkImage(
                                  'https://images.pexels.com/photos/1704488/pexels-photo-1704488.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500',
                                ),
                                backgroundColor: Colors.transparent,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          // Username
                          AppText(
                            'John Doe',
                            size: AppTextSize.lg,
                            fontWeight: FontWeight.w600,
                            color: colorScheme.onSurface,
                          ),
                          const SizedBox(height: 2),
                          // Wallet ID
                          AppText(
                            'Wallet ID: 1234567890',
                            size: AppTextSize.xs,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                      SizedBox(height: 30),
                      // Amount input.....
                      Container(
                        padding: const EdgeInsets.all(16),
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: colorScheme.brightness == Brightness.light
                              ? colorScheme.surfaceContainerHighest.withOpacity(
                                  0.3,
                                )
                              : colorScheme.surfaceContainer.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          children: [
                            AppText(
                              'Amount',
                              size: AppTextSize.md,
                              color: colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppText(
                                  'CAP',
                                  size: AppTextSize.xl4,
                                  fontWeight: FontWeight.w300,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                                SizedBox(width: 14),
                                AppText(
                                  _amount,
                                  size: AppTextSize.xl4,
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.primary,
                                ),
                                BlinkingCursor(color: colorScheme.primary),
                              ],
                            ),
                            SizedBox(height: 16),
                            AppText(
                              'Available Balance: 10,000',
                              size: AppTextSize.sm,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Section 2: Keypad, amount chips and button
              Expanded(
                flex: 3,
                child: Container(
                  color: backgroundColor,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Default amount chips with horizontal scroll
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            children: _defaultAmounts.map((amount) {
                              final isSelected = _selectedChip == amount;
                              return Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: FilterChip(
                                  label: AppText(
                                    amount,
                                    size: AppTextSize.base,
                                    fontWeight: FontWeight.w600,
                                    color: isSelected
                                        ? colorScheme.onPrimary
                                        : colorScheme.onSurface,
                                  ),
                                  selected: isSelected,
                                  onSelected: (selected) {
                                    _onChipSelected(amount);
                                  },
                                  backgroundColor: backgroundColor,
                                  selectedColor: colorScheme.primary
                                      .withOpacity(0.5),
                                  side: BorderSide(
                                    color: isSelected
                                        ? colorScheme.primary
                                        : colorScheme.outline.withOpacity(0.1),
                                    width: 1,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  elevation: 0,
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                      // Numeric Keypad
                      NumericKeypad(
                        showPasteKey: true,
                        backgroundColor: backgroundColor,
                        onNumberPressed: _onAmountPressed,
                        onBackspacePressed: _onAmountBackspacePressed,
                        onClearAll: _onClearAll,
                      ),
                      SizedBox(height: 16),
                      // Send button
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                        padding: const EdgeInsets.only(bottom: 16),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width * 0.85,
                          child: ElevatedButton(
                            onPressed: _amount != '0' && _amount.isNotEmpty
                                ? () {
                                    // Handle send action
                                    // You can add navigation or action here
                                  }
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  _amount != '0' && _amount.isNotEmpty
                                  ? colorScheme.primary
                                  : colorScheme.surfaceContainerHighest,
                              foregroundColor:
                                  _amount != '0' && _amount.isNotEmpty
                                  ? colorScheme.onPrimary
                                  : colorScheme.onSurfaceVariant,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(50),
                              ),
                            ),
                            child: const Text(
                              'SEND',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
