import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _products = [
    {'name': 'Lipstick Set', 'price': '₹499', 'oldPrice': '₹799', 'emoji': '💄', 'color': Colors.pink},
    {'name': 'Perfume', 'price': '₹1,299', 'oldPrice': '₹1,999', 'emoji': '🌸', 'color': Colors.purple},
    {'name': 'Sneakers', 'price': '₹2,499', 'oldPrice': '₹3,500', 'emoji': '👟', 'color': Colors.blue},
    {'name': 'Watch', 'price': '₹4,999', 'oldPrice': '₹7,999', 'emoji': '⌚', 'color': Colors.amber},
    {'name': 'Sunglasses', 'price': '₹899', 'oldPrice': '₹1,500', 'emoji': '🕶️', 'color': Colors.teal},
    {'name': 'Bag', 'price': '₹1,799', 'oldPrice': '₹2,999', 'emoji': '👜', 'color': Colors.brown},
  ];

  final List<String> _categories = ['All', 'Fashion', 'Beauty', 'Electronics', 'Home'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Header
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.grey.shade200,
                          child: const Text('Hi', style: TextStyle(fontSize: 12)),
                        ),
                        const SizedBox(width: 8),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Hi, Buddy 👋', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            Text('What are you looking for today?', style: TextStyle(color: Colors.grey, fontSize: 12)),
                          ],
                        ),
                        const Spacer(),
                        IconButton(icon: const Icon(Icons.search), onPressed: () {}),
                        IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () {}),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Promo Banner
                    Container(
                      height: 160,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFC107),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            left: 20, top: 20,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(8)),
                                  child: const Text('SALE', style: TextStyle(color: Colors.white, fontSize: 12)),
                                ),
                                const SizedBox(height: 8),
                                const Text('JUST\nFOR YOU',
                                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87)),
                                const Text('36% OFF', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          const Positioned(
                            right: 20, top: 20, bottom: 20,
                            child: Center(child: Text('🛍️', style: TextStyle(fontSize: 60))),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Category chips
                    SizedBox(
                      height: 36,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _categories.length,
                        itemBuilder: (context, index) {
                          final selected = _selectedIndex == index;
                          return GestureDetector(
                            onTap: () => setState(() => _selectedIndex = index),
                            child: Container(
                              margin: const EdgeInsets.only(right: 8),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: selected ? const Color(0xFF00BFA5) : Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: Text(
                                _categories[index],
                                style: TextStyle(
                                  color: selected ? Colors.white : Colors.grey,
                                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Products Grid
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, childAspectRatio: 0.75,
                  mainAxisSpacing: 12, crossAxisSpacing: 12,
                ),
                delegate: SliverChildBuilderDelegate(
                      (context, index) => _buildProductCard(_products[index]),
                  childCount: _products.length,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF00BFA5),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_outline), label: 'Wishlist'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: (product['color'] as Color).withOpacity(0.1),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Stack(
                children: [
                  Center(child: Text(product['emoji'], style: const TextStyle(fontSize: 50))),
                  Positioned(
                    top: 8, right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: const Icon(Icons.favorite_outline, size: 16, color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product['name'],
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(product['price'],
                        style: const TextStyle(color: Color(0xFF00BFA5), fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(width: 6),
                    Text(product['oldPrice'],
                        style: const TextStyle(color: Colors.grey, fontSize: 11, decoration: TextDecoration.lineThrough)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}