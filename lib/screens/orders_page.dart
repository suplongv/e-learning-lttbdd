import 'package:material_ui/material_ui.dart';
import '../models/food_models.dart';

class OrdersPage extends StatefulWidget {
  final List<Order> orders;
  final ValueChanged<Order> onReorder;

  const OrdersPage({
    super.key,
    required this.orders,
    required this.onReorder,
  });

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  void _cancelOrder(Order order) {
    setState(() {
      order.status = 'Đã hủy';
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.orders.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 12),
            Text(
              'Chưa có đơn hàng nào.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: widget.orders.length,
      itemBuilder: (context, index) {
        final order = widget.orders[index];
        final isCanceled = order.status == 'Đã hủy';

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            leading: Icon(
              isCanceled ? Icons.cancel : Icons.delivery_dining,
              color: isCanceled ? Colors.red : Colors.green,
            ),
            title: Text(
              'Mã đơn: ${order.id}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              '${order.status} • ${order.totalAmount.toStringAsFixed(0)} đ',
              style: TextStyle(
                color: isCanceled ? Colors.red : Colors.green.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            children: [
              const Divider(),
              Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Người nhận: ${order.customerName}'),
                    Text('Địa chỉ: ${order.address}'),
                    Text(
                      'Giao hàng: ${order.isExpressDelivery ? "Hỏa tốc" : "Tiêu chuẩn"}',
                    ),
                    Text('Thanh toán: ${order.paymentMethod}'),
                    const SizedBox(height: 8),
                    const Text(
                      'Chi tiết món ăn:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    ...order.items.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          '- ${item.food.name} (x${item.quantity}): ${item.totalPrice.toStringAsFixed(0)} đ',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (!isCanceled)
                    OutlinedButton(
                      onPressed: () => _cancelOrder(order),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                      ),
                      child: const Text('Hủy đơn'),
                    ),
                  const SizedBox(width: 8),
                  FilledButton.tonal(
                    onPressed: () => widget.onReorder(order),
                    child: const Text('Đặt lại'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}