import 'package:bagshop/pages/home_page.dart';
import 'package:flutter/material.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Center vertically
          crossAxisAlignment: CrossAxisAlignment.center, // Center horizontally
          children: [
            //Logo
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: Image.asset('lib/images/logo.png', height: 120),
            ),

            const SizedBox(height: 80),
            // Title
            Text(
              "Ana Bags",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
            ),

            const SizedBox(height: 24),
            //Sub title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Text(
                "Ana Bags is your one-stop destination for stylish and functional bags. From classic leather totes and trendy backpacks to elegant clutches and travel organizers, our collection offers something for everyone. Whether you need a spacious duffel for weekend trips, a chic handbag for evenings out, or a practical gym or laptop bag, BagShop combines quality, variety, and modern design to meet all your carrying needs.",
                style: TextStyle(fontSize: 12, height: 2.5),
                textAlign: TextAlign.justify,
              ),
            ),
            const SizedBox(height: 24),

            // start now button
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomePage()),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 25.0),
                child: Container(
                  padding: const EdgeInsets.all(25.0),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onPrimary,
                    borderRadius: BorderRadius.circular(12),
                  ),

                  // Added padding
                  child: Center(
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 25.0),
                      child: Text(
                        "Shop Now !",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
