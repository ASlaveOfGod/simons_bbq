import '../items/model/food.dart';

const totalItemsLeft = 10;

class CartItem {
  CartItem({required this.item, this.itemCount = 1});

  final Food item;
  int itemCount;
  static int discount = 5;
  static double tax = 2.25;
  static double subtotal = 0;
  static double totalPrice = subtotal;

  // Demo CartItems initialized from foodList
  static List<CartItem> allItems = [
    CartItem(item: Food.foodList[0], itemCount: 2), // Grilled Corn x2
    CartItem(item: Food.foodList[1], itemCount: 1), // Ranch Burgers x1
    CartItem(item: Food.foodList[4], itemCount: 3), // Stuffed Flank Steak x3
  ];

  static double calculateTotalPrice() {
    if (allItems.isEmpty) {
      subtotal = 0;
      totalPrice = 0;
      return 0;
    }
    // Reset subtotal to 0 before recalculating
    subtotal = 0;
    for (CartItem cartItem in allItems) {
      subtotal += cartItem.item.price * cartItem.itemCount;
    }
    totalPrice = subtotal;
    totalPrice -= discount; // Apply discount
    totalPrice += tax; // Add tax
    return totalPrice;
  }

  void increment() => itemCount < totalItemsLeft ? itemCount++ : null;

  void decrement() {
    if (itemCount > 1) {
      itemCount--;
    } else if (itemCount == 1) {
      removeFromCart(this);
    }
  }

  void addToCart() {
    if (!CartItem.allItems.any((cartItem) => cartItem.item.id == item.id)) {
      CartItem.allItems.add(this);
    }
  }

  static void removeFromCart(CartItem item) {
    CartItem.allItems.remove(item);
  }
}
