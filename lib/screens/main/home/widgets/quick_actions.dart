import 'package:flutter/material.dart';
import 'package:wallet/widgets/shared/app_text.dart';
import 'package:wallet/screens/main/home/screens/deposit/deposit.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final actions = <_QuickActionItem>[
      _QuickActionItem(
        label: 'Deposit',
        icon: Icons.account_balance_wallet_rounded,
      ),
      _QuickActionItem(label: 'Withdraw', icon: Icons.outbond_rounded),
      _QuickActionItem(
        label: 'Revoke', // short for Cancel Transaction
        icon: Icons.cancel_outlined,
      ),
      _QuickActionItem(label: 'Profits', icon: Icons.trending_up_rounded),
    ];

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: SizedBox(
          height: 115,
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: actions
                  .map((a) => _QuickAction(item: a, colorScheme: colorScheme))
                  .toList(growable: false),
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickActionItem {
  const _QuickActionItem({required this.label, required this.icon});
  final String label;
  final IconData icon;
}

class _QuickAction extends StatelessWidget {
  //
  const _QuickAction({required this.item, required this.colorScheme});

  final _QuickActionItem item;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (item.label == 'Deposit') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DepositScreen(),
                fullscreenDialog: true,
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${item.label} tapped'),
                duration: const Duration(milliseconds: 900),
              ),
            );
          }
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainer.withOpacity(0.9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Icon(
                  item.icon,
                  color: colorScheme.onSurface.withOpacity(0.7),
                  size: 24,
                ),
              ),
            ),
            const SizedBox(height: 10),
            AppText(
              item.label,
              size: AppTextSize.xs,
              textAlign: TextAlign.center,
              color: colorScheme.onSurface.withOpacity(0.7),
            ),
          ],
        ),
      ),
    );
  }
}
