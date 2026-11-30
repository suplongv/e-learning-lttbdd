import 'package:material_ui/material_ui.dart';
import '../models/food_models.dart';

class CheckoutPage extends StatefulWidget {
  final List<CartItem> cartItems;
  final ValueChanged<int> onRemoveCartItem;
  final ValueChanged<Order> onPlaceOrder;

  const CheckoutPage({
    super.key,
    required this.cartItems,
    required this.onRemoveCartItem,
    required this.onPlaceOrder,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();

  bool _isExpressDelivery = false;
  String _paymentMethod = 'Tiền mặt khi nhận hàng';

  final List<String> _paymentOptions = [
    'Tiền mặt khi nhận hàng',
    'Thẻ tín dụng / Ghi nợ',
    'Ví điện tử (MoMo / ZaloPay)',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  double get _subtotal => widget.cartItems.fold<double>(
        0,
        (sum, item) => sum + item.totalPrice,
      );

  double get _deliveryFee => _isExpressDelivery ? 20000 : 0;

  double get _grandTotal => _subtotal + _deliveryFee;

  void _submitOrder() {
    if (widget.cartItems.isEmpty) return;
    if (!_formKey.currentState!.validate()) return;

    final newOrder = Order(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
      items: List.from(widget.cartItems),
      customerName: _nameController.text.trim(),
      address: _addressController.text.trim(),
      isExpressDelivery: _isExpressDelivery,
      paymentMethod: _paymentMethod,
      totalAmount: _grandTotal,
      createdAt: DateTime.now(),
    );

    widget.onPlaceOrder(newOrder);
    _nameController.clear();
    _addressController.clear();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.cartItems.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 12),
            Text(
              'Giỏ hàng đang trống.\nHãy chọn món ở tab Thực đơn.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Món đã chọn (${widget.cartItems.length})',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            ...widget.cartItems.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final toppingNames = item.selectedToppings.isEmpty
                  ? 'Không có topping'
                  : item.selectedToppings.map((t) => t.name).join(', ');
              return Card(
                child: ListTile(
                  title: Text('${item.food.name} x${item.quantity}'),
                  subtitle: Text(toppingNames),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${item.totalPrice.toStringAsFixed(0)} đ',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () => widget.onRemoveCartItem(index),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const Divider(height: 28),
            Text(
              'Thông tin giao hàng (TextFormField)',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Tên người nhận',
                hintText: 'Nhập họ và tên...',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
              validator: (value) => (value == null || value.trim().isEmpty)
                  ? 'Vui lòng nhập tên người nhận'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _addressController,
              decoration: const InputDecoration(
                labelText: 'Địa chỉ giao hàng',
                hintText: 'Số nhà, tên đường, phường/xã...',
                prefixIcon: Icon(Icons.location_on),
                border: OutlineInputBorder(),
              ),
              validator: (value) => (value == null || value.trim().isEmpty)
                  ? 'Vui lòng nhập địa chỉ giao hàng'
                  : null,
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Giao hàng hỏa tốc (+20.000 đ)'),
              subtitle: const Text('Nhận món trong vòng 20 phút (SwitchListTile)'),
              value: _isExpressDelivery,
              onChanged: (bool value) {
                setState(() => _isExpressDelivery = value);
              },
            ),
            const Divider(height: 24),
            Text(
              'Phương thức thanh toán (RadioGroup + RadioListTile)',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            RadioGroup<String>(
              groupValue: _paymentMethod,
              onChanged: (String? value) {
                if (value != null) {
                  setState(() => _paymentMethod = value);
                }
              },
              child: Column(
                children: _paymentOptions
                    .map(
                      (method) => RadioListTile<String>(
                        contentPadding: EdgeInsets.zero,
                        title: Text(method),
                        value: method,
                      ),
                    )
                    .toList(),
              ),
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Tổng thanh toán:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  '${_grandTotal.toStringAsFixed(0)} đ',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton(
                onPressed: _submitOrder,
                child: const Text(
                  'Xác nhận đặt hàng',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}