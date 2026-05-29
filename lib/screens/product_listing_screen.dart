import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../models/product.dart';
import 'product_details_screen.dart';

class ProductListingScreen extends StatefulWidget {
  const ProductListingScreen({super.key});

  @override
  State<ProductListingScreen> createState() => _ProductListingScreenState();
}

class _ProductListingScreenState extends State<ProductListingScreen> {
  String _selectedCategory = 'All Styles';
  String _sortBy = 'Recommended';
  final List<Product> _allProducts = demoProducts;
  List<Product> _displayedProducts = [];

  final List<String> _categories = [
    'All Styles',
    'Outerwear',
    'Knitwear',
    'Bottoms',
    'Accessories',
    'Footwear'
  ];

  final Set<String> _wishlistedIds = {};

  @override
  void initState() {
    super.initState();
    _filterAndSortProducts();
  }

  void _filterAndSortProducts() {
    List<Product> filtered = _allProducts;
    
    // Category filter
    if (_selectedCategory != 'All Styles') {
      filtered = _allProducts.where((p) => p.category.toLowerCase() == _selectedCategory.toLowerCase()).toList();
    }

    // Sorting
    if (_sortBy == 'Price: Low to High') {
      filtered.sort((a, b) => a.price.compareTo(b.price));
    } else if (_sortBy == 'Price: High to Low') {
      filtered.sort((a, b) => b.price.compareTo(a.price));
    } else {
      // 'Recommended' - restore natural demo order
      filtered = List.from(filtered);
    }

    setState(() {
      _displayedProducts = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100), // Space for nav bar
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Hero Title Header
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Summer Collection',
                      style: AppTypography.displayLarge(color: AppColors.onBackground).copyWith(
                        fontSize: 34,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Discover our curated selection of seasonal essentials, blending modern aesthetics with timeless craftsmanship for the discerning individual.',
                      style: AppTypography.bodyMedium(color: AppColors.tertiary).copyWith(
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              // 2. Horizontal Filters Bar
              SizedBox(
                height: 48,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    final cat = _categories[index];
                    final bool isSelected = _selectedCategory == cat;
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedCategory = cat;
                            _filterAndSortProducts();
                          });
                        },
                        child: Chip(
                          label: Text(
                            cat,
                            style: AppTypography.labelTiny(
                              color: isSelected ? Colors.white : AppColors.onSurfaceVariant,
                            ),
                          ),
                          backgroundColor: isSelected
                              ? AppColors.onSecondaryFixedVariant
                              : AppColors.surfaceContainerLow,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: isSelected
                                  ? Colors.transparent
                                  : AppColors.outlineVariant.withOpacity(0.3),
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),

              // 3. Sorting Row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'SORT BY: ',
                      style: AppTypography.labelTiny(color: AppColors.tertiary),
                    ),
                    DropdownButton<String>(
                      value: _sortBy,
                      underline: const SizedBox(),
                      icon: const Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.black87),
                      style: AppTypography.bodyMedium(color: AppColors.onBackground).copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                      items: <String>['Recommended', 'Price: Low to High', 'Price: High to Low']
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            _sortBy = newValue;
                            _filterAndSortProducts();
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 4. Product Catalog Grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 24,
                    childAspectRatio: 0.54,
                  ),
                  itemCount: _displayedProducts.length,
                  itemBuilder: (context, index) {
                    final product = _displayedProducts[index];
                    final isWishlisted = _wishlistedIds.contains(product.id);
                    return _buildProductCard(product, isWishlisted);
                  },
                ),
              ),
              
              // 5. Load More Button
              if (_displayedProducts.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                  child: Center(
                    child: SizedBox(
                      height: 52,
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.secondary,
                          foregroundColor: Colors.white,
                          side: BorderSide.none,
                          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                        ),
                        child: Text(
                          'LOAD MORE DISCOVERIES',
                          style: AppTypography.labelCaps(color: Colors.white).copyWith(
                            letterSpacing: 2.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductCard(Product product, bool isWishlisted) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsScreen(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF3F3D56).withOpacity(0.06),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image Stack
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.network(
                      product.imageUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Badges
                  if (product.badge != null)
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryFixedDim,
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: Text(
                          product.badge!.toUpperCase(),
                          style: AppTypography.labelTiny(color: AppColors.onPrimaryFixed).copyWith(fontSize: 8),
                        ),
                      ),
                    ),
                  // Favorite toggle
                  Positioned(
                    top: 10,
                    right: 10,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          if (isWishlisted) {
                            _wishlistedIds.remove(product.id);
                          } else {
                            _wishlistedIds.add(product.id);
                          }
                        });
                      },
                      child: Container(
                        height: 34,
                        width: 34,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isWishlisted ? Icons.favorite : Icons.favorite_border,
                          size: 18,
                          color: isWishlisted ? AppColors.primary : AppColors.secondary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Details Area
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.titleSmall(color: AppColors.onBackground).copyWith(
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    product.colorName,
                    style: AppTypography.bodyMedium(color: AppColors.tertiary).copyWith(
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            '\$${product.price.toStringAsFixed(0)}',
                            style: AppTypography.titleSmall(color: Colors.black).copyWith(
                              fontSize: 14,
                            ),
                          ),
                          if (product.originalPrice != null) ...[
                            const SizedBox(width: 4),
                            Text(
                              '\$${product.originalPrice!.toStringAsFixed(0)}',
                              style: AppTypography.bodyMedium(color: AppColors.outline).copyWith(
                                decoration: TextDecoration.lineThrough,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ],
                      ),
                      // Swatches
                      Row(
                        children: product.colorHexes.map((hexStr) {
                          final color = Color(int.parse(hexStr.replaceFirst('#', '0xFF')));
                          return Container(
                            margin: const EdgeInsets.only(left: 4),
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
