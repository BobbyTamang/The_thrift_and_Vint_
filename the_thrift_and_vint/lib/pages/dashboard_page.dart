import 'package:material_ui/material_ui.dart';

import '../main.dart';
import '../theme.dart';
import '../widgets/common.dart';

// ---------- Data ----------

class Item {
  final String name, price, category, condition, size, imagePath;
  final IconData icon; // shown if the image fails to load
  final Color color; // background behind that icon

  const Item(
    this.name,
    this.price,
    this.category,
    this.icon,
    this.color,
    this.condition,
    this.size,
    this.imagePath,
  );
}

const _img = 'assets/images';

const items = [
  Item(
    'Vintage Leather Jacket',
    'Rs. 2,500',
    'Jackets',
    Icons.checkroom_rounded,
    Color(0xFFD9E8F5),
    'Excellent',
    'M',
    '$_img/figma-denim-jacket.png',
  ),
  Item(
    'Floral Dress',
    'Rs. 3,800',
    'Dresses',
    Icons.dry_cleaning_rounded,
    Color(0xFFF4D8DF),
    'Good',
    'S',
    '$_img/ragstock-white-floral-dress.jpg',
  ),
  Item(
    'White Vintage Sweater',
    'Rs. 3,000',
    'Sweaters',
    Icons.checkroom_rounded,
    Color(0xFFDCE8D6),
    'Excellent',
    'M',
    '$_img/figma-white-sweater.png',
  ),
  Item(
    'Vintage Denim Jeans',
    'Rs. 2,500',
    'Jeans',
    Icons.directions_walk_rounded,
    Color(0xFFDCCCBF),
    'Good',
    '30',
    '$_img/figma-vintage-jean.png',
  ),
  Item(
    'New York Polo Shirt',
    'Rs. 2,000',
    'Shirts',
    Icons.checkroom_rounded,
    Color(0xFFD9E8F5),
    'Good',
    'L',
    '$_img/pinterest-shirt-1.jpg',
  ),
  Item(
    'Lost Archive Graphic Tee',
    'Rs. 1,800',
    'Shirts',
    Icons.checkroom_rounded,
    Color(0xFFE2D8ED),
    'Excellent',
    'M',
    '$_img/pinterest-shirt-2.jpg',
  ),
  Item(
    'Midi Dress',
    'Rs. 4,200',
    'Dresses',
    Icons.checkroom_rounded,
    Color(0xFFE2D8ED),
    'Excellent',
    'M',
    '$_img/ragstock-vintage-floral-dress.jpg',
  ),
  Item(
    'Chocolate Shoulder Bag',
    'Rs. 1,500',
    'Accessories',
    Icons.shopping_bag_outlined,
    Color(0xFFD5E5E1),
    'Good',
    'One Size',
    '$_img/figma-chocolate-bag.png',
  ),
  Item(
    'Chocolate Suede Bootie',
    'Rs. 2,000',
    'Shoes',
    Icons.directions_walk_rounded,
    Color(0xFFDCCCBF),
    'Good',
    '38',
    '$_img/shoeinn-dusty-bootie.png',
  ),
];

const categories = [
  'All',
  'Jackets',
  'Dresses',
  'Shirts',
  'Sweaters',
  'Jeans',
  'Shoes',
];

// ---------- Screen ----------

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _tab = 0;
  String _category = 'All';
  String _search = '';
  final Set<String> _favourites = {};

  List<Item> get _visibleItems => items
      .where(
        (item) =>
            (_category == 'All' || item.category == _category) &&
            item.name.toLowerCase().contains(_search.toLowerCase()),
      )
      .toList();

  void _logout() =>
      Navigator.pushNamedAndRemoveUntil(context, Routes.login, (_) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _tab,
          children: [_homeTab(), _browseTab(), _favouritesTab(), _profileTab()],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (index) => setState(() => _tab = index),
        backgroundColor: Colors.white,
        indicatorColor: AppColors.orange.withValues(alpha: .14),
        destinations: [
          _navItem(Icons.home_outlined, Icons.home_rounded, 'Home'),
          _navItem(Icons.search_outlined, Icons.search_rounded, 'Browse'),
          _navItem(
            Icons.favorite_border_rounded,
            Icons.favorite_rounded,
            'Favorites',
          ),
          _navItem(
            Icons.person_outline_rounded,
            Icons.person_rounded,
            'Profile',
          ),
        ],
      ),
    );
  }

  // ---------- Tabs ----------

  Widget _homeTab() => _page([
    Row(
      children: [
        const Expanded(child: BrandTitle(size: 25)),
        IconButton(
          tooltip: 'Log out',
          onPressed: _logout,
          icon: const Icon(Icons.logout_rounded),
        ),
      ],
    ),
    const SizedBox(height: 16),
    _banner(),
    const SizedBox(height: 16),
    ..._shopSection(),
  ]);

  Widget _browseTab() =>
      _page([_title('Browse the circle'), ..._shopSection()]);

  Widget _favouritesTab() {
    final saved = items.where((i) => _favourites.contains(i.name)).toList();
    return _page([
      _title('Your favourites'),
      _grid(saved, 'Tap the heart on an item to save it here.'),
    ]);
  }

  Widget _profileTab() => _page([
    _title('Your circle'),
    const Center(
      child: CircleAvatar(
        radius: 42,
        backgroundColor: AppColors.field,
        backgroundImage: AssetImage('$_img/profile-bobby.jpg'),
      ),
    ),
    const SizedBox(height: 14),
    const Text(
      'Bobby Tamang',
      textAlign: TextAlign.center,
      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
    ),
    const Text(
      'Bobby@gmail',
      textAlign: TextAlign.center,
      style: TextStyle(color: AppColors.muted),
    ),
    const SizedBox(height: 30),
    _profileTile(Icons.shopping_bag_outlined, 'My orders', '3 recent orders'),
    _profileTile(Icons.sell_outlined, 'My listings', '2 active listings'),
    _profileTile(
      Icons.settings_outlined,
      'Settings',
      'Account and preferences',
    ),
    const SizedBox(height: 18),
    PrimaryButton(label: 'Log out', onPressed: _logout),
  ]);

  // ---------- Reusable pieces ----------

  // A scrollable page with padding.
  Widget _page(List<Widget> children) => SingleChildScrollView(
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    ),
  );

  Widget _title(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Text(
      text,
      style: const TextStyle(fontFamily: 'DMSerifDisplay', fontSize: 30),
    ),
  );

  // Search box, category chips and results (used by Home and Browse).
  List<Widget> _shopSection() => [
    TextField(
      onChanged: (value) => setState(() => _search = value),
      decoration: InputDecoration(
        hintText: 'Search pre-loved finds',
        prefixIcon: const Icon(Icons.search_rounded),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    ),
    const SizedBox(height: 14),
    SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final category in categories)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(category),
                selected: _category == category,
                selectedColor: AppColors.orange,
                labelStyle: TextStyle(
                  color: _category == category ? Colors.white : AppColors.text,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => setState(() => _category = category),
              ),
            ),
        ],
      ),
    ),
    const SizedBox(height: 16),
    _grid(_visibleItems, 'No items found'),
  ];

  // Two-column grid of items, or a message if the list is empty.
  Widget _grid(List<Item> list, String emptyMessage) {
    if (list.isEmpty) return Center(child: Text(emptyMessage));

    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 14,
      crossAxisSpacing: 14,
      childAspectRatio: .72,
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(), // the page scrolls instead
      children: [
        for (final item in list)
          ItemCard(
            item: item,
            isFavourite: _favourites.contains(item.name),
            // Add to favourites; if already there, remove it.
            onHeartTap: () => setState(() {
              if (!_favourites.remove(item.name)) _favourites.add(item.name);
            }),
          ),
      ],
    );
  }

  Widget _banner() => Container(
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(
      color: AppColors.rust,
      borderRadius: BorderRadius.circular(24),
    ),
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'NEW CIRCLE DROP',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 12,
            letterSpacing: 1.4,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Good finds,\nsmaller footprint.',
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'DMSerifDisplay',
            fontSize: 30,
            height: 1.05,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Fresh pre-loved pieces added by the community.',
          style: TextStyle(color: Colors.white70, fontSize: 13),
        ),
      ],
    ),
  );

  NavigationDestination _navItem(
    IconData icon,
    IconData selected,
    String label,
  ) => NavigationDestination(
    icon: Icon(icon),
    selectedIcon: Icon(selected),
    label: label,
  );

  Widget _profileTile(IconData icon, String title, String subtitle) => Card(
    margin: const EdgeInsets.only(bottom: 10),
    color: Colors.white,
    child: ListTile(
      leading: Icon(icon, color: AppColors.rust),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right_rounded),
    ),
  );
}

// ---------- Product card ----------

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
    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      clipBehavior: Clip.antiAlias, // keeps the image inside rounded corners
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Image with the heart button on top
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  item.imagePath,
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => ColoredBox(
                    color: item.color,
                    child: Icon(item.icon, size: 58, color: AppColors.rust),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white.withValues(alpha: .9),
                    ),
                    onPressed: onHeartTap,
                    icon: Icon(
                      isFavourite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: isFavourite ? AppColors.error : AppColors.rust,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Name, condition, size and price
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${item.condition} · ${item.price}',
                  style: const TextStyle(
                    color: AppColors.rust,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Size: ${item.size}',
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
