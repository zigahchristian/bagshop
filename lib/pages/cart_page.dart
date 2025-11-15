import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bagshop/models/cart.dart';
import 'package:intl/intl.dart'; // Add this import at the top

class CartPage extends StatelessWidget {
  const CartPage({super.key});
  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat('#,##0.00', 'en_US');

    return Consumer<Cart>(
      builder: (context, cart, child) {
        return Scaffold(
          appBar: AppBar(title: const Text('Your Cart')),
          body: cart.userCart.isEmpty
              ? const Center(child: Text('Your cart is empty'))
              : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        // Use a Map to group items and their quantities
                        itemCount: cart.getGroupedItems().length,
                        itemBuilder: (context, index) {
                          final entry = cart
                              .getGroupedItems()
                              .entries
                              .elementAt(index);
                          final bag = entry.key;
                          final quantity = entry.value;

                          return ListTile(
                            leading: Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: Image.asset(
                                bag.image,
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              ),
                            ),
                            title: Text(bag.name),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("GHC ${bag.price.toStringAsFixed(2)}"),
                                Text(
                                  "Quantity: $quantity",
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove_circle_outline),
                                  onPressed: () => cart.removeItemFromCart(bag),
                                ),
                                Text('$quantity'),
                                IconButton(
                                  icon: const Icon(Icons.add_circle_outline),
                                  onPressed: () => cart.addItemToCart(bag),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total:',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'GHC ${formatter.format(cart.getTotalPrice())}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () => _showReceipt(context, cart),
                      child: Padding(
                        padding: EdgeInsets.all(25.0),
                        child: Container(
                          padding: const EdgeInsets.all(25.0),
                          decoration: BoxDecoration(
                            color: Colors.red.shade300,
                            borderRadius: BorderRadius.circular(12),
                          ),

                          // Added padding
                          child: Center(
                            child: const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 25.0),
                              child: Text(
                                "Pay Now",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }

  // First, create a method to show the receipt
  void _showReceipt(BuildContext context, Cart cart) {
    // Create receipt list
    final List<String> receiptLines = [];
    final now = DateTime.now();
    final formatter = NumberFormat('#,##0.00', 'en_US');

    // Add header
    receiptLines.add('====== Ana Bags Receipt ======');
    receiptLines.add('Date: ${now.toString().split('.')[0]}');
    receiptLines.add('===========================');
    receiptLines.add('');

    // Add items
    for (var entry in cart.getGroupedItems().entries) {
      final bag = entry.key;
      final quantity = entry.value;

      receiptLines.add(bag.name);
      receiptLines.add(
        'Quantity: $quantity × GHC ${bag.price.toStringAsFixed(2)}',
      );
      receiptLines.add(
        'Subtotal: GHC ${(bag.price * quantity).toStringAsFixed(2)}',
      );
      receiptLines.add('---------------------------');
    }

    // Add total
    receiptLines.add('');
    receiptLines.add('Total: GHC ${formatter.format(cart.getTotalPrice())}');
    receiptLines.add('===========================');
    receiptLines.add('Thank you for shopping with Ana Bags!');

    // Print to console
    print('\n${receiptLines.join('\n')}');

    // Show dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Purchase Receipt'),
        content: SingleChildScrollView(
          child: Text(
            receiptLines.join('\n'),
            style: const TextStyle(
              fontFamily: 'Monospace',
              fontSize: 14,
              height: 1.5, // Add line height for better readability
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(foregroundColor: Colors.red.shade300),
            child: const Text('Close'),
          ),
          TextButton(
            onPressed: () {
              // Add save functionality here
              Navigator.pop(context);
              cart.clearCart();
            },
            style: TextButton.styleFrom(foregroundColor: Colors.green),
            child: const Text('Save & Close'),
          ),
        ],
      ),
    );
  }
}
