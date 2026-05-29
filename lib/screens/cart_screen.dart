import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../state/cart_state.dart';
import '../models/product.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final CartState _cartState = CartState();

  @override
  void initState() {
    super.initState();
    _cartState.addListener(_updateState);
  }

  @override
  void dispose() {
    _cartState.removeListener(_updateState);
    super.dispose();
  }

  void _updateState() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // Recommendation products list
    final recommendations = demoProducts.where((p) => !_cartState.items.any((item) => item.product.id == p.id)).take(3).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'MARCO POLO',
          style: AppTypography.headlineMedium(color: const Color(0xFF1E293B)).copyWith(
            fontSize: 18,
            letterSpacing: 4.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: _cartState.items.isEmpty
          ? _buildEmptyState()
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header
                  Text(
                    'Your Shopping Bag',
                    style: AppTypography.headlineMedium(color: AppColors.onSurface).copyWith(
                      fontSize: 26,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${_cartState.totalItemsCount} ITEMS SELECTED',
                    style: AppTypography.labelCaps(color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 24),

                  // Item list & Order Summary layout
                  LayoutBuilder(
                    builder: (context, constraints) {
                      if (constraints.maxWidth > 700) {
                        // Horizontal side-by-side on wide screens
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 7,
                              child: _buildItemsList(),
                            ),
                            const SizedBox(width: 32),
                            Expanded(
                              flex: 5,
                              child: _buildOrderSummaryCard(),
                            ),
                          ],
                        );
                      } else {
                        // Stacked layout on smaller screens
                        return Column(
                          children: [
                            _buildItemsList(),
                            const SizedBox(height: 32),
                            _buildOrderSummaryCard(),
                          ],
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 48),

                  // "Complete Your Look" Recommendations
                  if (recommendations.isNotEmpty) ...[
                    Text(
                      'Complete Your Look',
                      style: AppTypography.headlineMedium(color: AppColors.onSurface).copyWith(
                        fontSize: 22,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 280,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: recommendations.length,
                        itemBuilder: (context, index) {
                          final p = recommendations[index];
                          return Container(
                            width: 160,
                            margin: const EdgeInsets.only(right: 16),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerLowest,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Image.network(
                                    p.imageUrl,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        p.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTypography.labelTiny(color: AppColors.onSurface),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '\$${p.price.toStringAsFixed(0)}',
                                        style: AppTypography.bodyMedium(color: AppColors.primary).copyWith(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.shopping_bag_outlined, size: 64, color: AppColors.outline),
            const SizedBox(height: 24),
            Text(
              'Your shopping bag is empty.',
              style: AppTypography.titleSmall(),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('GO SHOPPING'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemsList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _cartState.items.length,
      itemBuilder: (context, index) {
        final item = _cartState.items[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.surfaceContainerLow),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF3F3D56).withOpacity(0.04),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Product Image
              Container(
                width: 80,
                height: 104,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: NetworkImage(item.product.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              
              // Product details & actions
              Expanded(
                child: SizedBox(
                  height: 104,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.product.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.titleSmall(color: AppColors.onSurface).copyWith(fontSize: 15),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${item.color} / ${item.size}'.toUpperCase(),
                                  style: AppTypography.labelTiny(color: AppColors.secondary).copyWith(fontSize: 10),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () => _cartState.removeItem(item),
                            child: Icon(
                              Icons.close,
                              size: 18,
                              color: Colors.grey[400],
                            ),
                          ),
                        ],
                      ),
                      
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Quantity selector
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerLow,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColors.outlineVariant),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () => _cartState.decrementQuantity(item),
                                  child: const Icon(Icons.remove, size: 14, color: AppColors.onSurface),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  item.quantity.toString().padLeft(2, '0'),
                                  style: AppTypography.labelTiny(color: AppColors.onSurface),
                                ),
                                const SizedBox(width: 12),
                                GestureDetector(
                                  onTap: () => _cartState.incrementQuantity(item),
                                  child: const Icon(Icons.add, size: 14, color: AppColors.onSurface),
                                ),
                              ],
                            ),
                          ),
                          
                          // Item Total Price
                          Text(
                            '\$${(item.product.price * item.quantity).toStringAsFixed(2)}',
                            style: AppTypography.titleSmall(color: AppColors.primary).copyWith(
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOrderSummaryCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Order Summary',
            style: AppTypography.titleSmall(color: AppColors.onSurface),
          ),
          const SizedBox(height: 24),
          
          // Cost Details
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Subtotal', style: AppTypography.bodyMedium()),
              Text(
                '\$${_cartState.subtotal.toStringAsFixed(2)}',
                style: AppTypography.bodyMedium(color: AppColors.onSurface).copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Estimated Shipping', style: AppTypography.bodyMedium()),
              Text(
                _cartState.shippingCost == 0 ? 'Free' : '\$${_cartState.shippingCost.toStringAsFixed(2)}',
                style: AppTypography.bodyMedium(color: AppColors.onSurface).copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Estimated Tax (8%)', style: AppTypography.bodyMedium()),
              Text(
                '\$${_cartState.tax.toStringAsFixed(2)}',
                style: AppTypography.bodyMedium(color: AppColors.onSurface).copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Divider
          Container(height: 1, color: AppColors.outlineVariant),
          const SizedBox(height: 24),
          
          // Total
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: AppTypography.titleSmall(color: AppColors.onSurface),
              ),
              Text(
                '\$${_cartState.total.toStringAsFixed(2)}',
                style: AppTypography.headlineMedium(color: AppColors.primary).copyWith(fontSize: 22),
              ),
            ],
          ),
          const SizedBox(height: 32),
          
          // Actions
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CheckoutScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.secondary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                elevation: 4,
              ),
              child: Text(
                'PROCEED TO CHECKOUT',
                style: AppTypography.labelCaps(color: Colors.white).copyWith(fontSize: 11),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 52,
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.secondary,
                side: const BorderSide(color: AppColors.secondary),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              ),
              child: Text(
                'CONTINUE SHOPPING',
                style: AppTypography.labelCaps(color: AppColors.secondary).copyWith(fontSize: 11),
              ),
            ),
          ),
          const SizedBox(height: 24),
          
          // Security
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.verified_user, color: AppColors.secondary, size: 16),
              const SizedBox(width: 8),
              Text(
                'SECURE CHECKOUT BY MARCO POLO',
                style: AppTypography.labelTiny(color: AppColors.onSecondaryContainer),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
