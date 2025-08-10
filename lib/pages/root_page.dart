import 'package:flutter/material.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';

// A common widget for bottom navigation items with one image and color overlay
class NavItem extends StatelessWidget {
  final String label;
  final String iconPath;
  final bool isSelected;
  final VoidCallback onTap;

  const NavItem({
    required this.label,
    required this.iconPath,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              iconPath,
              width: 24,
              height: 24,
              color: isSelected ? AppColors.primary : AppColors.white,
              colorBlendMode: BlendMode.srcIn,
            ),
            const SizedBox(height: 4),
            commonText(
              label,
              color: isSelected ? AppColors.primary : AppColors.white,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ],
        ),
      ),
    );
  }
}

class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    Center(child: Text('Inicio Page')),
    Center(child: Text('Mis Servicios Page')),
    Center(child: Text('Inbox Page')),
    Center(child: Text('Perfil Page')),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.grey.shade300)),
          color: Colors.black, // assuming your background is black to contrast white icons
        ),
        child: Row(
          children: [
            NavItem(
              label: 'Inicio',
              iconPath: 'assest/icons/inicio.png',
              isSelected: _selectedIndex == 0,
              onTap: () => _onItemTapped(0),
            ),
            NavItem(
              label: 'Mis servicios',
              iconPath: 'assest/icons/mis_servicios.png',
              isSelected: _selectedIndex == 1,
              onTap: () => _onItemTapped(1),
            ),
            NavItem(
              label: 'Inbox',
              iconPath: 'assest/icons/inbox.png',
              isSelected: _selectedIndex == 2,
              onTap: () => _onItemTapped(2),
            ),
            NavItem(
              label: 'Perfil',
              iconPath: 'assest/icons/perfil.png',
              isSelected: _selectedIndex == 3,
              onTap: () => _onItemTapped(3),
            ),
          ],
        ),
      ),
    );
  }
}
