import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../models/product.dart';
import '../state/cart_state.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  late String _selectedSize;
  late String _selectedColor;

  @override
  void initState() {
    super.initState();
    _selectedSize = widget.product.sizes.first;
    _selectedColor = widget.product.colorName;
  }

  void _handleAddToCart() {
    CartState().addProduct(
      widget.product,
      size: _selectedSize,
      color: _selectedColor,
    );

    // Show a premium glassmorphic toast/overlay!
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        content: Container(
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle_outline, color: Colors.white, size: 20),
              const SizedBox(width: 12),
              Text(
                'SECURE BAG INITIATED — ITEM ADDED',
                style: AppTypography.labelTiny(color: Colors.white).copyWith(
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Complete the Look list (excludes current item)
    final completeLook = demoProducts.where((p) => p.id != widget.product.id).take(4).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white.withOpacity(0.8),
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.product.name.toUpperCase(),
          style: AppTypography.labelCaps(color: Colors.black87).copyWith(
            fontSize: 12,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Editorial Hero Image
            Stack(
              children: [
                SizedBox(
                  height: 520,
                  width: double.infinity,
                  child: Image.network(
                    widget.product.imageUrl,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),
                if (widget.product.badge != null)
                  Positioned(
                    top: 24,
                    right: 24,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      child: Text(
                        widget.product.badge!.toUpperCase(),
                        style: AppTypography.labelTiny(color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),

            // 2. Product Specs Section
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    widget.product.category.toUpperCase(),
                    style: AppTypography.labelCaps(color: AppColors.primary),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.product.name,
                    style: AppTypography.displayLarge(color: AppColors.onSurface).copyWith(
                      fontSize: 28,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '\$${widget.product.price.toStringAsFixed(2)}',
                        style: AppTypography.headlineMedium(color: AppColors.onSurfaceVariant),
                      ),
                      if (widget.product.originalPrice != null) ...[
                        const SizedBox(width: 12),
                        Text(
                          '\$${widget.product.originalPrice!.toStringAsFixed(2)}',
                          style: AppTypography.bodyMedium(color: AppColors.outline).copyWith(
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Selection: Color
                  Text(
                    'COLOR: $_selectedColor'.toUpperCase(),
                    style: AppTypography.labelCaps(color: AppColors.onSurface),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: widget.product.colorHexes.map((hexStr) {
                      final color = Color(int.parse(hexStr.replaceFirst('#', '0xFF')));
                      final bool isSelected = _selectedColor == widget.product.colorName; // simplifying for mock
                      
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedColor = widget.product.colorName;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected ? AppColors.primary : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 32),

                  // Selection: Size
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'SELECT SIZE',
                        style: AppTypography.labelCaps(color: AppColors.onSurface),
                      ),
                      Text(
                        'SIZE GUIDE',
                        style: AppTypography.labelTiny(color: AppColors.primary).copyWith(
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    children: widget.product.sizes.map((size) {
                      final bool isSelected = _selectedSize == size;
                      return ChoiceChip(
                        label: Text(
                          size,
                          style: AppTypography.labelTiny(
                            color: isSelected ? Colors.white : AppColors.onSurface,
                          ),
                        ),
                        selected: isSelected,
                        selectedColor: AppColors.secondary,
                        backgroundColor: Colors.white,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                          side: BorderSide(color: AppColors.outlineVariant),
                        ),
                        onSelected: (selected) {
                          if (selected) {
                            setState(() {
                              _selectedSize = size;
                            });
                          }
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 40),

                  // Add to Cart Action
                  SizedBox(
                    height: 58,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _handleAddToCart,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF3F3D56),
                        foregroundColor: Colors.white,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                        elevation: 6,
                      ),
                      child: Text(
                        'ADD TO CART',
                        style: AppTypography.labelCaps(color: Colors.white).copyWith(
                          letterSpacing: 2.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Product Editorial Description
                  Container(
                    padding: const EdgeInsets.only(top: 24),
                    decoration: const BoxDecoration(
                      border: Border(
                        top: BorderSide(color: AppColors.surfaceContainerHigh, width: 1),
                      ),
                    ),
                    child: Text(
                      widget.product.description,
                      style: AppTypography.bodyMedium(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Bullet lists
                  Column(
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.check_circle, size: 16, color: AppColors.primary),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Sustainable ethically sourced cashmere threads',
                              style: AppTypography.bodyMedium().copyWith(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.check_circle, size: 16, color: AppColors.primary),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Premium hand-finished seams & tailored fit',
                              style: AppTypography.bodyMedium().copyWith(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 3. Complete the Look Slider
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CURATED STYLING',
                        style: AppTypography.labelCaps(color: AppColors.primary),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Complete the Look',
                        style: AppTypography.headlineMedium(color: const Color(0xFF0F172A)),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 360,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    itemCount: completeLook.length,
                    itemBuilder: (context, index) {
                      final p = completeLook[index];
                      return Container(
                        width: 180,
                        margin: const EdgeInsets.only(right: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 220,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                image: DecorationImage(
                                  image: NetworkImage(p.imageUrl),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              p.category.toUpperCase(),
                              style: AppTypography.labelTiny(color: AppColors.outline),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              p.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.titleSmall().copyWith(fontSize: 14),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '\$${p.price.toStringAsFixed(0)}',
                              style: AppTypography.bodyMedium().copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            // 4. Trust Badges
            Container(
              color: AppColors.surfaceContainerLow,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.verified, color: AppColors.primary, size: 28),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('LIFETIME QUALITY', style: AppTypography.titleSmall()),
                            const SizedBox(height: 4),
                            Text(
                              'Constructed with high-grade materials meant to last decades, not seasons.',
                              style: AppTypography.bodyMedium().copyWith(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.eco, color: AppColors.primary, size: 28),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('ETHICALLY MADE', style: AppTypography.titleSmall()),
                            const SizedBox(height: 4),
                            Text(
                              'Proudly produced in small batches by local artisan communities.',
                              style: AppTypography.bodyMedium().copyWith(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.local_shipping, color: AppColors.primary, size: 28),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('CARBON NEUTRAL', style: AppTypography.titleSmall()),
                            const SizedBox(height: 4),
                            Text(
                              'Global carbon-neutral shipping on every single order.',
                              style: AppTypography.bodyMedium().copyWith(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
