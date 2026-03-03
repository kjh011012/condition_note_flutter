import 'package:flutter/material.dart';

import '../design_system/colors.dart';
import 'lucide_icon.dart';

enum RecommendationVisualState { normal, hover, active, disabled }

enum RecommendationVariant { primaryPick, secondary, completed }

class RecommendationCard extends StatefulWidget {
  const RecommendationCard({
    super.key,
    required this.visualState,
    this.enableInteractions = true,
    this.variant = RecommendationVariant.primaryPick,
    this.category = '운동',
    this.title = '아침 스트레칭 가이드',
    this.reason = '수면이 짧았을 때 가벼운 스트레칭이 활력에 도움이 될 수 있어요',
    this.intensity = '가벼움',
    this.duration = '8분',
    this.ctaLabel = 'YouTube로 보기',
    this.isYoutube = true,
    this.onCta,
    this.onAddToPlan,
    this.onDismiss,
  });

  final RecommendationVisualState visualState;
  final bool enableInteractions;

  final RecommendationVariant variant;
  final String category;
  final String title;
  final String reason;
  final String intensity;
  final String duration;
  final String ctaLabel;
  final bool isYoutube;
  final VoidCallback? onCta;
  final VoidCallback? onAddToPlan;
  final VoidCallback? onDismiss;

  @override
  State<RecommendationCard> createState() => _RecommendationCardState();
}

class _RecommendationCardState extends State<RecommendationCard> {
  bool _hover = false;
  bool _active = false;

  RecommendationVisualState get _effectiveState {
    if (widget.visualState == RecommendationVisualState.disabled) {
      return RecommendationVisualState.disabled;
    }
    if (widget.enableInteractions) {
      if (_active) return RecommendationVisualState.active;
      if (_hover) return RecommendationVisualState.hover;
    }
    return widget.visualState;
  }

  @override
  Widget build(BuildContext context) {
    final bool isDisabled =
        _effectiveState == RecommendationVisualState.disabled;
    final bool isPick = widget.variant == RecommendationVariant.primaryPick;
    final bool isComplete = widget.variant == RecommendationVariant.completed;

    final ({Color bg, Color text}) categoryColor = _categoryColors(
      widget.category,
    );

    final Widget card = Opacity(
      opacity: isDisabled ? 0.5 : 1,
      child: Container(
        width: 398,
        decoration: BoxDecoration(
          color: isComplete
              ? AppColors.background
              : isPick
              ? const Color(0xFFE8F5EE)
              : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isComplete
                ? const Color(0xFFE5E7EB)
                : isPick
                ? const Color(0xFF1B7A4B)
                : Colors.transparent,
            width: 1,
          ),
          boxShadow: isPick || isComplete
              ? null
              : const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x0A000000),
                    blurRadius: 6,
                    offset: Offset(0, 1),
                  ),
                ],
        ),
        padding: const EdgeInsets.all(16),
        child: Stack(
          children: <Widget>[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    Container(
                      decoration: BoxDecoration(
                        color: categoryColor.bg,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          LucideIcon(
                            reactName: 'Tag',
                            size: 10,
                            color: categoryColor.text,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            widget.category,
                            style: TextStyle(
                              fontFamily: 'Pretendard',
                              fontSize: 11,
                              fontWeight: FontWeight.w400,
                              height: 1.5,
                              color: categoryColor.text,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isPick && !isComplete)
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF1B7A4B),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                        child: const Text(
                          '오늘 1순위',
                          style: TextStyle(
                            fontFamily: 'Pretendard',
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                            height: 1.5,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  widget.title,
                  style: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                    color: isComplete
                        ? const Color(0xFF6B7280)
                        : isPick
                        ? const Color(0xFF0E4B2E)
                        : const Color(0xFF111827),
                    decoration: isComplete
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.reason,
                  style: const TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                    color: Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: <Widget>[
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        const LucideIcon(
                          reactName: 'Zap',
                          size: 12,
                          color: Color(0xFF6B7280),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          widget.intensity,
                          style: const TextStyle(
                            fontFamily: 'Pretendard',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            height: 1.5,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        const LucideIcon(
                          reactName: 'Clock',
                          size: 12,
                          color: Color(0xFF6B7280),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          widget.duration,
                          style: const TextStyle(
                            fontFamily: 'Pretendard',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            height: 1.5,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (!isComplete) ...<Widget>[
                  SizedBox(
                    height: 40,
                    width: double.infinity,
                    child: TextButton(
                      onPressed: isDisabled ? null : widget.onCta,
                      style: TextButton.styleFrom(
                        backgroundColor: isPick
                            ? const Color(0xFF1B7A4B)
                            : Colors.white,
                        foregroundColor: isPick
                            ? Colors.white
                            : const Color(0xFF1B7A4B),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: isPick
                              ? BorderSide.none
                              : const BorderSide(color: Color(0xFF1B7A4B)),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            widget.ctaLabel,
                            style: TextStyle(
                              fontFamily: 'Pretendard',
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              height: 1.5,
                              color: isPick
                                  ? Colors.white
                                  : const Color(0xFF1B7A4B),
                            ),
                          ),
                          if (widget.isYoutube) ...<Widget>[
                            const SizedBox(width: 6),
                            LucideIcon(
                              reactName: 'ExternalLink',
                              size: 13,
                              color: isPick
                                  ? Colors.white
                                  : const Color(0xFF1B7A4B),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  if (widget.isYoutube) ...<Widget>[
                    const SizedBox(height: 8),
                    const SizedBox(
                      width: double.infinity,
                      child: Text(
                        '외부(YouTube)로 이동합니다',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          height: 1.2,
                          color: Color(0xFF9CA3AF),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: SizedBox(
                          height: 36,
                          child: TextButton(
                            onPressed: isDisabled ? null : widget.onAddToPlan,
                            style: TextButton.styleFrom(
                              backgroundColor: AppColors.background,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                LucideIcon(
                                  reactName: 'Plus',
                                  size: 12,
                                  color: Color(0xFF374151),
                                ),
                                SizedBox(width: 4),
                                Text(
                                  '오늘 계획에 넣기',
                                  style: TextStyle(
                                    fontFamily: 'Pretendard',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    height: 1.5,
                                    color: Color(0xFF374151),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: SizedBox(
                          height: 36,
                          child: TextButton(
                            onPressed: isDisabled ? null : widget.onDismiss,
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              '나중에',
                              style: TextStyle(
                                fontFamily: 'Pretendard',
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                height: 1.5,
                                color: Color(0xFF9CA3AF),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ] else ...<Widget>[
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCFCE7),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: const Text(
                      '완료했어요! 잘 하셨어요.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Pretendard',
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                        color: Color(0xFF15803D),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            if (isComplete)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Color(0xFF22C55E),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: LucideIcon(
                      reactName: 'Check',
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    return MouseRegion(
      cursor: isDisabled ? SystemMouseCursors.basic : SystemMouseCursors.click,
      onEnter: (_) {
        if (!widget.enableInteractions || isDisabled) return;
        setState(() => _hover = true);
      },
      onExit: (_) {
        if (!widget.enableInteractions || isDisabled) return;
        setState(() {
          _hover = false;
          _active = false;
        });
      },
      child: GestureDetector(
        onTapDown: isDisabled || !widget.enableInteractions
            ? null
            : (_) => setState(() => _active = true),
        onTapCancel: isDisabled || !widget.enableInteractions
            ? null
            : () => setState(() => _active = false),
        onTapUp: isDisabled || !widget.enableInteractions
            ? null
            : (_) => setState(() => _active = false),
        child: card,
      ),
    );
  }

  ({Color bg, Color text}) _categoryColors(String category) {
    switch (category) {
      case '운동':
        return (bg: const Color(0xFFDBEAFE), text: const Color(0xFF1D4ED8));
      case '명상':
        return (bg: const Color(0xFFF3E8FF), text: const Color(0xFF7C3AED));
      case '식단':
        return (bg: const Color(0xFFFFF1E8), text: const Color(0xFFEA580C));
      case '산책':
        return (bg: const Color(0xFFE8F5EE), text: const Color(0xFF1B7A4B));
      case '수면루틴':
        return (bg: const Color(0xFFE0F2FE), text: const Color(0xFF0369A1));
      case '체조':
        return (bg: const Color(0xFFFEF9C3), text: const Color(0xFFA16207));
      case '호흡':
        return (bg: const Color(0xFFFCE7F3), text: const Color(0xFFDB2777));
      default:
        return (bg: AppColors.background, text: const Color(0xFF6B7280));
    }
  }
}
