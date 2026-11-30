class Topping {
  final String name;
  final double price;

  const Topping({required this.name, required this.price});
}

class FoodItem {
  final String id;
  final String name;
  final String description;
  final double basePrice;
  final String category;

  const FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.basePrice,
    required this.category,
  });
}

class CartItem {
  final FoodItem food;
  final int quantity;
  final List<Topping> selectedToppings;

  CartItem({
    required this.food,
    required this.quantity,
    required this.selectedToppings,
  });

  double get totalPrice {
    final toppingsTotal = selectedToppings.fold<double>(
      0,
      (sum, item) => sum + item.price,
    );
    return (food.basePrice + toppingsTotal) * quantity;
  }
}

class Order {
  final String id;
  final List<CartItem> items;
  final String customerName;
  final String address;
  final bool isExpressDelivery;
  final String paymentMethod;
  final double totalAmount;
  final DateTime createdAt;
  String status;

  Order({
    required this.id,
    required this.items,
    required this.customerName,
    required this.address,
    required this.isExpressDelivery,
    required this.paymentMethod,
    required this.totalAmount,
    required this.createdAt,
    this.status = 'Đang chế biến',
  });
}

const List<Topping> availableToppings = [
  Topping(name: 'Thêm Phô mai Mozzarella', price: 15000),
  Topping(name: 'Trứng ốp la', price: 10000),
  Topping(name: 'Sốt cay đặc biệt', price: 5000),
];

const List<FoodItem> sampleMenu = [
  FoodItem(
    id: 'f1',
    name: 'Burger Bò Phô Mai',
    description: 'Thịt bò Úc nướng lửa hồng, phô mai cheddar và rau tươi.',
    basePrice: 65000,
    category: 'Món chính',
  ),
  FoodItem(
    id: 'f2',
    name: 'Pizza Hải Sản Pesto',
    description: 'Tôm, mực tươi kết hợp sốt húng quế Ý.',
    basePrice: 145000,
    category: 'Món chính',
  ),
  FoodItem(
    id: 'f3',
    name: 'Mì Ý Sốt Bò Bằm',
    description: 'Sợi mì dai mềm cùng sốt cà chua thịt bò hầm 4 tiếng.',
    basePrice: 75000,
    category: 'Món chính',
  ),
  FoodItem(
    id: 'f4',
    name: 'Trà Đào Cam Sả',
    description: 'Trà đen ủ lạnh thanh mát kèm đào miếng giòn.',
    basePrice: 35000,
    category: 'Đồ uống',
  ),
];