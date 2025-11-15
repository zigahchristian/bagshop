import 'package:bagshop/models/bag.dart';
import 'package:flutter/material.dart';

class Cart extends ChangeNotifier {
  // list of shoes for sale
  List<Bag> bagShop = [
    Bag(
      name: "Urban Explorer Backpack",
      description: "Durable canvas backpack with multiple compartments.",
      price: 69.99,
      size: "45x35x20 cm",
      color: "Gray",
      image: "lib/images/ubarn_back_back.jpeg",
    ),
    Bag(
      name: "Mini Crossbody Bag",
      description: "Compact crossbody bag for essentials.",
      price: 39.99,
      size: "20x15x7 cm",
      color: "Black",
      image: "lib/images/mini_crossbody_bag.jpg",
    ),
    Bag(
      name: "Elegant Clutch",
      description: "Evening clutch with sleek design",
      price: 39.99,
      size: "25x10x5 cm",
      color: "Gold",
      image: "lib/images/elegant_clutch.png",
    ),
    Bag(
      name: "Weekend Duffel Bag",
      description: "Spacious and stylish duffel for short trips.",
      price: 99.99,
      size: "55x30x25 cm",
      color: "Brown",
      image: "lib/images/weeked_duffel_bag.jpg",
    ),
  ];

  // list of items in user cart

  List<Bag> userCart = [];

  // get list of shoes for sale
  List<Bag> getBagList() {
    return bagShop;
  }

  // get cart
  List<Bag> getUserCart() {
    return userCart;
  }

  // add items to cart
  void addItemToCart(Bag bag) {
    userCart.add(bag);
    notifyListeners();
  }

  // remove items from cart
  void removeItemFromCart(Bag bag) {
    userCart.remove(bag);
    notifyListeners();
  }

  int getQuantity(Bag bag) {
    // Since userCart is a List<Bag>, just count occurrences
    return userCart.where((item) => item == bag).length;
  }

  // get total price considering quantity
  double getTotalPrice() {
    double total = 0;
    for (var bag in bagShop) {
      int quantity = getQuantity(bag);
      total += bag.price * quantity;
    }
    return total;
  }

  // Or as a getter with fold method
  double get totalPrice {
    return bagShop.fold(0, (sum, bag) => sum + (bag.price * getQuantity(bag)));
  }

  //Get Group Item List
  Map<Bag, int> getGroupedItems() {
    Map<Bag, int> groupedItems = {};
    for (var bag in userCart) {
      if (groupedItems.containsKey(bag)) {
        groupedItems[bag] = groupedItems[bag]! + 1;
      } else {
        groupedItems[bag] = 1;
      }
    }
    return groupedItems;
  }

  // Clear Cart after user payment
  void clearCart() {
    userCart.clear();
    notifyListeners();
  }
}
