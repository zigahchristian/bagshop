// Private cart item class
import 'package:bagshop/models/bag.dart';

class CartItem {
  final Bag bag;
  int quantity;

  CartItem({required this.bag, required this.quantity});
}
