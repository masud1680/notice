import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/notice_theme_extension.dart';

class NoticeSkeletonList extends StatefulWidget {
  const NoticeSkeletonList({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  State<NoticeSkeletonList> createState() => _NoticeSkeletonListState();
}

class _NoticeSkeletonListState extends State<NoticeSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final boneColor = Color.lerp(
          ext.skeletonBase,
          ext.skeletonHighlight,
          _controller.value,
        )!;

        return ListView.separated(
          padding: EdgeInsets.all(ext.md),
          itemCount: widget.itemCount,
          separatorBuilder: (_, _) => SizedBox(height: ext.sm + ext.xs),
          itemBuilder: (context, index) {
            return _SkeletonCard(boneColor: boneColor);
          },
        );
      },
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard({required this.boneColor});

  final Color boneColor;

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;

    return Container(
      padding: EdgeInsets.all(ext.md),
      decoration: BoxDecoration(
        color: ext.surface,
        borderRadius: BorderRadius.circular(ext.cardRadius),
        border: Border.all(color: ext.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _SkeletonBox(width: 64, height: 18, color: boneColor),
              const Spacer(),
              _SkeletonBox(width: 48, height: 14, color: boneColor),
            ],
          ),
          SizedBox(height: ext.sm + ext.xs),
          _SkeletonBox(width: 220, height: 18, color: boneColor),
          SizedBox(height: ext.sm),
          _SkeletonBox(width: double.infinity, height: 14, color: boneColor),
        ],
      ),
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  const _SkeletonBox({
    required this.width,
    required this.height,
    required this.color,
  });

  final double width;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(ext.xs + 2),
      ),
    );
  }
}
