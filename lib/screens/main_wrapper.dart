import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_lanchonet/screens/cart_screen.dart';
import 'package:app_lanchonet/providers/cart_provider.dart';
import './home_screen.dart';
import './menu_screen.dart';
import './orders_screen.dart';

class MainWrapper extends StatefulWidget {
  final int initialIndex;
  const MainWrapper({super.key, this.initialIndex = 0});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  late int _selectedIndex;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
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

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeScreen(onSearch: _updateSearchQuery),
      MenuScreen(searchQuery: _searchQuery),
      const CartScreen(),
      const OrdersScreen(),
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
                constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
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
      const BottomNavigationBarItem(
        icon: Icon(Icons.home),
        label: 'Início',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.restaurant_menu),
        label: 'Cardápio',
      ),
      BottomNavigationBarItem(
        icon: cartIconWithBadge(cart.itemCount),
        label: 'Carrinho',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.receipt_long),
        label: 'Pedidos',
      ),
    ];

    final int effectiveIndex = _selectedIndex < screens.length ? _selectedIndex : 0;
    final int numItems = navBarItems.length;
    final double itemWidth = MediaQuery.of(context).size.width / numItems;

    return Scaffold(
      body: IndexedStack(
        index: effectiveIndex,
        children: screens,
      ),
      bottomNavigationBar: SizedBox(
        height: kBottomNavigationBarHeight + 2.5, // Altura padrão + altura do indicador
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                currentIndex: effectiveIndex,
                onTap: _onItemTapped,
                items: navBarItems,
                selectedItemColor: Theme.of(context).primaryColor,
                unselectedItemColor: Colors.grey,
              ),
            ),
            AnimatedPositioned(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              top: 0,
              left: itemWidth * effectiveIndex,
              child: Container(
                width: itemWidth,
                height: 2.5,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}