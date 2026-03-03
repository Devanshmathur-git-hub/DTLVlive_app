import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class SidebarItem {
  final IconData icon;
  final String label;
  final bool isActive;

  const SidebarItem({
    required this.icon,
    required this.label,
    this.isActive = false,
  });
}

class Sidebar extends StatefulWidget {
  final int activeIndex;
  final ValueChanged<int> onItemSelected;

  const Sidebar({
    super.key,
    required this.activeIndex,
    required this.onItemSelected,
  });

  @override
  State<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<Sidebar> {
  final List<SidebarItem> _items = const [
    SidebarItem(icon: Icons.dashboard_rounded, label: 'Dashboard'),
    SidebarItem(icon: Icons.list_alt_rounded, label: 'Manage Listings'),
    SidebarItem(icon: Icons.business_center_rounded, label: 'Total Businesses'),
    SidebarItem(icon: Icons.bar_chart_rounded, label: 'Full Report'),
    SidebarItem(icon: Icons.people_rounded, label: 'Connections'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      color: AppColors.sidebarBg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 8),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.brandRed,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.location_on_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'LiveDTLV',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Divider(color: AppColors.sidebarDivider, height: 1),
          const SizedBox(height: 12),

          // Nav label
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            child: Text(
              'MAIN MENU',
              style: GoogleFonts.poppins(
                color: AppColors.sidebarItemText.withValues(alpha: 0.5),
                fontSize: 10,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 4),

          // Nav items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                final isActive = index == widget.activeIndex;
                return _NavItem(
                  icon: item.icon,
                  label: item.label,
                  isActive: isActive,
                  onTap: () => widget.onItemSelected(index),
                );
              },
            ),
          ),

          // Bottom settings
          Divider(color: AppColors.sidebarDivider, height: 1),
          _NavItem(
            icon: Icons.settings_rounded,
            label: 'Settings',
            isActive: false,
            onTap: () {},
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          ),
          _NavItem(
            icon: Icons.logout_rounded,
            label: 'Logout',
            isActive: false,
            onTap: () {},
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 20),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final EdgeInsetsGeometry padding;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.padding,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: widget.isActive
                  ? AppColors.sidebarItemActive
                  : _isHovered
                      ? AppColors.sidebarDivider
                      : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(
                  widget.icon,
                  color: widget.isActive
                      ? Colors.white
                      : AppColors.sidebarItemText,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Text(
                  widget.label,
                  style: GoogleFonts.poppins(
                    color: widget.isActive
                        ? Colors.white
                        : AppColors.sidebarItemText,
                    fontSize: 13.5,
                    fontWeight: widget.isActive
                        ? FontWeight.w600
                        : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
