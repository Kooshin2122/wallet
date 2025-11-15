import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NumericKeypad extends StatelessWidget {
  final Function(String) onNumberPressed;
  final VoidCallback? onBackspacePressed;
  final VoidCallback? onClearAll;
  final Color? backgroundColor;
  final bool? showPasteKey;

  const NumericKeypad({
    super.key,
    required this.onNumberPressed,
    this.onBackspacePressed,
    this.onClearAll,
    this.backgroundColor,
    this.showPasteKey = false,
  });

  @override
  Widget build(BuildContext context) {
    //
    final colorScheme = Theme.of(context).colorScheme;
    final screenWidth = MediaQuery.of(context).size.width;
    //
    return Container(
      color: backgroundColor ?? colorScheme.surfaceContainer,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 3x3 grid for numbers 1-9
          Row(
            children: [
              _buildKey(
                context,
                '1',
                screenWidth / 3,
                backgroundColor ?? colorScheme.surface,
              ),
              _buildKey(
                context,
                '2',
                screenWidth / 3,
                backgroundColor ?? colorScheme.surface,
              ),
              _buildKey(
                context,
                '3',
                screenWidth / 3,
                backgroundColor ?? colorScheme.surface,
              ),
            ],
          ),
          Row(
            children: [
              _buildKey(
                context,
                '4',
                screenWidth / 3,
                backgroundColor ?? colorScheme.surface,
              ),
              _buildKey(
                context,
                '5',
                screenWidth / 3,
                backgroundColor ?? colorScheme.surface,
              ),
              _buildKey(
                context,
                '6',
                screenWidth / 3,
                backgroundColor ?? colorScheme.surface,
              ),
            ],
          ),
          Row(
            children: [
              _buildKey(
                context,
                '7',
                screenWidth / 3,
                backgroundColor ?? colorScheme.surface,
              ),
              _buildKey(
                context,
                '8',
                screenWidth / 3,
                backgroundColor ?? colorScheme.surface,
              ),
              _buildKey(
                context,
                '9',
                screenWidth / 3,
                backgroundColor ?? colorScheme.surface,
              ),
            ],
          ),
          // Bottom row: 0 centered, backspace on right
          Row(
            children: [
              showPasteKey!
                  ? _buildPasteKey(
                      context,
                      screenWidth / 3,
                      backgroundColor ?? colorScheme.surface,
                    )
                  : _buildKey(
                      context,
                      '.',
                      screenWidth / 3,
                      backgroundColor ?? colorScheme.surface,
                    ),

              _buildKey(
                context,
                '0',
                screenWidth / 3,
                backgroundColor ?? colorScheme.surface,
              ),
              _buildBackspaceKey(
                context,
                screenWidth / 3,
                backgroundColor ?? colorScheme.surface,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildKey(
    BuildContext context,
    String number,
    double width,
    Color backgroundColor,
  ) {
    //
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () => onNumberPressed(number),
      child: Container(
        width: width,
        height: width / 2, // Maintain aspect ratio similar to the image
        decoration: BoxDecoration(color: backgroundColor),
        child: Center(
          child: Text(
            number,
            style: TextStyle(
              color: colorScheme.onSurface,
              fontSize: 24,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackspaceKey(
    BuildContext context,
    double width,
    Color backgroundColor,
  ) {
    //
    final colorScheme = Theme.of(context).colorScheme;
    //
    return GestureDetector(
      onTap: onBackspacePressed,
      onLongPress: onClearAll,
      child: Container(
        width: width,
        height: width / 2,
        decoration: BoxDecoration(color: backgroundColor),
        child: Center(
          child: Icon(Icons.backspace, color: colorScheme.onSurface, size: 28),
        ),
      ),
    );
  }

  Widget _buildPasteKey(
    BuildContext context,
    double width,
    Color backgroundColor,
  ) {
    //
    final colorScheme = Theme.of(context).colorScheme;
    //
    return GestureDetector(
      onTap: () async {
        // Handle paste functionality
        final clipboardData = await Clipboard.getData('text/plain');
        if (clipboardData?.text != null && clipboardData!.text!.isNotEmpty) {
          onNumberPressed(clipboardData.text!);
        }
      },
      child: Container(
        width: width,
        height: width / 2,
        decoration: BoxDecoration(color: backgroundColor),
        child: Center(
          child: Icon(
            Icons.copy_outlined,
            color: colorScheme.onSurface,
            size: 25,
          ),
        ),
      ),
    );
  }
}
