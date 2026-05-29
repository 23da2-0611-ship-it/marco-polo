import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../state/cart_state.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final CartState _cartState = CartState();
  bool _isExpress = false;
  final _promoController = TextEditingController(text: 'MARCO20');
  
  final _firstNameController = TextEditingController(text: 'Julianne');
  final _lastNameController = TextEditingController(text: 'Moore');
  final _streetController = TextEditingController(text: '124 Elegant Way, Suite 400');
  final _cityController = TextEditingController(text: 'Manhattan');
  final _stateController = TextEditingController(text: 'NY');
  final _zipController = TextEditingController(text: '10001');

  @override
  void initState() {
    super.initState();
    _cartState.addListener(_onCartChanged);
  }

  @override
  void dispose() {
    _cartState.removeListener(_onCartChanged);
    super.dispose();
  }

  void _onCartChanged() {
    setState(() {});
  }

  void _handlePayment() {
    // Show glassmorphic success overlay toast!
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        content: Container(
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock_outline, color: Colors.white, size: 20),
              const SizedBox(width: 12),
              Text(
                'PAYMENT PROCESSED SUCCESSFULLY',
                style: AppTypography.labelTiny(color: Colors.white).copyWith(
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );

    // Empty cart and go back to home!
    Future.delayed(const Duration(seconds: 2), () {
      _cartState.clearCart();
      Navigator.of(context).popUntil((route) => route.isFirst);
    });
  }

  @override
  Widget build(BuildContext context) {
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
          'CHECKOUT',
          style: AppTypography.labelCaps(color: Colors.black87).copyWith(
            fontSize: 12,
            letterSpacing: 2.0,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Stepper Progress indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildStep(1, 'Shipping', true),
                _buildStepDivider(),
                _buildStep(2, 'Payment', false),
                _buildStepDivider(),
                _buildStep(3, 'Review', false),
              ],
            ),
            const SizedBox(height: 32),

            // 2. Responsive Content Columns
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 750) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 7,
                        child: _buildFormsColumn(),
                      ),
                      const SizedBox(width: 32),
                      Expanded(
                        flex: 5,
                        child: _buildSummaryColumn(),
                      ),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildFormsColumn(),
                      const SizedBox(height: 32),
                      _buildSummaryColumn(),
                    ],
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(int number, String label, bool isActive) {
    final color = isActive ? AppColors.primary : AppColors.outline;
    return Row(
      children: [
        Text(
          '0$number'.toUpperCase(),
          style: AppTypography.labelTiny(color: color).copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: AppTypography.titleSmall(color: color).copyWith(fontSize: 13),
        ),
      ],
    );
  }

  Widget _buildStepDivider() {
    return Container(
      width: 24,
      height: 1,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      color: AppColors.surfaceContainerHighest,
    );
  }

  Widget _buildFormsColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Address Card
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.surfaceContainerHigh),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 20,
              ),
            ],
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Shipping Address',
                style: AppTypography.headlineMedium(color: AppColors.secondary).copyWith(fontSize: 20),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField('FIRST NAME', _firstNameController),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField('LAST NAME', _lastNameController),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildTextField('STREET ADDRESS', _streetController),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: _buildTextField('CITY', _cityController),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField('STATE', _stateController),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField('ZIP', _zipController),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Delivery Method Card
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.surfaceContainerHigh),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 20,
              ),
            ],
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Delivery Method',
                style: AppTypography.headlineMedium(color: AppColors.secondary).copyWith(fontSize: 20),
              ),
              const SizedBox(height: 24),
              _buildDeliveryRadioCard(
                title: 'Standard Shipping',
                subtitle: '3-5 Business Days',
                priceLabel: 'Free',
                selected: !_isExpress,
                onTap: () {
                  setState(() {
                    _isExpress = false;
                    _cartState.setExpressShipping(false);
                  });
                },
              ),
              const SizedBox(height: 16),
              _buildDeliveryRadioCard(
                title: 'Express Delivery',
                subtitle: 'Next Day Arrival',
                priceLabel: '\$25.00',
                selected: _isExpress,
                onTap: () {
                  setState(() {
                    _isExpress = true;
                    _cartState.setExpressShipping(true);
                  });
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.labelTiny(color: AppColors.outline),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          style: AppTypography.bodyMedium(color: AppColors.onBackground).copyWith(fontSize: 14),
          decoration: const InputDecoration(
            isDense: true,
            filled: true,
            fillColor: AppColors.surfaceContainerLow,
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.outlineVariant),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDeliveryRadioCard({
    required String title,
    required String subtitle,
    required String priceLabel,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: selected ? AppColors.primary.withOpacity(0.04) : Colors.transparent,
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.surfaceContainerHigh,
            width: selected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Radio<bool>(
              value: true,
              groupValue: selected,
              activeColor: AppColors.primary,
              onChanged: (_) => onTap(),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.titleSmall(color: AppColors.secondary).copyWith(fontSize: 14),
                ),
                Text(
                  subtitle,
                  style: AppTypography.bodyMedium(color: AppColors.outline).copyWith(fontSize: 12),
                ),
              ],
            ),
            const Spacer(),
            Text(
              priceLabel,
              style: AppTypography.titleSmall(color: selected ? AppColors.primary : AppColors.secondary).copyWith(
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Order Summary Card
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.surfaceContainerHigh),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 30,
              ),
            ],
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'ORDER SUMMARY',
                style: AppTypography.labelCaps(color: AppColors.secondary),
              ),
              const SizedBox(height: 24),
              
              // Listed products in summary
              ..._cartState.items.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 72,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(4),
                          image: DecorationImage(
                            image: NetworkImage(item.product.imageUrl),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.product.name,
                              style: AppTypography.bodyMedium(color: AppColors.secondary).copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              '${item.color} / Size ${item.size}'.toUpperCase(),
                              style: AppTypography.labelTiny(color: AppColors.outline),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '\$${item.product.price.toStringAsFixed(0)} x ${item.quantity}',
                              style: AppTypography.bodyMedium(color: AppColors.primary).copyWith(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
              
              const Divider(color: AppColors.surfaceContainerHigh),
              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Subtotal', style: AppTypography.bodyMedium()),
                  Text('\$${_cartState.subtotal.toStringAsFixed(2)}', style: AppTypography.bodyMedium(color: Colors.black87)),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Shipping', style: AppTypography.bodyMedium()),
                  Text('\$${_cartState.shippingCost.toStringAsFixed(2)}', style: AppTypography.bodyMedium(color: Colors.black87)),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Estimated Tax', style: AppTypography.bodyMedium()),
                  Text('\$${_cartState.tax.toStringAsFixed(2)}', style: AppTypography.bodyMedium(color: Colors.black87)),
                ],
              ),
              const SizedBox(height: 16),
              
              const Divider(color: AppColors.surfaceContainerHigh),
              const SizedBox(height: 16),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total', style: AppTypography.titleSmall()),
                  Text(
                    '\$${_cartState.total.toStringAsFixed(2)}',
                    style: AppTypography.headlineMedium(color: AppColors.primary).copyWith(fontSize: 20),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              
              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: _handlePayment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    foregroundColor: Colors.white,
                    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                  ),
                  child: Text(
                    'CONTINUE TO PAYMENT',
                    style: AppTypography.labelCaps(color: Colors.white).copyWith(fontSize: 10, letterSpacing: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.lock, size: 14, color: AppColors.outline),
                  const SizedBox(width: 8),
                  Text(
                    'SECURE ENCRYPTED CHECKOUT',
                    style: AppTypography.labelTiny(color: AppColors.outline),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Promo Code Card
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'PROMO CODE',
                style: AppTypography.labelCaps(color: AppColors.outline),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _promoController,
                      style: AppTypography.bodyMedium(color: Colors.black).copyWith(fontSize: 14),
                      decoration: const InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        border: OutlineInputBorder(borderSide: BorderSide(color: AppColors.outlineVariant)),
                        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: AppColors.primary)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    height: 44,
                    child: OutlinedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('PROMO APPLIED — 20% DISCOUNT')),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.secondary,
                        side: const BorderSide(color: AppColors.secondary),
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                      ),
                      child: Text(
                        'APPLY',
                        style: AppTypography.labelCaps(color: AppColors.secondary),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
