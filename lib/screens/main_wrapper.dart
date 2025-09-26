import 'package:app_lanchonet/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_lanchonet/screens/cart_screen.dart';
import 'package:app_lanchonet/providers/cart_provider.dart';
import './home_screen.dart';
import './menu_screen.dart';
import './orders_screen.dart';
import './admin_screen.dart';

class MainWrapper extends StatefulWidget {
  final int initialIndex;
  const MainWrapper({super.key, this.initialIndex = 0});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  late int _selectedIndex;
  String _searchQuery = '';
  late Future<bool> _isAdminFuture;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
    _isAdminFuture = Provider.of<AuthService>(context, listen: false).isAdmin();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _updateSearchQuery(String newQuery) {
    setState(() {
      _searchQuery = newQuery;
      if (newQuery.isNotEmpty) {
        _selectedIndex = 1;
      }
    });
  }

  Widget _buildActiveIcon(Widget icon, BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          height: 2,
          width: 20,
          color: Theme.of(context).primaryColor,
        ),
        const SizedBox(height: 2),
        icon,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _isAdminFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final bool isAdmin = snapshot.hasData && snapshot.data == true;

        final List<Widget> screens = [
          HomeScreen(onSearch: _updateSearchQuery),
          MenuScreen(searchQuery: _searchQuery),
          const CartScreen(),
          const OrdersScreen(),
          if (isAdmin) AdminScreen(),
        ];

        final cart = Provider.of<CartProvider>(context);

        Widget cartIconWithBadge(int count) {
          return Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(Icons.shopping_cart),
              if (count > 0)
                Positioned(
                  right: -6,
                  top: -6,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      shape: BoxShape.circle,
                    ),
                    constraints:
                        const BoxConstraints(minWidth: 18, minHeight: 18),
                    child: Center(
                      child: Text(
                        count > 99 ? '99+' : count.toString(),
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
            ],
          );
        }

        final List<BottomNavigationBarItem> navBarItems = [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: 'Início',
            activeIcon: _buildActiveIcon(const Icon(Icons.home), context),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.restaurant_menu),
            label: 'Cardápio',
            activeIcon:
                _buildActiveIcon(const Icon(Icons.restaurant_menu), context),
          ),
          BottomNavigationBarItem(
            icon: cartIconWithBadge(cart.itemCount),
            label: 'Carrinho',
            activeIcon:
                _buildActiveIcon(cartIconWithBadge(cart.itemCount), context),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.receipt_long),
            label: 'Pedidos',
            activeIcon:
                _buildActiveIcon(const Icon(Icons.receipt_long), context),
          ),
          if (isAdmin)
            BottomNavigationBarItem(
              icon: const Icon(Icons.admin_panel_settings),
              label: 'Admin',
              activeIcon: _buildActiveIcon(
                  const Icon(Icons.admin_panel_settings), context),
            ),
        ];

        // Garante que o índice selecionado não esteja fora dos limites
        final int effectiveIndex =
            _selectedIndex < screens.length ? _selectedIndex : 0;

        return Scaffold(
          body: IndexedStack(
            index: effectiveIndex,
            children: screens,
          ),
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: effectiveIndex,
            onTap: _onItemTapped,
            items: navBarItems,
            selectedItemColor: Theme.of(context).primaryColor,
            unselectedItemColor: Colors.grey,
          ),
        );
      },
    );
  }
}
