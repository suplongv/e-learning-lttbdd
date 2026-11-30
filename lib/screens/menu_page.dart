import 'package:material_ui/material_ui.dart';
import '../models/food_models.dart';
import '../widgets/item_details_sheet.dart';

class MenuPage extends StatelessWidget {
  final ValueChanged<CartItem> onAddToCart;

  const MenuPage({super.key, required this.onAddToCart});

  void _openItemDetails(BuildContext context, FoodItem food) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => ItemDetailsSheet(
        food: food,
        onAddToCart: onAddToCart,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: sampleMenu.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final food = sampleMenu[index];
        return Card(
          elevation: 1,
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: CircleAvatar(
              radius: 26,
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              child: const Icon(Icons.restaurant_menu),
            ),
            title: Text(
              food.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(food.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 6),
                Text(
                  '${food.basePrice.toStringAsFixed(0)} đ',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            trailing: FilledButton.tonal(
              onPressed: () => _openItemDetails(context, food),
              child: const Text('Chọn'),
            ),
            onTap: () => _openItemDetails(context, food),
          ),
        );
      },
    );
  }
}