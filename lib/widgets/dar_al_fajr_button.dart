import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../content/site_content.dart';

/// Branded card-style navigation button for the Men of Dar Al-Fajr
/// 40-day Fajr prayer competition (`https://fajr.daralfajr.org`).
class DarAlFajrButton extends StatefulWidget {
  const DarAlFajrButton({
    super.key,
    required this.title,
    required this.subtitle,
    this.badge,
    this.logoAssetPath = ContentConfig.fajrCompetitionIcon,
    this.url = ContentConfig.fajrCompetitionUrl,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final String? badge;
  final String logoAssetPath;
  final String url;
  final VoidCallback? onTap;

  @override
  State<DarAlFajrButton> createState() => _DarAlFajrButtonState();
}

class _DarAlFajrButtonState extends State<DarAlFajrButton> {
  bool _hovered = false;

  Future<void> _handleTap() async {
    if (widget.onTap != null) {
      widget.onTap!();
      return;
    }
    final uri = Uri.parse(widget.url);
    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
      webOnlyWindowName: '_blank',
    );
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final tt = Theme.of(context).textTheme;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hovered ? -2 : 0, 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF081322), // --bg-night
              Color(0xFF0F2036), // --bg-card
              Color(0xFF143352), // deep twilight blue
            ],
          ),
          border: Border.all(
            color: const Color(0xFFFBBF24).withValues(
              alpha: _hovered ? 0.60 : 0.30,
            ),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFF59E0B).withValues(
                alpha: _hovered ? 0.22 : 0.10,
              ),
              blurRadius: _hovered ? 20 : 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // Subtle warm dawn glow from top corner
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: isRtl ? Alignment.topRight : Alignment.topLeft,
                      radius: 1.6,
                      colors: [
                        const Color(0xFFF59E0B).withValues(alpha: 0.18),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(18),
              child: InkWell(
                onTap: _handleTap,
                borderRadius: BorderRadius.circular(18),
                splashColor: const Color(0xFFF59E0B).withValues(alpha: 0.18),
                highlightColor: const Color(0xFFF59E0B).withValues(alpha: 0.08),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      // Rounded Logo Badge (44x44)
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFFFBBF24)
                                .withValues(alpha: 0.35),
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Image.asset(
                          widget.logoAssetPath,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: const Color(0xFFF59E0B)
                                .withValues(alpha: 0.18),
                            child: const Icon(
                              Icons.nights_stay_rounded,
                              color: Color(0xFFFCD34D),
                              size: 24,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),

                      // Title + optional amber badge + Subtitle
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  widget.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: (tt.titleMedium ?? const TextStyle())
                                      .copyWith(
                                    color: const Color(0xFFF8FAFC),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    height: 1.25,
                                  ),
                                ),
                                if (widget.badge != null &&
                                    widget.badge!.isNotEmpty)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFBBF24),
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      widget.badge!,
                                      style: (tt.labelSmall ??
                                              const TextStyle())
                                          .copyWith(
                                        color: const Color(0xFF081322),
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                        height: 1.2,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 3),
                            Text(
                              widget.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style:
                                  (tt.bodySmall ?? const TextStyle()).copyWith(
                                color: const Color(0xFF94A3B8),
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Dawn-amber circular directional arrow
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFFBBF24).withValues(
                            alpha: _hovered ? 0.25 : 0.15,
                          ),
                          border: Border.all(
                            color: const Color(0xFFFBBF24)
                                .withValues(alpha: 0.35),
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_forward_rounded,
                          color: Color(0xFFFCD34D),
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
