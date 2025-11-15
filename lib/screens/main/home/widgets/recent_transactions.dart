import 'package:flutter/material.dart';
import 'package:wallet/widgets/shared/app_text.dart';

class RecentTransactions extends StatelessWidget {
  const RecentTransactions({super.key});

  static final List<TransactionItem> _demoTransactions = [
    TransactionItem(
      id: 10000025,
      type: 'DEPOSIT_CAP',
      debitAmount: 0.0,
      creditAmount: 1250.50,
      fromCurrency: 'CAP',
      toCurrency: 'CAP',
      status: 'COMPLETED',
      description: 'Received',
      createdAt: '2025-01-15T14:30:22.135008Z',
      currentCreditBalance: 12450.50,
    ),
    TransactionItem(
      id: 10000024,
      type: 'WITHDRAWAL_CAP',
      debitAmount: 850.00,
      creditAmount: 850.00,
      fromCurrency: 'CAP',
      toCurrency: 'CAP',
      status: 'COMPLETED',
      description: 'Send',
      createdAt: '2025-01-15T10:15:18.789012Z',
      currentCreditBalance: 11200.00,
    ),
    TransactionItem(
      id: 10000023,
      type: 'DEPOSIT_CAP',
      debitAmount: 0.0,
      creditAmount: 2000.00,
      fromCurrency: 'CAP',
      toCurrency: 'CAP',
      status: 'COMPLETED',
      description: 'Received',
      createdAt: '2025-01-14T16:45:32.456789Z',
      currentCreditBalance: 12050.00,
    ),
    TransactionItem(
      id: 10000022,
      type: 'WITHDRAWAL_CAP',
      debitAmount: 500.00,
      creditAmount: 500.00,
      fromCurrency: 'CAP',
      toCurrency: 'CAP',
      status: 'PENDING',
      description: 'Send',
      createdAt: '2025-01-14T09:20:15.123456Z',
      currentCreditBalance: 10050.00,
    ),
    TransactionItem(
      id: 10000021,
      type: 'DEPOSIT_CAP',
      debitAmount: 0.0,
      creditAmount: 350.75,
      fromCurrency: 'CAP',
      toCurrency: 'CAP',
      status: 'COMPLETED',
      description: 'Received',
      createdAt: '2025-01-13T18:30:45.789012Z',
      currentCreditBalance: 10550.00,
    ),
    TransactionItem(
      id: 10000020,
      type: 'WITHDRAWAL_CAP',
      debitAmount: 1200.00,
      creditAmount: 1200.00,
      fromCurrency: 'CAP',
      toCurrency: 'CAP',
      status: 'COMPLETED',
      description: 'Send',
      createdAt: '2025-01-13T11:15:30.456789Z',
      currentCreditBalance: 10199.25,
    ),
    TransactionItem(
      id: 10000019,
      type: 'DEPOSIT_CAP',
      debitAmount: 0.0,
      creditAmount: 800.00,
      fromCurrency: 'CAP',
      toCurrency: 'CAP',
      status: 'COMPLETED',
      description: 'Received',
      createdAt: '2025-01-12T15:45:22.135008Z',
      currentCreditBalance: 11399.25,
    ),
    TransactionItem(
      id: 10000018,
      type: 'WITHDRAWAL_CAP',
      debitAmount: 450.50,
      creditAmount: 450.50,
      fromCurrency: 'CAP',
      toCurrency: 'CAP',
      status: 'COMPLETED',
      description: 'Send',
      createdAt: '2025-01-12T08:30:18.789012Z',
      currentCreditBalance: 10599.25,
    ),
    TransactionItem(
      id: 10000017,
      type: 'DEPOSIT_CAP',
      debitAmount: 0.0,
      creditAmount: 1500.00,
      fromCurrency: 'CAP',
      toCurrency: 'CAP',
      status: 'COMPLETED',
      description: 'Received',
      createdAt: '2025-01-11T17:20:32.456789Z',
      currentCreditBalance: 11049.75,
    ),
    TransactionItem(
      id: 10000016,
      type: 'WITHDRAWAL_CAP',
      debitAmount: 750.25,
      creditAmount: 750.25,
      fromCurrency: 'CAP',
      toCurrency: 'CAP',
      status: 'COMPLETED',
      description: 'Send',
      createdAt: '2025-01-11T10:10:15.123456Z',
      currentCreditBalance: 9549.75,
    ),
    TransactionItem(
      id: 10000015,
      type: 'DEPOSIT_CAP',
      debitAmount: 0.0,
      creditAmount: 3000.00,
      fromCurrency: 'CAP',
      toCurrency: 'CAP',
      status: 'COMPLETED',
      description: 'Received',
      createdAt: '2025-01-10T14:45:45.789012Z',
      currentCreditBalance: 10300.00,
    ),
    TransactionItem(
      id: 10000014,
      type: 'WITHDRAWAL_CAP',
      debitAmount: 500.00,
      creditAmount: 500.00,
      fromCurrency: 'CAP',
      toCurrency: 'CAP',
      status: 'COMPLETED',
      description: 'Send',
      createdAt: '2025-01-10T09:30:22.135008Z',
      currentCreditBalance: 7300.00,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AppText(
                  'Recent Transactions',
                  size: AppTextSize.sm,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                TextButton(
                  onPressed: () {
                    // TODO: Navigate to full transactions screen
                  },
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: AppText(
                    'Show more',
                    size: AppTextSize.sm,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final transaction = _demoTransactions[index];
            return _TransactionTile(transaction: transaction);
          }, childCount: _demoTransactions.length),
        ),
      ],
    );
  }
}

class TransactionItem {
  final int id;
  final String type;
  final double debitAmount;
  final double creditAmount;
  final String fromCurrency;
  final String toCurrency;
  final String status;
  final String description;
  final String createdAt;
  final double currentCreditBalance;

  TransactionItem({
    required this.id,
    required this.type,
    required this.debitAmount,
    required this.creditAmount,
    required this.fromCurrency,
    required this.toCurrency,
    required this.status,
    required this.description,
    required this.createdAt,
    required this.currentCreditBalance,
  });
}

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({required this.transaction});

  final TransactionItem transaction;

  bool get isWithdrawal => transaction.type.contains('WITHDRAWAL');
  bool get isDeposit => transaction.type.contains('DEPOSIT');
  bool get isCompleted => transaction.status == 'COMPLETED';

  String get formattedDate {
    try {
      final date = DateTime.parse(transaction.createdAt);
      final months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];
      final month = months[date.month - 1];
      final day = date.day.toString().padLeft(2, '0');
      final year = date.year;
      final hour = date.hour.toString().padLeft(2, '0');
      final minute = date.minute.toString().padLeft(2, '0');
      return '$month $day, $year • $hour:$minute';
    } catch (e) {
      return transaction.createdAt;
    }
  }

  String get displayType {
    if (isWithdrawal) return 'Withdrawal';
    if (isDeposit) return 'Deposit';
    return transaction.type;
  }

  IconData get transactionIcon {
    if (isWithdrawal) return Icons.arrow_upward_rounded;
    if (isDeposit) return Icons.arrow_downward_rounded;
    return Icons.swap_horiz_rounded;
  }

  Color get statusColor {
    if (isCompleted) return Colors.green;
    if (transaction.status == 'PENDING') return Colors.orange;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isWithdrawalTransaction = isWithdrawal;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colorScheme.surfaceContainer.withOpacity(
                colorScheme.brightness == Brightness.light ? 0.8 : 0.4,
              ),
              colorScheme.surfaceContainer.withOpacity(
                colorScheme.brightness == Brightness.light ? 0.4 : 0.3,
              ),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Leading icon with status dot
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color:
                          (isWithdrawalTransaction ? Colors.red : Colors.green)
                              .withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      transactionIcon,
                      color: isWithdrawalTransaction
                          ? Colors.red
                          : Colors.green,
                      size: 22,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              // Content
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            displayType,
                            size: AppTextSize.sm,
                            fontWeight: FontWeight.w500,
                            color: colorScheme.onSurface,
                          ),
                          const SizedBox(height: 6),
                          AppText(
                            formattedDate,
                            size: AppTextSize.sm,
                            color: colorScheme.onSurface.withOpacity(0.6),
                            fontWeight: FontWeight.w300,
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        AppText(
                          '${isWithdrawalTransaction ? '-' : '+'} ${transaction.creditAmount.toStringAsFixed(4)} ${transaction.toCurrency}',
                          size: AppTextSize.sm,
                          fontWeight: FontWeight.w500,
                          color: colorScheme.onSurface,
                        ),
                        const SizedBox(height: 6),
                        AppText(
                          'Balance ${transaction.currentCreditBalance.toStringAsFixed(2)} ${transaction.toCurrency}',
                          size: AppTextSize.sm,
                          color: colorScheme.onSurface.withOpacity(0.6),
                          textAlign: TextAlign.right,
                          fontWeight: FontWeight.w300,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
