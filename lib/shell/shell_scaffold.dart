import 'package:flutter/material.dart';
import '../router.dart';
import '../widgets/vital_background.dart';
import '../widgets/footer.dart';
import '../theme.dart';

class ShellScaffold extends StatelessWidget {
  final VitalRoute selected;
  final ValueChanged<VitalRoute> onSelected;
  final Widget child;

  const ShellScaffold(
      {super.key,
      required this.selected,
      required this.onSelected,
      required this.child});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 900;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: kAccent.withValues(alpha: 0.3),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Image.asset('assets/vi.png', width: 28, height: 28),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Vital Network'),
                Row(
                  children: [
                    Icon(Icons.auto_awesome, size: 12, color: kAccent),
                    const SizedBox(width: 4),
                    Text('AI-Powered',
                        style: TextStyle(
                          fontSize: 10,
                          color: kAccent,
                          fontWeight: FontWeight.w500,
                        )),
                  ],
                ),
              ],
            ),
          ],
        ),
        actions: isWide ? _navActions(context) : null,
        backgroundColor: kBackground,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
      ),
      drawer: isWide ? null : Drawer(child: _drawerContent(context)),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                const Positioned.fill(child: VitalFloatingBackground()),
                child,
              ],
            ),
          ),
          const VitalFooter(),
        ],
      ),
      bottomNavigationBar: null,
    );
  }

  List<Widget> _navActions(BuildContext context) {
    return [
      _navButton('Home', VitalRoute.home, Icons.home_outlined),
      _navButton(
          'Contract', VitalRoute.contract, Icons.contact_support_outlined),
      _navButton(
          'Whitepaper', VitalRoute.whitepaper, Icons.description_outlined),
      const SizedBox(width: 16),
    ];
  }

  Widget _navButton(String label, VitalRoute route, IconData icon) {
    final isSelected = selected == route;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      child: TextButton.icon(
        onPressed: () => onSelected(route),
        icon: Icon(
          icon,
          size: 18,
          color: isSelected ? kAccent : kTextMuted,
        ),
        label: Text(
          label,
          style: TextStyle(
            color: isSelected ? kAccent : kTextMuted,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        style: TextButton.styleFrom(
          backgroundColor:
              isSelected ? kAccent.withValues(alpha: 0.1) : Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
      ),
    );
  }

  Widget _drawerContent(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  kAccent.withValues(alpha: 0.1),
                  kPrimary.withValues(alpha: 0.05)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: DrawerHeader(
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: kAccent.withValues(alpha: 0.3),
                          blurRadius: 15,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: const CircleAvatar(
                        backgroundImage: AssetImage('assets/vi.png'),
                        radius: 24),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Vital Network',
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.auto_awesome, size: 16, color: kAccent),
                            const SizedBox(width: 4),
                            Text('AI-Powered Platform',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: kAccent,
                                  fontWeight: FontWeight.w500,
                                )),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          _drawerTile('Home', VitalRoute.home, Icons.home_outlined),
          _drawerTile(
              'Contract', VitalRoute.contract, Icons.contact_support_outlined),
          _drawerTile(
              'Whitepaper', VitalRoute.whitepaper, Icons.description_outlined),
          const Divider(),
          _drawerTile('Twitter', null, Icons.public, isExternal: true),
          _drawerTile('Discord', null, Icons.chat, isExternal: true),
        ],
      ),
    );
  }

  Widget _drawerTile(String title, VitalRoute? route, IconData icon,
      {bool isExternal = false}) {
    final isSelected = route != null && selected == route;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: isSelected ? kAccent.withValues(alpha: 0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: isSelected
            ? Border.all(color: kAccent.withValues(alpha: 0.3))
            : null,
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? kAccent : kTextMuted,
          size: 20,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? kAccent : kTextMain,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        trailing: isExternal
            ? Icon(Icons.open_in_new, size: 16, color: kTextMuted)
            : null,
        onTap: () {
          if (route != null) {
            onSelected(route);
            // Close drawer
          }
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
