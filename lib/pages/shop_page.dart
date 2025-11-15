import 'package:bagshop/models/bag.dart';
import 'package:flutter/material.dart';
import 'package:bagshop/pages/cart_page.dart';
import 'package:bagshop/components/bag_tile.dart'; // Make sure this import points to the correct location of ShoeTile
import 'package:bagshop/models/cart.dart';
import 'package:provider/provider.dart';

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, cart, child) {
        return Scaffold(
          body: Column(
            children: [
              // Top bar with drawer, search, and cart icons
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 16,
                ),
                child: Container(
                  child: Row(
                    children: [
                      // Drawer icon
                      IconButton(
                        icon: const Icon(Icons.menu),
                        onPressed: () {
                          Scaffold.of(context).openDrawer();
                        },
                      ),
                      // Search bar (expanded)
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: TextField(
                            decoration: const InputDecoration(
                              hintText: "Search",
                              border: InputBorder.none,
                              isDense: true,
                            ),
                          ),
                        ),
                      ),
                      // Cart icon
                      IconButton(
                        icon: const Icon(Icons.shopping_cart),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CartPage(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              // ...other widgets...
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: Text(
                  "Every bag, blending quality, variety, and modern design.",
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Hot Picks 🔥',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                      ),
                    ),
                    Text(
                      "See all",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              // Hot Picks List
              Expanded(
                child: ListView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: cart.getBagList().length,
                  itemBuilder: (context, index) {
                    Bag bag = cart.getBagList()[index];
                    return BagTile(bag: bag);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
