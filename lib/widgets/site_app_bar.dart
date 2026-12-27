import 'package:dar_al_fajr/i18n/locale_scope.dart';
import 'package:flutter/material.dart';
import '../content/site_logo.dart';
import '../theme/brand.dart';
import '../content/site_content.dart';
import 'dar_al_fajr_button.dart';

enum SiteSectionId { home, about, donate, photos, contact }

class SiteNavKeys {
  final GlobalKey home, about, donate, photos, contact;
  const SiteNavKeys({
    required this.home,
    required this.about,
    required this.donate,
    required this.photos,
    required this.contact,
  });

  GlobalKey keyFor(SiteSectionId id) => switch (id) {
        SiteSectionId.home => home,
        SiteSectionId.about => about,
        SiteSectionId.donate => donate,
        SiteSectionId.photos => photos,
        SiteSectionId.contact => contact,
      };
}

class SiteAppBar extends StatelessWidget implements PreferredSizeWidget {
  final AppLocale locale;
  final SiteNavKeys keys;
  final SiteSectionId activeSection;
  final void Function(GlobalKey key) onNavigate;
  final void Function(AppLocale locale) onLocaleChanged;
  final VoidCallback? onCompetitionTap;

  const SiteAppBar({
    super.key,
    required this.locale,
    required this.keys,
    this.activeSection = SiteSectionId.home,
    required this.onNavigate,
    required this.onLocaleChanged,
    this.onCompetitionTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(76);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final isMobile = w < 900;
    final double actionHeight = isMobile ? 36.0 : 40.0;

    final tt = Theme.of(context).textTheme;

    final brandTitleStyle = (isMobile ? tt.titleLarge : tt.headlineSmall)?.copyWith(
      fontWeight: FontWeight.w800,
      color: Brand.green,
    );

    final donateTextStyle = (tt.labelLarge ?? tt.titleSmall ?? const TextStyle()).copyWith(
      fontWeight: FontWeight.w800,
      color: Brand.green,
      fontSize: isMobile ? 12.0 : null,
    );

    final home = t(NavContent.home, locale);
    final about = t(NavContent.about, locale);
    final donate = t(NavContent.donate, locale);
    final photos = t(NavContent.photos, locale);
    final contact = t(NavContent.contact, locale);
    final competitionShort = t(NavContent.fajrCompetitionShort, locale);

    return AppBar(
      elevation: 0,
      toolbarHeight: isMobile ? 64 : 76,
      backgroundColor: Brand.nav,
      surfaceTintColor: Colors.transparent,
      titleSpacing: isMobile ? 8 : 24,
      title: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => onNavigate(keys.home),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SiteLogo(size: isMobile ? 32 : 44),
              if (!isMobile) ...[
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    ContentConfig.brandNameLocalized[locale] ?? ContentConfig.brandName,
                    style: brandTitleStyle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: isMobile
          ? [
              Center(
                child: _LocaleButton(
                  current: locale,
                  onChanged: onLocaleChanged,
                  isMobile: true,
                  height: actionHeight,
                ),
              ),
              if (onCompetitionTap != null) ...[
                const SizedBox(width: 4),
                Center(
                  child: _CompactCompetitionPill(
                    label: competitionShort,
                    onTap: onCompetitionTap!,
                    height: actionHeight,
                    compact: true,
                  ),
                ),
              ],
              const SizedBox(width: 4),
              Center(
                child: FilledButton.icon(
                  onPressed: () => onNavigate(keys.donate),
                  style: FilledButton.styleFrom(
                    fixedSize: Size.fromHeight(actionHeight),
                    minimumSize: Size(0, actionHeight),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(
                    Icons.volunteer_activism,
                    size: 15,
                    color: Brand.green,
                  ),
                  label: Text(donate, style: donateTextStyle),
                ),
              ),
              IconButton(
                tooltip: 'Menu',
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                icon: const Icon(Icons.menu, color: Brand.green),
                onPressed: () => _openMenu(
                  context,
                  [
                    _NavItem(
                      id: SiteSectionId.home,
                      icon: Icons.home_outlined,
                      label: home,
                      key: keys.home,
                    ),
                    _NavItem(
                      id: SiteSectionId.about,
                      icon: Icons.info_outline,
                      label: about,
                      key: keys.about,
                    ),
                    _NavItem(
                      id: SiteSectionId.donate,
                      icon: Icons.volunteer_activism_outlined,
                      label: donate,
                      key: keys.donate,
                    ),
                    _NavItem(
                      id: SiteSectionId.photos,
                      icon: Icons.photo_library_outlined,
                      label: photos,
                      key: keys.photos,
                    ),
                    _NavItem(
                      id: SiteSectionId.contact,
                      icon: Icons.contact_mail_outlined,
                      label: contact,
                      key: keys.contact,
                    ),
                  ],
                ),
              ),
            ]
          : [
              _DesktopNavLink(
                label: home,
                isActive: activeSection == SiteSectionId.home,
                onTap: () => onNavigate(keys.home),
              ),
              _DesktopNavLink(
                label: about,
                isActive: activeSection == SiteSectionId.about,
                onTap: () => onNavigate(keys.about),
              ),
              _DesktopNavLink(
                label: donate,
                isActive: activeSection == SiteSectionId.donate,
                onTap: () => onNavigate(keys.donate),
              ),
              _DesktopNavLink(
                label: photos,
                isActive: activeSection == SiteSectionId.photos,
                onTap: () => onNavigate(keys.photos),
              ),
              _DesktopNavLink(
                label: contact,
                isActive: activeSection == SiteSectionId.contact,
                onTap: () => onNavigate(keys.contact),
              ),
              const SizedBox(width: 8),
              if (onCompetitionTap != null) ...[
                Center(
                  child: _CompactCompetitionPill(
                    label: competitionShort,
                    onTap: onCompetitionTap!,
                    height: actionHeight,
                    compact: false,
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Center(
                child: FilledButton.icon(
                  onPressed: () => onNavigate(keys.donate),
                  style: FilledButton.styleFrom(
                    fixedSize: Size.fromHeight(actionHeight),
                    minimumSize: Size(0, actionHeight),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(
                    Icons.favorite_rounded,
                    size: 18,
                    color: Brand.green,
                  ),
                  label: Text(donate, style: donateTextStyle),
                ),
              ),
              const SizedBox(width: 8),
              Center(
                child: _LocaleButton(
                  current: locale,
                  onChanged: onLocaleChanged,
                  isMobile: false,
                  height: actionHeight,
                ),
              ),
              const SizedBox(width: 20),
            ],
    );
  }

  void _openMenu(
    BuildContext context,
    List<_NavItem> items,
  ) {
    final hasCompetition = onCompetitionTap != null;
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: Brand.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return ListView.separated(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemCount: items.length + (hasCompetition ? 1 : 0),
          itemBuilder: (_, i) {
            if (hasCompetition && i == items.length) {
              return Padding(
                padding: const EdgeInsets.only(top: 10),
                child: DarAlFajrButton(
                  title: t(CompetitionContent.title, locale),
                  subtitle: t(CompetitionContent.subtitle, locale),
                  badge: t(CompetitionContent.badge, locale),
                  onTap: () {
                    Navigator.pop(ctx);
                    onCompetitionTap!();
                  },
                ),
              );
            }
            final it = items[i];
            final isActive = it.id == activeSection;
            return ListTile(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              tileColor: isActive ? Brand.altBg : null,
              leading: Icon(it.icon, color: Brand.green),
              title: Text(
                it.label,
                style: TextStyle(
                  color: Brand.green,
                  fontWeight: isActive ? FontWeight.w800 : FontWeight.w600,
                ),
              ),
              trailing: isActive
                  ? Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Brand.yellow,
                        shape: BoxShape.circle,
                      ),
                    )
                  : null,
              onTap: () {
                Navigator.pop(ctx);
                onNavigate(it.key);
              },
            );
          },
        );
      },
    );
  }
}

class _DesktopNavLink extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _DesktopNavLink({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final style = (tt.labelLarge ?? tt.titleSmall ?? const TextStyle()).copyWith(
      color: Brand.green,
      fontWeight: isActive ? FontWeight.w800 : FontWeight.w600,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(label, style: style),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                width: isActive ? 24 : 0,
                height: 3,
                decoration: BoxDecoration(
                  color: isActive ? Brand.yellow : Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CompactCompetitionPill extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final double height;
  final bool compact;

  const _CompactCompetitionPill({
    required this.label,
    required this.onTap,
    required this.height,
    this.compact = false,
  });

  @override
  State<_CompactCompetitionPill> createState() =>
      _CompactCompetitionPillState();
}

class _CompactCompetitionPillState extends State<_CompactCompetitionPill> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final iconSize = widget.compact ? 16.0 : 22.0;
    final hPad = widget.compact ? 6.0 : 10.0;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF081322),
              Color(0xFF0F2036),
              Color(0xFF143352),
            ],
          ),
          border: Border.all(
            color: const Color(0xFFFBBF24).withValues(
              alpha: _hovered ? 0.75 : 0.45,
            ),
            width: 1.2,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(12),
            splashColor: const Color(0xFFF59E0B).withValues(alpha: 0.20),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: hPad),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: iconSize,
                    height: iconSize,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(widget.compact ? 5 : 6),
                      border: Border.all(
                        color: const Color(0xFFFBBF24).withValues(alpha: 0.40),
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      ContentConfig.fajrCompetitionIcon,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Icon(
                        Icons.nights_stay_rounded,
                        size: widget.compact ? 12 : 14,
                        color: const Color(0xFFFCD34D),
                      ),
                    ),
                  ),
                  SizedBox(width: widget.compact ? 4 : 7),
                  Text(
                    widget.label,
                    style: (tt.labelLarge ?? tt.titleSmall ?? const TextStyle())
                        .copyWith(
                      color: const Color(0xFFF8FAFC),
                      fontWeight: FontWeight.w700,
                      fontSize: widget.compact ? 12.0 : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final SiteSectionId id;
  final IconData icon;
  final String label;
  final GlobalKey key;
  _NavItem({
    required this.id,
    required this.icon,
    required this.label,
    required this.key,
  });
}

// === Locale picker button ===
class _LocaleButton extends StatelessWidget {
  final AppLocale current;
  final void Function(AppLocale) onChanged;
  final bool isMobile;
  final double height;
  const _LocaleButton({
    required this.current,
    required this.onChanged,
    required this.isMobile,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    const langs = [
      ('he', 'HE', 'עברית'),
      ('ar', 'AR', 'العربية'),
      ('en', 'EN', 'English'),
    ];

    final currentShort = langs.firstWhere((l) => l.$1 == current, orElse: () => langs.first).$2;

    return PopupMenuButton<String>(
      tooltip: 'Language',
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      onSelected: (code) => onChanged(code),
      itemBuilder: (ctx) => [
        for (final l in langs)
          PopupMenuItem(
            value: l.$1,
            child: Row(
              children: [
                if (l.$1 == current)
                  const Icon(Icons.check_rounded, size: 18, color: Brand.green)
                else
                  const SizedBox(width: 18),
                const SizedBox(width: 8),
                Text(
                  l.$3,
                  style: TextStyle(
                    fontWeight: l.$1 == current ? FontWeight.w700 : FontWeight.w500,
                    color: l.$1 == current ? Brand.green : Brand.text,
                  ),
                ),
              ],
            ),
          ),
      ],
      child: Container(
        height: height,
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 6 : 10),
        decoration: BoxDecoration(
          color: Brand.altBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Brand.outline),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.language, color: Brand.green, size: isMobile ? 15 : 18),
            SizedBox(width: isMobile ? 3 : 6),
            Text(
              currentShort,
              style: (Theme.of(context).textTheme.labelLarge ?? const TextStyle()).copyWith(
                color: Brand.green,
                fontWeight: FontWeight.w800,
                fontSize: isMobile ? 12.0 : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
