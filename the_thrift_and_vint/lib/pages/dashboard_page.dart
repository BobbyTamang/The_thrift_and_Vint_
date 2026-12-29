import 'package:flutter/material.dart';

import '../main.dart';
import '../theme.dart';
import '../widgets/common.dart';

// 1. DATA: one clothing item
class Item {
  final String name;
  final String price;
  final String category;
  final IconData icon;
  final Color color;

  const Item(this.name, this.price, this.category, this.icon, this.color);
}

// Sample clothes (later these will come from a backend)
final items = [
  Item('Denim Jacket', '\$45', 'Jackets', Icons.checkroom, Colors.blue.shade100),
  Item('Floral Dress', '\$38', 'Dresses', Icons.dry_cleaning, Colors.pink.shade100),
  Item('Striped Shirt', '\$20', 'Shirts', Icons.checkroom, Colors.green.shade100),
  Item('Leather Boots', '\$60', 'Shoes', Icons.directions_walk, Colors.brown.shade200),
  Item('Winter Coat', '\$75', 'Jackets', Icons.dry_cleaning, Colors.orange.shade100),
  Item('Midi Dress', '\$42', 'Dresses', Icons.checkroom, Colors.purple.shade100),
];

const categories = ['All', 'Jackets', 'Dresses', 'Shirts', 'Shoes'];

// 2. THE PAGE
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String selectedCategory = 'All'; // which chip is selected
  String searchText = ''; // what the user typed
  List<String> favourites = []; // names of hearted items

  // Keep only the items that match the chip AND the search text
  List<Item> getVisibleItems() {
    return items.where((item) {
      final okCategory =
          selectedCategory == 'All' || item.category == selectedCategory;
      final okSearch =
          item.name.toLowerCase().contains(searchText.toLowerCase());
      return okCategory && okSearch;
    }).toList();
  }

  // Heart on/off
  void toggleFavourite(String name) {
    setState(() {
      if (favourites.contains(name)) {
        favourites.remove(name);
      } else {
        favourites.add(name);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final visibleItems = getVisibleItems();

    return Scaffold(
      // Top bar: app name + logout button
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const BrandTitle(),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context, Routes.login, (_) => false),
          ),
        ],
      ),

      body: Column(
        children: [
          // Search box
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (text) => setState(() => searchText = text),
              decoration: const InputDecoration(
                hintText: 'Search clothes',
                prefixIcon: Icon(Icons.search),
                filled: true,
                fillColor: AppColors.field,
                border: InputBorder.none,
              ),
            ),
          ),

          // Category chips (scrolls sideways)
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                for (final name in categories)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(name),
                      selected: selectedCategory == name,
                      selectedColor: AppColors.orange,
                      onSelected: (_) =>
                          setState(() => selectedCategory = name),
                    ),
                  ),
              ],
            ),
          ),

          // Grid of clothes (2 per row)
          Expanded(
            child: visibleItems.isEmpty
                ? const Center(child: Text('No items found'))
                : GridView.count(
                    crossAxisCount: 2,
                    padding: const EdgeInsets.all(16),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.8,
                    children: [
                      for (final item in visibleItems)
                        ItemCard(
                          item: item,
                          isFavourite: favourites.contains(item.name),
                          onHeartTap: () => toggleFavourite(item.name),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

// 3. ONE CARD in the grid
class ItemCard extends StatelessWidget {
  final Item item;
  final bool isFavourite;
  final VoidCallback onHeartTap;

  const ItemCard({
    super.key,
    required this.item,
    required this.isFavourite,
    required this.onHeartTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top: coloured picture area with the heart button
          Expanded(
            child: Stack(
              children: [
                Container(
                  color: item.color,
                  width: double.infinity,
                  child: Icon(item.icon, size: 60, color: Colors.black45),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: IconButton(
                    onPressed: onHeartTap,
                    icon: Icon(
                      isFavourite ? Icons.favorite : Icons.favorite_border,
                      color: isFavourite ? Colors.red : Colors.black54,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom: name and price
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name,
                    maxLines: 1,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(item.price,
                    style: const TextStyle(
                        color: AppColors.orange, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}