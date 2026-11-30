import 'package:material_ui/material_ui.dart';
import '../models/food_models.dart';

class ItemDetailsSheet extends StatefulWidget {
  final FoodItem food;
  final ValueChanged<CartItem> onAddToCart;

  const ItemDetailsSheet({
    super.key,
    required this.food,
    required this.onAddToCart,
  });

  @override
  State<ItemDetailsSheet> createState() => _ItemDetailsSheetState();
}

class _ItemDetailsSheetState extends State<ItemDetailsSheet> {
  int _quantity = 1;
  final Set<Topping> _selectedToppings = {};

  double get _currentTotal {
    final toppingSum = _selectedToppings.fold<double>(
      0,
      (sum, t) => sum + t.price,
    );
    return (widget.food.basePrice + toppingSum) * _quantity;
  }

  void _incrementQuantity() {
    setState(() => _quantity++);
  }

  void _decrementQuantity() {
    if (_quantity > 1) {
      setState(() => _quantity--);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            widget.food.name,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.food.description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade700,
                ),
          ),
          const Divider(height: 24),
          Text(
            'Tùy chọn thêm (CheckboxListTile)',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          ...availableToppings.map((topping) {
            final isChecked = _selectedToppings.contains(topping);
            return CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(topping.name),
              subtitle: Text('+${topping.price.toStringAsFixed(0)} đ'),
              value: isChecked,
              onChanged: (bool? checked) {
                setState(() {
                  if (checked == true) {
                    _selectedToppings.add(topping);
                  } else {
                    _selectedToppings.remove(topping);
                  }
                });
              },
            );
          }),
          const Divider(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Số lượng:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              Row(
                children: [
                  IconButton.outlined(
                    onPressed: _quantity > 1 ? _decrementQuantity : null,
                    icon: const Icon(Icons.remove),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      '$_quantity',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton.outlined(
                    onPressed: _incrementQuantity,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: FilledButton.icon(
              onPressed: () {
                widget.onAddToCart(
                  CartItem(
                    food: widget.food,
                    quantity: _quantity,
                    selectedToppings: _selectedToppings.toList(),
                  ),
                );
                Navigator.pop(context);
              },
              icon: const Icon(Icons.add_shopping_cart),
              label: Text(
                'Thêm vào giỏ - ${_currentTotal.toStringAsFixed(0)} đ',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}