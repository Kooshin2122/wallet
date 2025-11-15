import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wallet/widgets/shared/app_text.dart';

class HomeSliverAppBar extends StatelessWidget {
  //
  const HomeSliverAppBar({
    super.key,
    required this.isCollapsed,
    required this.expandedHeight,
  });

  final bool isCollapsed;
  final double expandedHeight;

  @override
  Widget build(BuildContext context) {
    //
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    //
    return SliverAppBar(
      expandedHeight: expandedHeight,
      elevation: isCollapsed ? 1 : 0,
      pinned: true,
      stretch: true,
      toolbarHeight: 80,
      backgroundColor: colorScheme.surface,
      leadingWidth: 56,
      titleSpacing: 0,
      centerTitle: true,
      title: _AnimatedTitle(isCollapsed: isCollapsed),
      leading: const Padding(
        padding: EdgeInsets.only(left: 16),
        child: _CircularAvatarButton(),
      ),
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 16),
          child: _CircularIconButton(),
        ),
      ],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(isCollapsed ? 0 : 10),
          bottomRight: Radius.circular(isCollapsed ? 0 : 10),
        ),
      ),

      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(4),
        child: Container(
          width: 40,
          height: 5,
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: colorScheme.onSurface.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      flexibleSpace: const _FlexibleBackground(),
    );
  }
}

class _AnimatedTitle extends StatelessWidget {
  //
  const _AnimatedTitle({required this.isCollapsed});

  final bool isCollapsed;

  @override
  Widget build(BuildContext context) {
    //
    final colorScheme = Theme.of(context).colorScheme;
    //
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, animation) {
        final offset = Tween<Offset>(
          begin: const Offset(0.0, 0.25),
          end: Offset.zero,
        ).animate(animation);
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: offset, child: child),
        );
      },
      child: isCollapsed
          ? AppText(
              'CAP 1,840.00',
              key: const ValueKey('title-balance'),
              size: AppTextSize.lg,
              fontWeight: FontWeight.w500,
              color: colorScheme.onSurface,
            )
          : AppText(
              'Maan Exchnage',
              key: const ValueKey('title-maan-exchange'),
              size: AppTextSize.lg,
              fontWeight: FontWeight.w300,
              color: colorScheme.onSurface,
            ),
    );
  }
}

class _FlexibleBackground extends StatelessWidget {
  //
  const _FlexibleBackground();
  //
  @override
  Widget build(BuildContext context) {
    //
    final colorScheme = Theme.of(context).colorScheme;
    //
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(color: colorScheme.surface),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomLeft,
              colors: [
                colorScheme.surfaceContainer,
                colorScheme.surfaceContainer.withOpacity(
                  colorScheme.brightness == Brightness.light ? 0.4 : 0.2,
                ),
                // Colors.transparent,
              ],
            ),
          ),
        ),
        const FlexibleSpaceBar(
          collapseMode: CollapseMode.parallax,
          titlePadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          background: _WalletHeader(),
        ),
      ],
    );
  }
}

class _WalletHeader extends StatelessWidget {
  //
  const _WalletHeader();
  //
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Column(
              children: [
                AppText(
                  'Balance',
                  size: AppTextSize.base,
                  fontWeight: FontWeight.w200,
                  color: colorScheme.onSurface.withOpacity(0.5),
                ),
                AppText(
                  '40,400.00',
                  size: AppTextSize.xl4,
                  fontWeight: FontWeight.w500,
                  color: colorScheme.onSurface,
                ),
                AppText(
                  'CAB COIN',
                  size: AppTextSize.base,
                  fontWeight: FontWeight.w200,
                  color: colorScheme.onSurface.withOpacity(0.5),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const _CopyWalletIdButton(id: '81000004'),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

class _CopyWalletIdButton extends StatelessWidget {
  //
  const _CopyWalletIdButton({required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    //
    final colorScheme = Theme.of(context).colorScheme;
    //
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 0, 0, 0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(8),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            colorScheme.surfaceContainer,
            colorScheme.surfaceContainer.withOpacity(
              colorScheme.brightness == Brightness.light ? 0.8 : 0.2,
            ),
            // Colors.transparent,
          ],
        ),
      ),
      child: Column(
        children: [
          Row(
            // mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  AppText(
                    'Wallet ID',
                    size: AppTextSize.base,
                    fontWeight: FontWeight.w200,
                    color: colorScheme.onSurface.withOpacity(0.5),
                  ),
                  const SizedBox(width: 4),
                  AppText(
                    id,
                    size: AppTextSize.base,
                    fontWeight: FontWeight.w400,
                    color: colorScheme.onSurface,
                  ),
                ],
              ),
              IconButton(
                padding: EdgeInsets.zero,
                tooltip: 'Copy wallet ID',
                icon: Icon(Icons.copy, size: 18, color: colorScheme.onSurface),
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: id));
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Wallet ID copied')),
                    );
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CircularIconButton extends StatelessWidget {
  const _CircularIconButton();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 40,
      height: 40,
      child: Material(
        color: colorScheme.onSurface.withOpacity(0.06),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () {},
          child: Center(
            child: Icon(
              Icons.notifications_active_outlined,
              color: colorScheme.onSurface,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}

class _CircularAvatarButton extends StatelessWidget {
  const _CircularAvatarButton();

  static const String _url =
      'https://images.pexels.com/photos/1704488/pexels-photo-1704488.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500';

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: colorScheme.onSurface.withOpacity(0.06),
          shape: BoxShape.circle,
        ),
        child: const SizedBox(
          width: 40,
          height: 40,
          child: CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(_url),
            backgroundColor: Colors.transparent,
          ),
        ),
      ),
    );
  }
}
