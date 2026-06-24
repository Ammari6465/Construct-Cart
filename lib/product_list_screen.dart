import 'package:flutter/material.dart';
import 'product_model.dart';
import 'product_card.dart';
import 'cart_page.dart';

class ProductListScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const ProductListScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final TextEditingController searchController = TextEditingController();
  final List<Product> cart = [];

  void _addToCart(Product product) {
    setState(() {
      cart.add(product);
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Construct Cart'),
        actions: [
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CartPage(cart: cart),
                    ),
                  );
                },
              ),
              if (cart.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '${cart.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Material(
              elevation: 4,
              borderRadius: BorderRadius.circular(30),
              child: TextField(
                controller: searchController,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search materials...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Product>>(
              future: _getProducts(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No products found'));
                }

                final allProducts = snapshot.data!;
                final filtered = allProducts.where((p) =>
                  p.name.toLowerCase().contains(searchController.text.toLowerCase()) ||
                  p.category.toLowerCase().contains(searchController.text.toLowerCase())
                ).toList();

                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.72,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    return ProductCard(
                      product: filtered[index],
                      onAddToCart: () => _addToCart(filtered[index]),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<List<Product>> _getProducts() async {
    return [
      // Masonry and Cement Products
      Product(name: 'Portland Cement (Type I)', category: 'Masonry and Cement Products', price: '', productNo: '433PCT194', description: 'Type I Portland Cement, 94 lbs'),
      Product(name: 'Portland Cement (Type II)', category: 'Masonry and Cement Products', price: '', description: ''),
      Product(name: 'Portland Cement (Type III)', category: 'Masonry and Cement Products', price: '', description: ''),
      Product(name: 'Portland Cement (Type V)', category: 'Masonry and Cement Products', price: '', description: ''),
      Product(name: 'Masonry Cement (Type N)', category: 'Masonry and Cement Products', price: '', description: ''),
      Product(name: 'Masonry Cement (Type S)', category: 'Masonry and Cement Products', price: '', description: ''),
      Product(name: 'Masonry Cement (Type M)', category: 'Masonry and Cement Products', price: '', description: ''),
      Product(name: 'Plastic Cement', category: 'Masonry and Cement Products', price: '', description: ''),
      Product(name: 'Hydrated Lime', category: 'Masonry and Cement Products', price: '', description: ''),
      Product(name: 'Rapid Set® Cement', category: 'Masonry and Cement Products', price: '', description: 'High-strength, fast-setting'),
      Product(name: 'Quick-Setting Cement', category: 'Masonry and Cement Products', price: '', description: 'Sets in 10–15 mins'),
      Product(name: 'AMX 500 Mortar (Type S)', category: 'Masonry and Cement Products', price: '', productNo: '433SMSI500PB', description: 'AMX 500 Mortar, 80 lbs'),
      Product(name: 'AMX 500 Mortar (Type M)', category: 'Masonry and Cement Products', price: '', description: ''),
      Product(name: 'AMX 500 Mortar (Type N)', category: 'Masonry and Cement Products', price: '', description: ''),
      Product(name: 'Athletic Field Marker', category: 'Masonry and Cement Products', price: '', description: ''),

      // Concrete Forming & Accessories
      Product(name: 'Forming System: Harris 1500™', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Forming System: Steel-Ply®', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Forming System: Sym-Ply®', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Forming System: Max-A-Form® STS', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Forming System: Flex-Form®', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Formliners', category: 'Concrete Forming & Accessories', price: '', description: 'Architectural concrete forming'),
      Product(name: 'Lumber & Plywood: ACX', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Lumber & Plywood: CDX', category: 'Concrete Forming & Accessories', price: '', productNo: '339CDX3848', description: '3/8” CDX Plywood'),
      Product(name: 'Lumber & Plywood: Pressure Treated', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Lumber & Plywood: Fire Treated', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Column Forms: Round Steel', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Column Forms: Square Steel', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Column Forms: Round Aluminum', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Column Forms: Square Aluminum', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Rebar Accessories: Chairs', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Rebar Accessories: Bolsters', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Rebar Accessories: Ties', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Rebar Accessories: Caps', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Rebar Accessories: Dobies', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Snap Ties & Wedges', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Spacer Wheels', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Control Joints', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Chamfers', category: 'Concrete Forming & Accessories', price: '', description: ''),
      Product(name: 'Nail Stake', category: 'Concrete Forming & Accessories', price: '', productNo: '19858PR', description: '3/4" x 24" Nail Stake'),

      // Admixtures, Mortars & Sealants
      Product(name: 'Concrete Additives', category: 'Admixtures, Mortars & Sealants', price: '', description: ''),
      Product(name: 'Repair Mortars (Structural/Surface)', category: 'Admixtures, Mortars & Sealants', price: '', description: ''),
      Product(name: 'Epoxy Grouts', category: 'Admixtures, Mortars & Sealants', price: '', description: ''),
      Product(name: 'Multi-Purpose Grouts', category: 'Admixtures, Mortars & Sealants', price: '', description: ''),
      Product(name: 'Caulk & Sealants', category: 'Admixtures, Mortars & Sealants', price: '', description: ''),
      Product(name: 'Crack Fillers & Joint Sealers', category: 'Admixtures, Mortars & Sealants', price: '', description: ''),
      Product(name: 'Form Oils', category: 'Admixtures, Mortars & Sealants', price: '', description: ''),
      Product(name: 'Bond Breakers', category: 'Admixtures, Mortars & Sealants', price: '', description: ''),
      Product(name: 'Dayton Superior', category: 'Admixtures, Mortars & Sealants', price: '', description: 'Example Brand'),
      Product(name: 'DAP', category: 'Admixtures, Mortars & Sealants', price: '', description: 'Example Brand'),

      // Environmental & Geosynthetic Solutions
      Product(name: 'Washout Systems', category: 'Environmental & Geosynthetic Solutions', price: '', productNo: '547WASHOUT66', description: '6’ x 6’ x 12” Washout Pan, EPA Compliant'),
      Product(name: 'Vapor Barriers – Stego', category: 'Environmental & Geosynthetic Solutions', price: '', description: ''),
      Product(name: 'Vapor Barriers – Poly America', category: 'Environmental & Geosynthetic Solutions', price: '', description: ''),
      Product(name: 'Geofoam', category: 'Environmental & Geosynthetic Solutions', price: '', description: ''),
      Product(name: 'EPS Insulation', category: 'Environmental & Geosynthetic Solutions', price: '', description: ''),
      Product(name: 'Erosion Control Products', category: 'Environmental & Geosynthetic Solutions', price: '', description: ''),
      Product(name: 'Drainage Composites', category: 'Environmental & Geosynthetic Solutions', price: '', description: ''),

      // Road & Bridge Products
      Product(name: 'Overhang Brackets', category: 'Road & Bridge Products', price: '', description: ''),
      Product(name: 'Deck Hanging Systems', category: 'Road & Bridge Products', price: '', description: ''),
      Product(name: 'Concrete Barriers', category: 'Road & Bridge Products', price: '', description: ''),
      Product(name: 'DOT Mixes', category: 'Road & Bridge Products', price: '', description: ''),
      Product(name: 'Heavy-Duty Shoring Systems', category: 'Road & Bridge Products', price: '', description: ''),
      Product(name: 'C49 Bridge Overhang Brackets', category: 'Road & Bridge Products', price: '', description: 'Adjustable for structural steel'),
    ];
  }
}
