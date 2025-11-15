import 'package:flutter/material.dart';
import 'package:wallet/screens/auth/login.dart';
import 'package:wallet/screens/main/main_layout.dart';

class LoaderScreen extends StatefulWidget {
  const LoaderScreen({super.key});

  @override
  State<LoaderScreen> createState() => _LoaderScreenState();
}

class _LoaderScreenState extends State<LoaderScreen> {
  // Use non-const so Hot Reload respects changes without full restart
  static bool _demoIsLoggedIn = true; // flip to false to test Login flow

  LoaderStep _currentStep = LoaderStep.startup;
  double _progress = 0.0; // 0.0 → 1.0 visual progress
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();
    _runStartupFlow();
  }

  Future<void> _runStartupFlow() async {
    setState(() {
      _currentStep = LoaderStep.startup;
      _progress = 0.15;
    });

    // 1) Check if user is logged in (demo)
    final isLoggedIn = await _checkLoggedInDemo();
    if (!mounted) return;
    if (!isLoggedIn) {
      await Future.delayed(const Duration(milliseconds: 400));
      if (!mounted) return;
      _navigateReplace(const LoginScreen());
      return;
    }

    // 2) Check for update (demo 3s)
    setState(() {
      _currentStep = LoaderStep.checkingUpdate;
      _progress = 0.55;
    });
    await _checkForUpdateDemo();
    if (!mounted) return;

    // 3) Fetch user data (demo 5s)
    setState(() {
      _currentStep = LoaderStep.fetchingUserData;
      _progress = 0.85;
    });
    await _fetchUserDataDemo();
    if (!mounted) return;

    setState(() {
      _progress = 1.0;
    });

    // Navigate to Home
    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    _navigateReplace(const MainLayout());
  }

  void _navigateReplace(Widget page) {
    if (_hasNavigated || !mounted) return;
    _hasNavigated = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.of(
        context,
        rootNavigator: true,
      ).pushReplacement(MaterialPageRoute(builder: (_) => page));
    });
  }

  Future<bool> _checkLoggedInDemo() async {
    // Small delay to show the first state
    await Future.delayed(const Duration(milliseconds: 600));
    return _demoIsLoggedIn;
  }

  Future<void> _checkForUpdateDemo() async {
    await Future.delayed(const Duration(milliseconds: 3000));
  }

  Future<void> _fetchUserDataDemo() async {
    await Future.delayed(const Duration(milliseconds: 5000));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [colors.surface, colors.surface, colors.surfaceContainer],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _Header(colors: colors),
                    const SizedBox(height: 24),
                    _StepTimeline(currentStep: _currentStep, colors: colors),
                    const SizedBox(height: 28),
                    _ProgressBar(progress: _progress, colors: colors),
                    const SizedBox(height: 16),
                    _StatusLabel(step: _currentStep, colors: colors),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum LoaderStep { startup, checkingUpdate, fetchingUserData }

class _Header extends StatelessWidget {
  final ColorScheme colors;
  const _Header({required this.colors});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [colors.primary, colors.secondary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: colors.primary.withOpacity(0.25),
                blurRadius: 24,
                spreadRadius: 2,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Icon(
            Icons.account_balance_wallet_rounded,
            color: colors.onPrimary,
            size: 34,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Preparing your wallet',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Text(
          'Sit tight while we get things ready',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _StepTimeline extends StatelessWidget {
  final LoaderStep currentStep;
  final ColorScheme colors;
  const _StepTimeline({required this.currentStep, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _StepChip(
          index: 1,
          label: 'Start-up',
          isActive: currentStep == LoaderStep.startup,
          isDone: currentStep.index > LoaderStep.startup.index,
          colors: colors,
        ),
        Expanded(
          child: _Connector(
            isFilled: currentStep.index >= LoaderStep.checkingUpdate.index,
            colors: colors,
          ),
        ),
        _StepChip(
          index: 2,
          label: 'Checking update',
          isActive: currentStep == LoaderStep.checkingUpdate,
          isDone: currentStep.index > LoaderStep.checkingUpdate.index,
          colors: colors,
        ),
        Expanded(
          child: _Connector(
            isFilled: currentStep.index >= LoaderStep.fetchingUserData.index,
            colors: colors,
          ),
        ),
        _StepChip(
          index: 3,
          label: 'User data',
          isActive: currentStep == LoaderStep.fetchingUserData,
          isDone: false,
          colors: colors,
        ),
      ],
    );
  }
}

class _Connector extends StatelessWidget {
  final bool isFilled;
  final ColorScheme colors;
  const _Connector({required this.isFilled, required this.colors});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      height: 4,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: isFilled ? colors.primary : colors.surfaceContainerHighest,
      ),
    );
  }
}

class _StepChip extends StatelessWidget {
  final int index;
  final String label;
  final bool isActive;
  final bool isDone;
  final ColorScheme colors;

  const _StepChip({
    required this.index,
    required this.label,
    required this.isActive,
    required this.isDone,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isDone
        ? colors.primary
        : isActive
        ? colors.secondary
        : colors.surfaceContainerHighest;
    final fg = isDone || isActive ? colors.onPrimary : colors.onSurfaceVariant;

    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: bg,
            shape: BoxShape.circle,
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: bg.withOpacity(0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              '$index',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: fg,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: isActive || isDone
                ? colors.onSurface
                : colors.onSurfaceVariant,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final double progress;
  final ColorScheme colors;
  const _ProgressBar({required this.progress, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: LinearProgressIndicator(
            minHeight: 10,
            value: progress.clamp(0.0, 1.0),
            backgroundColor: colors.surfaceContainerHighest,
            valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
          ),
        ),
      ],
    );
  }
}

class _StatusLabel extends StatelessWidget {
  final LoaderStep step;
  final ColorScheme colors;
  const _StatusLabel({required this.step, required this.colors});

  String get _label {
    switch (step) {
      case LoaderStep.startup:
        return '1) Start-up: verifying session';
      case LoaderStep.checkingUpdate:
        return '2) Checking update: ensuring latest version';
      case LoaderStep.fetchingUserData:
        return '3) User data: syncing your profile';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 18,
          height: 18,
          child: CircularProgressIndicator(
            strokeWidth: 2.4,
            valueColor: AlwaysStoppedAnimation(colors.primary),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          _label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
