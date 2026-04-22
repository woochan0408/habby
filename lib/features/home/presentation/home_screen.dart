import 'package:flutter/material.dart';

import '../../../shared/theme/habby_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const _HabbyNavigation(),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _TopBar(),
                    SizedBox(height: 22),
                    _BigThreePanel(),
                    SizedBox(height: 28),
                    _HabbyStage(),
                    SizedBox(height: 28),
                    _HabitPanel(),
                    SizedBox(height: 16),
                    _TrashButton(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _todayLabel(DateTime.now()),
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              '오늘도 작게 시작해요',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: HabbyTheme.ink.withValues(alpha: 0.62),
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: HabbyTheme.butter.withValues(alpha: 0.28),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: HabbyTheme.butter.withValues(alpha: 0.8)),
          ),
          child: Text(
            '열정 0',
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
        ),
      ],
    );
  }

  static String _todayLabel(DateTime date) {
    const weekdays = ['월', '화', '수', '목', '금', '토', '일'];
    final weekday = weekdays[date.weekday - 1];
    return '${date.month}월 ${date.day}일 $weekday요일';
  }
}

class _BigThreePanel extends StatelessWidget {
  const _BigThreePanel();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '오늘의 Big 3',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 12),
        Row(
          children: List.generate(
            3,
            (index) => Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: index == 0 ? 0 : 8),
                child: const _FocusBlock(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FocusBlock extends StatelessWidget {
  const _FocusBlock();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.1,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: HabbyTheme.sage.withValues(alpha: 0.28)),
        ),
        child: Center(
          child: Text(
            '비워두기',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: HabbyTheme.ink.withValues(alpha: 0.45),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _HabbyStage extends StatelessWidget {
  const _HabbyStage();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 190,
          child: CustomPaint(
            painter: _HabbyPainter(),
            child: const SizedBox.expand(),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          '하비는 기다리고 있어요',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        Text(
          '급하지 않아도 괜찮아요',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: HabbyTheme.ink.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }
}

class _HabbyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bodyPaint = Paint()
      ..color = HabbyTheme.mint
      ..style = PaintingStyle.fill;
    final linePaint = Paint()
      ..color = HabbyTheme.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    final eyePaint = Paint()..color = HabbyTheme.ink;

    final centerX = size.width / 2;
    final bodyWidth = size.width * 0.62;
    final bodyHeight = size.height * 0.72;
    final left = centerX - bodyWidth / 2;
    final top = size.height * 0.17;
    final bottom = top + bodyHeight;

    final body = Path()
      ..moveTo(left, bottom)
      ..cubicTo(left, top + 16, centerX - bodyWidth * 0.3, top, centerX, top)
      ..cubicTo(
        centerX + bodyWidth * 0.3,
        top,
        left + bodyWidth,
        top + 16,
        left + bodyWidth,
        bottom,
      )
      ..close();

    canvas.drawPath(body, bodyPaint);
    canvas.drawPath(body, linePaint);

    final eyeY = top + bodyHeight * 0.45;
    final leftEye = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(centerX - bodyWidth * 0.16, eyeY),
        width: 14,
        height: 22,
      ),
      const Radius.circular(5),
    );
    final rightEye = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(centerX + bodyWidth * 0.16, eyeY),
        width: 14,
        height: 22,
      ),
      const Radius.circular(5),
    );

    canvas.drawRRect(leftEye, eyePaint);
    canvas.drawRRect(rightEye, eyePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _HabitPanel extends StatelessWidget {
  const _HabitPanel();

  @override
  Widget build(BuildContext context) {
    const habits = [
      ('한 줄 다짐', Icons.wb_sunny_outlined, HabbyTheme.butter),
      ('5분 명상', Icons.self_improvement_outlined, HabbyTheme.sage),
      ('25분 독서', Icons.menu_book_outlined, HabbyTheme.coral),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '오늘의 습관',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final habit in habits)
              _HabitChip(label: habit.$1, icon: habit.$2, color: habit.$3),
          ],
        ),
      ],
    );
  }
}

class _HabitChip extends StatelessWidget {
  const _HabitChip({
    required this.label,
    required this.icon,
    required this.color,
  });

  final String label;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: HabbyTheme.ink),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _TrashButton extends StatelessWidget {
  const _TrashButton();

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.delete_outline),
      label: const Text('쓰레기통'),
      style: OutlinedButton.styleFrom(
        foregroundColor: HabbyTheme.ink,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        side: BorderSide(color: HabbyTheme.ink.withValues(alpha: 0.16)),
      ),
    );
  }
}

class _HabbyNavigation extends StatelessWidget {
  const _HabbyNavigation();

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: 0,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: '홈',
        ),
        NavigationDestination(
          icon: Icon(Icons.spa_outlined),
          selectedIcon: Icon(Icons.spa),
          label: '습관',
        ),
        NavigationDestination(
          icon: Icon(Icons.storefront_outlined),
          selectedIcon: Icon(Icons.storefront),
          label: '상점',
        ),
      ],
    );
  }
}
