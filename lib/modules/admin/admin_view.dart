import 'package:flutter/material.dart';
import 'package:waterdeliveryapp/constants/app_images.dart';
import 'package:waterdeliveryapp/modules/admin/add_product_view.dart';
import 'package:waterdeliveryapp/modules/admin/all_orders_view.dart';
import 'package:waterdeliveryapp/modules/admin/all_products_view.dart';
import 'package:waterdeliveryapp/modules/admin/all_users_view.dart';
import 'package:waterdeliveryapp/modules/admin/category_view.dart';
import 'package:waterdeliveryapp/modules/admin/send_notification_view.dart';

class AdminPanelView extends StatefulWidget {
  const AdminPanelView({super.key});

  @override
  State<AdminPanelView> createState() => _AdminPanelViewState();
}

class _AdminPanelViewState extends State<AdminPanelView> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    AddProductView(),
    ProductsListView(),
    const AllOrdersView(),
    CategoryView(),
    SendPromotionView(),
    AllUsersView(),
  ];

  final List<Map<String, dynamic>> _menuItems = [
    {'icon': Icons.add_box, 'label': 'Add Products'},
    {'icon': Icons.insert_emoticon, 'label': 'All Products'},
    {'icon': Icons.list, 'label': 'All Orders'},
    {'icon': Icons.category, 'label': 'All Categories'},
    {'icon': Icons.notifications, 'label': 'Send Notification'},
    {'icon': Icons.verified_user, 'label': 'Mnange Users'},
  ];

  void _onMenuTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (MediaQuery.of(context).size.width < 600) {
      Navigator.pop(context); // Close drawer in mobile view
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = MediaQuery.of(context).size.width >= 600;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Admin Dashboard',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 2,
        shadowColor: Colors.black26,
      ),
      drawer: isDesktop
          ? null
          : Drawer(
              child: Column(
                children: [
                  DrawerHeader(child: Image.asset(AppImages.appLogo)),
                  Expanded(
                    child: ListView.builder(
                      itemCount: _menuItems.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: Icon(
                            _menuItems[index]['icon'],
                            color: _selectedIndex == index
                                ? theme.primaryColor
                                : theme.iconTheme.color,
                          ),
                          title: Text(
                            _menuItems[index]['label'],
                            style: TextStyle(
                              fontWeight: _selectedIndex == index
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                              color: _selectedIndex == index
                                  ? theme.primaryColor
                                  : theme.textTheme.bodyLarge?.color,
                            ),
                          ),
                          selected: _selectedIndex == index,
                          selectedTileColor: theme.primaryColor.withOpacity(
                            0.1,
                          ),
                          onTap: () => _onMenuTap(index),
                        );
                      },
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.logout, color: Colors.redAccent),
                    title: const Text(
                      'Logout',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                    onTap: () {
                      // Implement logout functionality
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
      body: Row(
        children: [
          if (isDesktop)
            Container(
              width: 240,
              color: theme.cardColor,
              child: Column(
                children: [
                  Expanded(
                    child: NavigationRail(
                      selectedIndex: _selectedIndex,
                      onDestinationSelected: _onMenuTap,
                      labelType: NavigationRailLabelType.all,
                      backgroundColor: theme.cardColor,
                      selectedLabelTextStyle: TextStyle(
                        color: theme.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                      unselectedLabelTextStyle: theme.textTheme.bodyLarge
                          ?.copyWith(fontWeight: FontWeight.normal),
                      selectedIconTheme: IconThemeData(
                        color: theme.primaryColor,
                      ),
                      destinations: _menuItems
                          .map(
                            (item) => NavigationRailDestination(
                              icon: Icon(item['icon']),
                              label: Text(item['label']),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ],
              ),
            ),
          Expanded(
            child: Container(
              color: theme.scaffoldBackgroundColor,
              child: _pages[_selectedIndex],
            ),
          ),
        ],
      ),
    );
  }
}
