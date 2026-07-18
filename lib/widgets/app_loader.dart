import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class AppLoader extends StatefulWidget {
  final double size;
  final Color color;
  final Duration duration;

  const AppLoader({
    super.key,
    this.size = 120,
    this.color = AppColors.whiteColor,
    this.duration = const Duration(milliseconds: 1400),
  });

  @override
  State<AppLoader> createState() => _AppLoaderState();
}

class _AppLoaderState extends State<AppLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.rotate(
          angle: _controller.value * 2 * math.pi,
          child: child,
        );
      },
      child: CustomPaint(
        size: Size(widget.size, widget.size),
        painter: _CometRingPainter(color: widget.color),
      ),
    );
  }
}

class _CometRingPainter extends CustomPainter {
  final Color color;

  _CometRingPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width; // path coordinates below are pre-normalized to `s`
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);

    final path = _buildLogoPath(s);

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(path, paint);
    canvas.restore();
  }

  /// Path traced directly from the reference logo (outer silhouette +
  /// comet tail + the channel connecting to the hole), normalized so the
  /// shape's outer diameter equals `s`. All coordinates below are of the
  /// form `<value> * s`.
  Path _buildLogoPath(double s) {
    final path = Path();
    path.moveTo(-0.09112 * s, -0.49507 * s);
    path.cubicTo(
      -0.10756 * s,
      -0.49155 * s,
      -0.14553 * s,
      -0.48489 * s,
      -0.17802 * s,
      -0.47158 * s,
    );
    path.cubicTo(
      -0.21051 * s,
      -0.45827 * s,
      -0.26022 * s,
      -0.43127 * s,
      -0.28605 * s,
      -0.41522 * s,
    );
    path.cubicTo(
      -0.31188 * s,
      -0.39917 * s,
      -0.32323 * s,
      -0.38234 * s,
      -0.33302 * s,
      -0.37529 * s,
    );
    path.cubicTo(
      -0.34281 * s,
      -0.36825 * s,
      -0.34320 * s,
      -0.37412 * s,
      -0.34476 * s,
      -0.37295 * s,
    );
    path.cubicTo(
      -0.34633 * s,
      -0.37177 * s,
      -0.33028 * s,
      -0.38351 * s,
      -0.34241 * s,
      -0.36825 * s,
    );
    path.cubicTo(
      -0.35455 * s,
      -0.35298 * s,
      -0.39839 * s,
      -0.30758 * s,
      -0.41757 * s,
      -0.28135 * s,
    );
    path.cubicTo(
      -0.43675 * s,
      -0.25513 * s,
      -0.44497 * s,
      -0.24065 * s,
      -0.45749 * s,
      -0.21090 * s,
    );
    path.cubicTo(
      -0.47002 * s,
      -0.18115 * s,
      -0.48528 * s,
      -0.13418 * s,
      -0.49272 * s,
      -0.10287 * s,
    );
    path.cubicTo(
      -0.50016 * s,
      -0.07155 * s,
      -0.50172 * s,
      -0.05472 * s,
      -0.50211 * s,
      -0.02302 * s,
    );
    path.cubicTo(
      -0.50251 * s,
      0.00869 * s,
      -0.49977 * s,
      0.05566 * s,
      -0.49507 * s,
      0.08736 * s,
    );
    path.cubicTo(
      -0.49037 * s,
      0.11907 * s,
      -0.48372 * s,
      0.14021 * s,
      -0.47393 * s,
      0.16721 * s,
    );
    path.cubicTo(
      -0.46415 * s,
      0.19422 * s,
      -0.44888 * s,
      0.22632 * s,
      -0.43636 * s,
      0.24941 * s,
    );
    path.cubicTo(
      -0.42383 * s,
      0.27251 * s,
      -0.42070 * s,
      0.28073 * s,
      -0.39878 * s,
      0.30578 * s,
    );
    path.cubicTo(
      -0.37686 * s,
      0.33083 * s,
      -0.32989 * s,
      0.37780 * s,
      -0.30484 * s,
      0.39972 * s,
    );
    path.cubicTo(
      -0.27979 * s,
      0.42164 * s,
      -0.27470 * s,
      0.42399 * s,
      -0.24847 * s,
      0.43729 * s,
    );
    path.cubicTo(
      -0.22225 * s,
      0.45060 * s,
      -0.17215 * s,
      0.47096 * s,
      -0.14749 * s,
      0.47957 * s,
    );
    path.cubicTo(
      -0.12283 * s,
      0.48818 * s,
      -0.10874 * s,
      0.48661 * s,
      -0.10052 * s,
      0.48896 * s,
    );
    path.cubicTo(
      -0.09230 * s,
      0.49131 * s,
      -0.10991 * s,
      0.49170 * s,
      -0.09817 * s,
      0.49366 * s,
    );
    path.cubicTo(
      -0.08643 * s,
      0.49562 * s,
      -0.06098 * s,
      0.50070 * s,
      -0.03006 * s,
      0.50070 * s,
    );
    path.cubicTo(
      0.00086 * s,
      0.50070 * s,
      0.05018 * s,
      0.49992 * s,
      0.08736 * s,
      0.49366 * s,
    );
    path.cubicTo(
      0.12455 * s,
      0.48740 * s,
      0.16017 * s,
      0.47644 * s,
      0.19305 * s,
      0.46313 * s,
    );
    path.cubicTo(
      0.22593 * s,
      0.44982 * s,
      0.25842 * s,
      0.43142 * s,
      0.28464 * s,
      0.41381 * s,
    );
    path.cubicTo(
      0.31087 * s,
      0.39620 * s,
      0.33866 * s,
      0.36645 * s,
      0.35040 * s,
      0.35744 * s,
    );
    path.cubicTo(
      0.36214 * s,
      0.34844 * s,
      0.35431 * s,
      0.36058 * s,
      0.35510 * s,
      0.35979 * s,
    );
    path.cubicTo(
      0.35588 * s,
      0.35901 * s,
      0.35001 * s,
      0.35901 * s,
      0.35510 * s,
      0.35275 * s,
    );
    path.cubicTo(
      0.36018 * s,
      0.34649 * s,
      0.37428 * s,
      0.33670 * s,
      0.38563 * s,
      0.32222 * s,
    );
    path.cubicTo(
      0.39698 * s,
      0.30773 * s,
      0.41577 * s,
      0.27525 * s,
      0.42320 * s,
      0.26585 * s,
    );
    path.cubicTo(
      0.43064 * s,
      0.25646 * s,
      0.42947 * s,
      0.26664 * s,
      0.43025 * s,
      0.26585 * s,
    );
    path.cubicTo(
      0.43103 * s,
      0.26507 * s,
      0.42085 * s,
      0.27681 * s,
      0.42790 * s,
      0.26116 * s,
    );
    path.cubicTo(
      0.43495 * s,
      0.24550 * s,
      0.46078 * s,
      0.20401 * s,
      0.47252 * s,
      0.17191 * s,
    );
    path.cubicTo(
      0.48426 * s,
      0.13982 * s,
      0.49327 * s,
      0.10380 * s,
      0.49836 * s,
      0.06858 * s,
    );
    path.cubicTo(
      0.50344 * s,
      0.03335 * s,
      0.50697 * s,
      -0.00227 * s,
      0.50305 * s,
      -0.03946 * s,
    );
    path.cubicTo(
      0.49914 * s,
      -0.07664 * s,
      0.48309 * s,
      -0.12792 * s,
      0.47487 * s,
      -0.15453 * s,
    );
    path.cubicTo(
      0.46665 * s,
      -0.18115 * s,
      0.46195 * s,
      -0.18506 * s,
      0.45373 * s,
      -0.19915 * s,
    );
    path.cubicTo(
      0.44551 * s,
      -0.21325 * s,
      0.42986 * s,
      -0.23164 * s,
      0.42555 * s,
      -0.23908 * s,
    );
    path.cubicTo(
      0.42125 * s,
      -0.24652 * s,
      0.43729 * s,
      -0.23321 * s,
      0.42790 * s,
      -0.24378 * s,
    );
    path.cubicTo(
      0.41851 * s,
      -0.25434 * s,
      0.38837 * s,
      -0.28566 * s,
      0.36919 * s,
      -0.30249 * s,
    );
    path.cubicTo(
      0.35001 * s,
      -0.31932 * s,
      0.33631 * s,
      -0.33106 * s,
      0.31282 * s,
      -0.34476 * s,
    );
    path.cubicTo(
      0.28934 * s,
      -0.35846 * s,
      0.25607 * s,
      -0.37490 * s,
      0.22828 * s,
      -0.38469 * s,
    );
    path.cubicTo(
      0.20049 * s,
      -0.39447 * s,
      0.16839 * s,
      -0.39995 * s,
      0.14608 * s,
      -0.40348 * s,
    );
    path.cubicTo(
      0.12377 * s,
      -0.40700 * s,
      0.11124 * s,
      -0.40622 * s,
      0.09441 * s,
      -0.40582 * s,
    );
    path.cubicTo(
      0.07758 * s,
      -0.40543 * s,
      0.06819 * s,
      -0.40622 * s,
      0.04509 * s,
      -0.40113 * s,
    );
    path.cubicTo(
      0.02200 * s,
      -0.39604 * s,
      -0.01597 * s,
      -0.38782 * s,
      -0.04415 * s,
      -0.37529 * s,
    );
    path.cubicTo(
      -0.07233 * s,
      -0.36277 * s,
      -0.10247 * s,
      -0.34202 * s,
      -0.12400 * s,
      -0.32597 * s,
    );
    path.cubicTo(
      -0.14553 * s,
      -0.30993 * s,
      -0.16080 * s,
      -0.29231 * s,
      -0.17332 * s,
      -0.27900 * s,
    );
    path.cubicTo(
      -0.18585 * s,
      -0.26570 * s,
      -0.19407 * s,
      -0.25121 * s,
      -0.19915 * s,
      -0.24612 * s,
    );
    path.cubicTo(
      -0.20424 * s,
      -0.24104 * s,
      -0.20268 * s,
      -0.24886 * s,
      -0.20385 * s,
      -0.24847 * s,
    );
    path.cubicTo(
      -0.20503 * s,
      -0.24808 * s,
      -0.20698 * s,
      -0.24456 * s,
      -0.20620 * s,
      -0.24378 * s,
    );
    path.cubicTo(
      -0.20542 * s,
      -0.24299 * s,
      -0.19524 * s,
      -0.25121 * s,
      -0.19915 * s,
      -0.24378 * s,
    );
    path.cubicTo(
      -0.20307 * s,
      -0.23634 * s,
      -0.21951 * s,
      -0.21755 * s,
      -0.22969 * s,
      -0.19915 * s,
    );
    path.cubicTo(
      -0.23986 * s,
      -0.18076 * s,
      -0.25591 * s,
      -0.14475 * s,
      -0.26022 * s,
      -0.13340 * s,
    );
    path.cubicTo(
      -0.26452 * s,
      -0.12204 * s,
      -0.25982 * s,
      -0.12557 * s,
      -0.25552 * s,
      -0.13105 * s,
    );
    path.cubicTo(
      -0.25121 * s,
      -0.13653 * s,
      -0.24417 * s,
      -0.15297 * s,
      -0.23438 * s,
      -0.16628 * s,
    );
    path.cubicTo(
      -0.22460 * s,
      -0.17958 * s,
      -0.21011 * s,
      -0.19720 * s,
      -0.19681 * s,
      -0.21090 * s,
    );
    path.cubicTo(
      -0.18350 * s,
      -0.22460 * s,
      -0.16236 * s,
      -0.24260 * s,
      -0.15453 * s,
      -0.24847 * s,
    );
    path.cubicTo(
      -0.14670 * s,
      -0.25434 * s,
      -0.15062 * s,
      -0.24534 * s,
      -0.14984 * s,
      -0.24612 * s,
    );
    path.cubicTo(
      -0.14905 * s,
      -0.24691 * s,
      -0.15062 * s,
      -0.25239 * s,
      -0.14984 * s,
      -0.25317 * s,
    );
    path.cubicTo(
      -0.14905 * s,
      -0.25395 * s,
      -0.14631 * s,
      -0.25004 * s,
      -0.14514 * s,
      -0.25082 * s,
    );
    path.cubicTo(
      -0.14396 * s,
      -0.25160 * s,
      -0.14670 * s,
      -0.25434 * s,
      -0.14279 * s,
      -0.25787 * s,
    );
    path.cubicTo(
      -0.13888 * s,
      -0.26139 * s,
      -0.12674 * s,
      -0.26961 * s,
      -0.12165 * s,
      -0.27196 * s,
    );
    path.cubicTo(
      -0.11656 * s,
      -0.27431 * s,
      -0.11500 * s,
      -0.27039 * s,
      -0.11226 * s,
      -0.27196 * s,
    );
    path.cubicTo(
      -0.10952 * s,
      -0.27352 * s,
      -0.11304 * s,
      -0.27666 * s,
      -0.10521 * s,
      -0.28135 * s,
    );
    path.cubicTo(
      -0.09739 * s,
      -0.28605 * s,
      -0.07977 * s,
      -0.29466 * s,
      -0.06529 * s,
      -0.30014 * s,
    );
    path.cubicTo(
      -0.05081 * s,
      -0.30562 * s,
      -0.03437 * s,
      -0.31071 * s,
      -0.01832 * s,
      -0.31423 * s,
    );
    path.cubicTo(
      -0.00227 * s,
      -0.31775 * s,
      0.00947 * s,
      -0.32089 * s,
      0.03100 * s,
      -0.32128 * s,
    );
    path.cubicTo(
      0.05253 * s,
      -0.32167 * s,
      0.08815 * s,
      -0.32010 * s,
      0.11085 * s,
      -0.31658 * s,
    );
    path.cubicTo(
      0.13355 * s,
      -0.31306 * s,
      0.14647 * s,
      -0.30914 * s,
      0.16721 * s,
      -0.30014 * s,
    );
    path.cubicTo(
      0.18796 * s,
      -0.29114 * s,
      0.21927 * s,
      -0.27274 * s,
      0.23532 * s,
      -0.26256 * s,
    );
    path.cubicTo(
      0.25137 * s,
      -0.25239 * s,
      0.25254 * s,
      -0.24965 * s,
      0.26350 * s,
      -0.23908 * s,
    );
    path.cubicTo(
      0.27446 * s,
      -0.22851 * s,
      0.28855 * s,
      -0.21599 * s,
      0.30108 * s,
      -0.19915 * s,
    );
    path.cubicTo(
      0.31361 * s,
      -0.18232 * s,
      0.32887 * s,
      -0.15845 * s,
      0.33866 * s,
      -0.13809 * s,
    );
    path.cubicTo(
      0.34844 * s,
      -0.11774 * s,
      0.35470 * s,
      -0.09739 * s,
      0.35979 * s,
      -0.07703 * s,
    );
    path.cubicTo(
      0.36488 * s,
      -0.05668 * s,
      0.36762 * s,
      -0.03202 * s,
      0.36919 * s,
      -0.01597 * s,
    );
    path.cubicTo(
      0.37075 * s,
      0.00008 * s,
      0.37154 * s,
      0.00008 * s,
      0.36919 * s,
      0.01926 * s,
    );
    path.cubicTo(
      0.36684 * s,
      0.03844 * s,
      0.35979 * s,
      0.07915 * s,
      0.35510 * s,
      0.09911 * s,
    );
    path.cubicTo(
      0.35040 * s,
      0.11907 * s,
      0.34414 * s,
      0.13238 * s,
      0.34101 * s,
      0.13903 * s,
    );
    path.cubicTo(
      0.33787 * s,
      0.14569 * s,
      0.33670 * s,
      0.13786 * s,
      0.33631 * s,
      0.13903 * s,
    );
    path.cubicTo(
      0.33592 * s,
      0.14021 * s,
      0.34296 * s,
      0.13629 * s,
      0.33866 * s,
      0.14608 * s,
    );
    path.cubicTo(
      0.33435 * s,
      0.15586 * s,
      0.32300 * s,
      0.17935 * s,
      0.31047 * s,
      0.19775 * s,
    );
    path.cubicTo(
      0.29795 * s,
      0.21614 * s,
      0.28112 * s,
      0.23845 * s,
      0.26350 * s,
      0.25646 * s,
    );
    path.cubicTo(
      0.24589 * s,
      0.27446 * s,
      0.22984 * s,
      0.29012 * s,
      0.20479 * s,
      0.30578 * s,
    );
    path.cubicTo(
      0.17974 * s,
      0.32143 * s,
      0.14138 * s,
      0.34022 * s,
      0.11320 * s,
      0.35040 * s,
    );
    path.cubicTo(
      0.08502 * s,
      0.36058 * s,
      0.06349 * s,
      0.36449 * s,
      0.03570 * s,
      0.36684 * s,
    );
    path.cubicTo(
      0.00791 * s,
      0.36919 * s,
      -0.02262 * s,
      0.36958 * s,
      -0.05355 * s,
      0.36449 * s,
    );
    path.cubicTo(
      -0.08447 * s,
      0.35940 * s,
      -0.12752 * s,
      0.34414 * s,
      -0.14984 * s,
      0.33631 * s,
    );
    path.cubicTo(
      -0.17215 * s,
      0.32848 * s,
      -0.17332 * s,
      0.32613 * s,
      -0.18741 * s,
      0.31752 * s,
    );
    path.cubicTo(
      -0.20150 * s,
      0.30891 * s,
      -0.21990 * s,
      0.29638 * s,
      -0.23438 * s,
      0.28464 * s,
    );
    path.cubicTo(
      -0.24886 * s,
      0.27290 * s,
      -0.25982 * s,
      0.26390 * s,
      -0.27431 * s,
      0.24706 * s,
    );
    path.cubicTo(
      -0.28879 * s,
      0.23023 * s,
      -0.30719 * s,
      0.20871 * s,
      -0.32128 * s,
      0.18365 * s,
    );
    path.cubicTo(
      -0.33537 * s,
      0.15860 * s,
      -0.34946 * s,
      0.12729 * s,
      -0.35885 * s,
      0.09676 * s,
    );
    path.cubicTo(
      -0.36825 * s,
      0.06623 * s,
      -0.37451 * s,
      0.02983 * s,
      -0.37764 * s,
      0.00047 * s,
    );
    path.cubicTo(
      -0.38077 * s,
      -0.02889 * s,
      -0.37882 * s,
      -0.05668 * s,
      -0.37764 * s,
      -0.07938 * s,
    );
    path.cubicTo(
      -0.37647 * s,
      -0.10208 * s,
      -0.37686 * s,
      -0.10874 * s,
      -0.37060 * s,
      -0.13574 * s,
    );
    path.cubicTo(
      -0.36433 * s,
      -0.16275 * s,
      -0.35024 * s,
      -0.21403 * s,
      -0.34007 * s,
      -0.24143 * s,
    );
    path.cubicTo(
      -0.32989 * s,
      -0.26883 * s,
      -0.31971 * s,
      -0.28292 * s,
      -0.30953 * s,
      -0.30014 * s,
    );
    path.cubicTo(
      -0.29936 * s,
      -0.31736 * s,
      -0.29310 * s,
      -0.32754 * s,
      -0.27900 * s,
      -0.34476 * s,
    );
    path.cubicTo(
      -0.26491 * s,
      -0.36199 * s,
      -0.23712 * s,
      -0.39212 * s,
      -0.22499 * s,
      -0.40348 * s,
    );
    path.cubicTo(
      -0.21285 * s,
      -0.41483 * s,
      -0.20933 * s,
      -0.41013 * s,
      -0.20620 * s,
      -0.41287 * s,
    );
    path.cubicTo(
      -0.20307 * s,
      -0.41561 * s,
      -0.21716 * s,
      -0.41130 * s,
      -0.20620 * s,
      -0.41992 * s,
    );
    path.cubicTo(
      -0.19524 * s,
      -0.42853 * s,
      -0.16158 * s,
      -0.45240 * s,
      -0.14044 * s,
      -0.46454 * s,
    );
    path.cubicTo(
      -0.11930 * s,
      -0.47667 * s,
      -0.08760 * s,
      -0.48763 * s,
      -0.07938 * s,
      -0.49272 * s,
    );
    path.cubicTo(
      -0.07116 * s,
      -0.49781 * s,
      -0.07468 * s,
      -0.49859 * s,
      -0.09112 * s,
      -0.49507 * s,
    );
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant _CometRingPainter oldDelegate) =>
      oldDelegate.color != color;
}
