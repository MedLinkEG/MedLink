import 'package:flutter/material.dart';
import 'package:medlink/core/constants/app_assets.dart';
import 'package:medlink/core/theme/app_colors.dart';

const double _barHeight = 64;
const double _sellSize = 56;
const double _notchGap = 12;
const double _sellOverhang = _sellSize / 2 + 2;
const double _iconSize = 36;

const _sellBeforeTab = 2;
const _tabs = [
  _Tab(label: 'Home', icon: Icons.home_outlined, asset: AppAssets.navHome),
  _Tab(
    label: 'Chats',
    icon: Icons.chat_bubble_outline,
    asset: AppAssets.navChats,
  ),
  _Tab(label: 'AI', icon: Icons.smart_toy_outlined, asset: AppAssets.navAi),
  _Tab(
    label: 'Account',
    icon: Icons.person_outline,
    asset: AppAssets.navAccount,
  ),
];

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    required this.currentIndex,
    required this.onTabTap,
    required this.onSellTap,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int> onTabTap;
  final VoidCallback onSellTap;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return SizedBox(
      height: _barHeight + _sellOverhang + bottomInset,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: _barHeight + bottomInset,
            child: const CustomPaint(painter: _NotchedBarPainter()),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: bottomInset,
            height: _barHeight,
            child: Material(
              type: MaterialType.transparency,
              child: Row(
                children: [
                  for (final (index, tab) in _tabs.indexed) ...[
                    if (index == _sellBeforeTab)
                      Expanded(child: _SellLabel(onTap: onSellTap)),
                    Expanded(
                      child: _TabButton(
                        tab: tab,
                        selected: index == currentIndex,
                        onTap: () => onTabTap(index),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          Positioned(
            top: _sellOverhang - _sellSize / 2,
            left: 0,
            right: 0,
            child: Center(child: _SellButton(onTap: onSellTap)),
          ),
        ],
      ),
    );
  }
}

Path _notchedBarPath(Size size) {
  final guest = Rect.fromCircle(
    center: Offset(size.width / 2, 0),
    radius: _sellSize / 2 + _notchGap,
  );
  return const CircularNotchedRectangle().getOuterPath(
    Offset.zero & size,
    guest,
  );
}

class _NotchedBarPainter extends CustomPainter {
  const _NotchedBarPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final path = _notchedBarPath(size);
    canvas
      ..drawPath(
        path.shift(const Offset(0, -2)),
        Paint()
          ..color = AppColors.cardShadow
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      )
      ..drawPath(path, Paint()..color = AppColors.surface);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Tab {
  const _Tab({required this.label, required this.icon, this.asset});

  final String label;
  final IconData icon;
  final String? asset;
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.tab,
    required this.selected,
    required this.onTap,
  });

  final _Tab tab;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: selected ? 28 : 0,
                height: 3,
                decoration: const BoxDecoration(
                  color: AppColors.navy,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(3),
                  ),
                ),
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _TabIcon(tab: tab),
                const SizedBox(height: 3),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    tab.label,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                      color: selected
                          ? AppColors.navy
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TabIcon extends StatelessWidget {
  const _TabIcon({required this.tab});

  final _Tab tab;

  @override
  Widget build(BuildContext context) {
    final fallback = DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(10),
      ),
      child: SizedBox.square(
        dimension: _iconSize,
        child: Icon(tab.icon, color: Colors.white, size: 20),
      ),
    );
    final asset = tab.asset;
    if (asset == null) return fallback;

    return Image.asset(
      asset,
      height: _iconSize,
      excludeFromSemantics: true,
      errorBuilder: (_, _, _) => fallback,
    );
  }
}

class _SellLabel extends StatelessWidget {
  const _SellLabel({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: const Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text(
            'Sell',
            style: TextStyle(
              color: AppColors.navy,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}

class _SellButton extends StatelessWidget {
  const _SellButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Sell',
      child: DecoratedBox(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.searchShadow,
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: Ink(
            width: _sellSize,
            height: _sellSize,
            decoration: const BoxDecoration(
              gradient: AppColors.brandGradient,
              shape: BoxShape.circle,
            ),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onTap,
              child: const Center(
                child: Icon(Icons.add, color: Colors.white, size: 30),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
