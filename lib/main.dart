import 'package:material_ui/material_ui.dart';
import 'models/food_models.dart';
import 'screens/menu_page.dart';
import 'screens/checkout_page.dart';
import 'screens/orders_page.dart';

void main() {
  runApp(const YummyChapter7App());
}

class YummyChapter7App extends StatelessWidget {
  const YummyChapter7App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Yummy - Interactive Widgets',
      theme: ThemeData(
        colorSchemeSeed: Colors.deepOrange,
        useMaterial3: true,
      ),
      home: const YummyHomeScreen(),
    );
  }
}

class YummyHomeScreen extends StatefulWidget {
  const YummyHomeScreen({super.key});

  @override
  State<YummyHomeScreen> createState() => _YummyHomeScreenState();
}

class _YummyHomeScreenState extends State<YummyHomeScreen> {
  int _selectedTab = 0;
  final List<CartItem> _cartItems = [];
  final List<Order> _orders = [];

  void _handleAddToCart(CartItem newItem) {
    setState(() {
      _cartItems.add(newItem);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Đã thêm ${newItem.food.name} vào giỏ hàng'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleRemoveCartItem(int index) {
    setState(() {
      _cartItems.removeAt(index);
    });
  }

  void _handlePlaceOrder(Order order) {
    setState(() {
      _orders.insert(0, order);
      _cartItems.clear();
      _selectedTab = 2; // Tự động chuyển sang tab Đơn hàng
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Đặt hàng thành công (${order.id})!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _handleReorder(Order oldOrder) {
    setState(() {
      _cartItems.addAll(oldOrder.items);
      _selectedTab = 1; // Chuyển sang tab Thanh toán
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Đã đưa các món từ đơn cũ vào giỏ hàng.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      MenuPage(onAddToCart: _handleAddToCart),
      CheckoutPage(
        cartItems: _cartItems,
        onRemoveCartItem: _handleRemoveCartItem,
        onPlaceOrder: _handlePlaceOrder,
      ),
      OrdersPage(
        orders: _orders,
        onReorder: _handleReorder,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Yummy - Demo'),
        centerTitle: true,
      ),
      body: pages[_selectedTab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: (index) {
          setState(() => _selectedTab = index);
        },
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.restaurant_menu),
            label: 'Thực đơn',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _cartItems.isNotEmpty,
              label: Text('${_cartItems.length}'),
              child: const Icon(Icons.shopping_cart),
            ),
            label: 'Thanh toán',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _orders.isNotEmpty,
              label: Text('${_orders.length}'),
              child: const Icon(Icons.receipt_long),
            ),
            label: 'Đơn hàng',
          ),
        ],
      ),
    );
  }
}