import 'package:material_ui/material_ui.dart';

import '../main.dart';
import '../theme.dart';
import '../widgets/common.dart';

class Item {
  final String name;
  final String price;
  final String category;
  final IconData icon;
  final Color color;
  final String condition;
  final String imagePath;

  const Item(
    this.name,
    this.price,
    this.category,
    this.icon,
    this.color,
    this.condition,
    this.imagePath,
  );
}

const items = [
  Item('Vintage Leather Jacket', 'Rs. 2,500', 'Jackets',
      Icons.checkroom_rounded, Color(0xFFD9E8F5), 'Excellent',
      'assets/images/figma-denim-jacket.png'),
  Item('Floral Dress', 'Rs. 3,800', 'Dresses', Icons.dry_cleaning_rounded,
      Color(0xFFF4D8DF), 'Good',
      'assets/images/ragstock-white-floral-dress.jpg'),
  Item('White Vintage Sweater', 'Rs. 3,000', 'Sweaters',
      Icons.checkroom_rounded, Color(0xFFDCE8D6), 'Excellent',
      'assets/images/figma-white-sweater.png'),
  Item('Vintage Denim Jeans', 'Rs. 2,500', 'Jeans',
      Icons.directions_walk_rounded, Color(0xFFDCCCBF), 'Good',
      'assets/images/figma-vintage-jean.png'),
  Item('Winter Coat', 'Rs. 7,500', 'Jackets', Icons.dry_cleaning_rounded,
      Color(0xFFF1D7BC), 'Like new', 'assets/images/winter-coat.jpg'),
  Item('Midi Dress', 'Rs. 4,200', 'Dresses', Icons.checkroom_rounded,
      Color(0xFFE2D8ED), 'Excellent',
      'assets/images/ragstock-vintage-floral-dress.jpg'),
  Item('Chocolate Shoulder Bag', 'Rs. 15,000', 'Accessories',
      Icons.shopping_bag_outlined, Color(0xFFD5E5E1), 'Good',
      'assets/images/figma-chocolate-bag.png'),
  Item('Vintage Blazer', 'Rs. 5,500', 'Jackets', Icons.checkroom_rounded,
      Color(0xFFE7D6C9), 'Like new', 'assets/images/vintage-blazer.jpg'),
  Item('Chocolate Suede Bootie', 'Rs. 22,720', 'Shoes',
      Icons.directions_walk_rounded, Color(0xFFDCCCBF), 'Good',
      'assets/images/shoeinn-dusty-bootie.png'),
];

const categories = [
  'All',
  'Jackets',
  'Dresses',
  'Shirts',
  'Sweaters',
  'Jeans',
  'Shoes'
];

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

  List<Item> get _visibleItems => items.where((item) {
        final categoryMatch =
            _category == 'All' || item.category == _category;
        final searchMatch =
            item.name.toLowerCase().contains(_search.toLowerCase());
        return categoryMatch && searchMatch;
      }).toList();

  void _toggleFavourite(String name) {
    setState(() {
      if (_favourites.contains(name)) {
        _favourites.remove(name);
      } else {
        _favourites.add(name);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _HomeTab(
        visibleItems: _visibleItems,
        category: _category,
        search: _search,
        favourites: _favourites,
        onSearch: (value) => setState(() => _search = value),
        onCategory: (value) => setState(() => _category = value),
        onFavourite: _toggleFavourite,
      ),
      _BrowseTab(
        visibleItems: _visibleItems,
        category: _category,
        search: _search,
        favourites: _favourites,
        onSearch: (value) => setState(() => _search = value),
        onCategory: (value) => setState(() => _category = value),
        onFavourite: _toggleFavourite,
      ),
      _FavouritesTab(
        items: items.where((item) => _favourites.contains(item.name)).toList(),
        favourites: _favourites,
        onFavourite: _toggleFavourite,
      ),
      const _ProfileTab(),
    ];

    return Scaffold(
      body: SafeArea(child: IndexedStack(index: _tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (index) => setState(() => _tab = index),
        backgroundColor: Colors.white,
        indicatorColor: AppColors.orange.withValues(alpha: .14),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.search_outlined),
              selectedIcon: Icon(Icons.search_rounded),
              label: 'Browse'),
          NavigationDestination(
              icon: Icon(Icons.favorite_border_rounded),
              selectedIcon: Icon(Icons.favorite_rounded),
              label: 'Favorites'),
          NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile'),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  final List<Item> visibleItems;
  final String category;
  final String search;
  final Set<String> favourites;
  final ValueChanged<String> onSearch;
  final ValueChanged<String> onCategory;
  final ValueChanged<String> onFavourite;

  const _HomeTab({
    required this.visibleItems,
    required this.category,
    required this.search,
    required this.favourites,
    required this.onSearch,
    required this.onCategory,
    required this.onFavourite,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: [
                const Expanded(child: BrandTitle(size: 25)),
                IconButton(
                  tooltip: 'Log out',
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(
                      context, Routes.login, (_) => false),
                  icon: const Icon(Icons.logout_rounded),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
          sliver: SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: AppColors.rust,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('NEW CIRCLE DROP',
                      style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          letterSpacing: 1.4,
                          fontWeight: FontWeight.w600)),
                  SizedBox(height: 8),
                  Text('Good finds,\nsmaller footprint.',
                      style: TextStyle(
                          color: Colors.white,
                          fontFamily: 'DMSerifDisplay',
                          fontSize: 30,
                          height: 1.05)),
                  SizedBox(height: 10),
                  Text('Fresh pre-loved pieces added by the community.',
                      style: TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
          sliver: SliverToBoxAdapter(
            child: _SearchField(onChanged: onSearch),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 10),
          sliver: SliverToBoxAdapter(
            child: _CategoryRow(
              selected: category,
              onSelected: onCategory,
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: .72,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) => ItemCard(
                item: visibleItems[index],
                isFavourite: favourites.contains(visibleItems[index].name),
                onHeartTap: () =>
                    onFavourite(visibleItems[index].name),
              ),
              childCount: visibleItems.length,
            ),
          ),
        ),
      ],
    );
  }
}

class _BrowseTab extends StatelessWidget {
  final List<Item> visibleItems;
  final String category;
  final String search;
  final Set<String> favourites;
  final ValueChanged<String> onSearch;
  final ValueChanged<String> onCategory;
  final ValueChanged<String> onFavourite;

  const _BrowseTab({
    required this.visibleItems,
    required this.category,
    required this.search,
    required this.favourites,
    required this.onSearch,
    required this.onCategory,
    required this.onFavourite,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 22, 20, 12),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('Browse the circle',
                style: TextStyle(
                    fontFamily: 'DMSerifDisplay', fontSize: 30)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
          child: _SearchField(onChanged: onSearch),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          child: _CategoryRow(selected: category, onSelected: onCategory),
        ),
        Expanded(
          child: visibleItems.isEmpty
              ? const Center(child: Text('No items found'))
              : GridView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: .72,
                  ),
                  itemCount: visibleItems.length,
                  itemBuilder: (_, index) => ItemCard(
                    item: visibleItems[index],
                    isFavourite:
                        favourites.contains(visibleItems[index].name),
                    onHeartTap: () =>
                        onFavourite(visibleItems[index].name),
                  ),
                ),
        ),
      ],
    );
  }
}

class _FavouritesTab extends StatelessWidget {
  final List<Item> items;
  final Set<String> favourites;
  final ValueChanged<String> onFavourite;

  const _FavouritesTab({
    required this.items,
    required this.favourites,
    required this.onFavourite,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 22, 20, 18),
          child: Text('Your favourites',
              style: TextStyle(fontFamily: 'DMSerifDisplay', fontSize: 30)),
        ),
        Expanded(
          child: items.isEmpty
              ? const Center(
                  child: Text('Tap the heart on an item to save it here.'))
              : GridView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: .72,
                  ),
                  itemCount: items.length,
                  itemBuilder: (_, index) => ItemCard(
                    item: items[index],
                    isFavourite: favourites.contains(items[index].name),
                    onHeartTap: () => onFavourite(items[index].name),
                  ),
                ),
        ),
      ],
    );
  }
}

class _ProfileTab extends StatelessWidget {
  const _ProfileTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Your circle',
            style: TextStyle(fontFamily: 'DMSerifDisplay', fontSize: 30)),
        const SizedBox(height: 24),
        const CircleAvatar(
          radius: 42,
          backgroundColor: AppColors.field,
          child: Icon(Icons.person_rounded, size: 42, color: AppColors.rust),
        ),
        const SizedBox(height: 14),
        const Text('Vintage Lover',
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18)),
        const Text('member@thethriftandvint.com',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.muted)),
        const SizedBox(height: 30),
        const _ProfileTile(
            icon: Icons.shopping_bag_outlined,
            title: 'My orders',
            subtitle: '3 recent orders'),
        const _ProfileTile(
            icon: Icons.sell_outlined,
            title: 'My listings',
            subtitle: '2 active listings'),
        const _ProfileTile(
            icon: Icons.settings_outlined,
            title: 'Settings',
            subtitle: 'Account and preferences'),
        const SizedBox(height: 18),
        PrimaryButton(
          label: 'Log out',
          onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context, Routes.login, (_) => false),
        ),
      ],
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _ProfileTile(
      {required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Card(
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
}

class _SearchField extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const _SearchField({required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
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
    );
  }
}

class _CategoryRow extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelected;

  const _CategoryRow({required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          for (final category in categories)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(category),
                selected: selected == category,
                selectedColor: AppColors.orange,
                labelStyle: TextStyle(
                  color: selected == category ? Colors.white : AppColors.text,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => onSelected(category),
              ),
            ),
        ],
      ),
    );
  }
}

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
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Image.asset(
                      item.imagePath,
                      fit: item.imagePath.contains('figma') ||
                              item.imagePath.contains('ragstock') ||
                              item.imagePath.contains('shoeinn')
                          ? BoxFit.contain
                          : BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        color: item.color,
                        alignment: Alignment.center,
                        child: Icon(item.icon,
                            size: 58, color: AppColors.rust),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: IconButton(
                      style: IconButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: .9)),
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
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 13)),
                  const SizedBox(height: 4),
                  Text('${item.condition} · ${item.price}',
                      style: const TextStyle(
                          color: AppColors.rust,
                          fontWeight: FontWeight.w600,
                          fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
