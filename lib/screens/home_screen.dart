import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../models/product.dart';
import 'product_details_screen.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onExploreNow;
  
  const HomeScreen({super.key, required this.onExploreNow});

  @override
  Widget build(BuildContext context) {
    // Curated arrivals items
    final curatedArrivals = demoProducts.take(4).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 100), // padding for bottom navigation
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. Hero Section
          Stack(
            children: [
              Container(
                height: 520,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://lh3.googleusercontent.com/aida-public/AB6AXuDrtZ1YvOZENtCb1LywzGE41GsIi4_U29gBMwtiDeOKZKl5aWaemdUCiCtyoQuz--lpZAes0VhZ-01ng4fATG043Wju_jQYP5ZtczemlIJHnhrOez3u59asLVtqBTKaU3nvXjMupVxSwzVvEWQ2xnaEALb_yLmE8z_Ao57I3_RJwUXZuuq8OYdKSvUIjMuTOy4LiUMXJMmnv6szq06OcxxH9REsXc3fVnhul6h_Io1DnYZiXUe_SIRXITB_s2bkJb94LXxH4Sm4EPg',
                    ),
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        AppColors.onSecondaryFixed.withOpacity(0.55),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 48,
                left: 24,
                right: 24,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SPRING SUMMER 2024',
                      style: AppTypography.labelCaps(color: AppColors.surfaceContainerLowest).copyWith(
                        letterSpacing: 2.0,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'The Ethereal Collection',
                      style: AppTypography.displayLarge(color: AppColors.surfaceContainerLowest).copyWith(
                        fontSize: 32,
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        onPressed: onExploreNow,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.secondary,
                          foregroundColor: AppColors.surfaceContainerLowest,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                        ),
                        child: Text(
                          'EXPLORE NOW',
                          style: AppTypography.labelCaps(color: AppColors.surfaceContainerLowest).copyWith(
                            letterSpacing: 2.0,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // 2. Category Bento Grid
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 16),
                Text(
                  'DISCOVER CATEGORIES',
                  style: AppTypography.labelCaps(color: AppColors.primary).copyWith(
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                
                // Bento grid layout (Women large left, Men & Accessories stacked right)
                LayoutBuilder(
                  builder: (context, constraints) {
                    final double gridHeight = constraints.maxWidth > 600 ? 500 : 700;
                    
                    if (constraints.maxWidth > 600) {
                      // Desktop/Tablet horizontal Bento
                      return SizedBox(
                        height: gridHeight,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              flex: 7,
                              child: _buildBentoCard(
                                title: 'Women',
                                imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBpF7PD4g-gWv_S2RikEugdWdWf47z250oZRfITzTx1YjYclE1rvt5dnfjJHHzS9n8PpsPch090VaMblYeD35EFZwarnbYwN8WE0LZN-6wMXXrV_ICzbfI74UX6KkyostQdO3JgvDCFLn6G_kxWbNbn0RQHaW0D-S9AibmXBtZqvpr8GL0X066kwgK1XagMhfuTZruPJt-ev9BZhQ3yNWiiuIKSDXdPQBP8DnF4lBEWI8bZU4jxSWQLnNMBh49Vc7MY7e_6DbhX8Ng',
                                subtitle: 'Shop Collection',
                                onTap: onExploreNow,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              flex: 5,
                              child: Column(
                                children: [
                                  Expanded(
                                    child: _buildBentoCard(
                                      title: 'Men',
                                      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBTSXW8EPxnQTKormLgl-iwfG4rZXI4Er1iRyqzSqKeUx0vgLAPiSUiWWC_bw8hjiOdckl06Lzos4OvtPrCnABBWtocCWLouBwia-xW8YeprFokjNH7PIiN5_rn0EK-dGuGxjQspFtnCgKHA2jarA008LGH334UwFEN4O-ifC0n81vEhCFPuenMiMaIOaAx2wUXzfJNauGO5sU7qL3n8X75uXE2RU-lHx6vFf6pIN9YxOHC5CEts1b7OWf2AbRMUycTacm3210GSC4',
                                      subtitle: 'Shop Collection',
                                      onTap: onExploreNow,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Expanded(
                                    child: _buildBentoCard(
                                      title: 'Accessories',
                                      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAEJAn_a9hUEGT5vRwNjIgGmL2Y-5DDOLhx_tIIJafw9kvdgcs3ywxY08v4WY6wxHkC8gO5w8ZVljxYns54noBX7VOfdCf9ZPdgJO-PWsjFimjPVxrW8peFtlk8TSisTdTXulXhD9L9hupqwVGEhLDscoQ3D55CWz0o0dM5FtlYgEiO3F_dbuk2SRAVgCOr6gPw2b79q0o1130TZr6DRawrLn4Loz5R3tTx17uR8WgZq2Aba2tG3Do-T47A0FvCYu_F9P77p7Fg2QM',
                                      subtitle: 'Discover More',
                                      onTap: onExploreNow,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    } else {
                      // Mobile stacked Bento
                      return Column(
                        children: [
                          SizedBox(
                            height: 320,
                            child: _buildBentoCard(
                              title: 'Women',
                              imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBpF7PD4g-gWv_S2RikEugdWdWf47z250oZRfITzTx1YjYclE1rvt5dnfjJHHzS9n8PpsPch090VaMblYeD35EFZwarnbYwN8WE0LZN-6wMXXrV_ICzbfI74UX6KkyostQdO3JgvDCFLn6G_kxWbNbn0RQHaW0D-S9AibmXBtZqvpr8GL0X066kwgK1XagMhfuTZruPJt-ev9BZhQ3yNWiiuIKSDXdPQBP8DnF4lBEWI8bZU4jxSWQLnNMBh49Vc7MY7e_6DbhX8Ng',
                              subtitle: 'Shop Collection',
                              onTap: onExploreNow,
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            height: 200,
                            child: _buildBentoCard(
                              title: 'Men',
                              imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBTSXW8EPxnQTKormLgl-iwfG4rZXI4Er1iRyqzSqKeUx0vgLAPiSUiWWC_bw8hjiOdckl06Lzos4OvtPrCnABBWtocCWLouBwia-xW8YeprFokjNH7PIiN5_rn0EK-dGuGxjQspFtnCgKHA2jarA008LGH334UwFEN4O-ifC0n81vEhCFPuenMiMaIOaAx2wUXzfJNauGO5sU7qL3n8X75uXE2RU-lHx6vFf6pIN9YxOHC5CEts1b7OWf2AbRMUycTacm3210GSC4',
                              subtitle: 'Shop Collection',
                              onTap: onExploreNow,
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            height: 200,
                            child: _buildBentoCard(
                              title: 'Accessories',
                              imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAEJAn_a9hUEGT5vRwNjIgGmL2Y-5DDOLhx_tIIJafw9kvdgcs3ywxY08v4WY6wxHkC8gO5w8ZVljxYns54noBX7VOfdCf9ZPdgJO-PWsjFimjPVxrW8peFtlk8TSisTdTXulXhD9L9hupqwVGEhLDscoQ3D55CWz0o0dM5FtlYgEiO3F_dbuk2SRAVgCOr6gPw2b79q0o1130TZr6DRawrLn4Loz5R3tTx17uR8WgZq2Aba2tG3Do-T47A0FvCYu_F9P77p7Fg2QM',
                              subtitle: 'Discover More',
                              onTap: onExploreNow,
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),
              ],
            ),
          ),

          // 3. Featured Arrivals
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CURATED FOR YOU',
                          style: AppTypography.labelCaps(color: AppColors.primary),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Latest Arrivals',
                          style: AppTypography.headlineMedium(color: const Color(0xFF0F172A)),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: onExploreNow,
                      child: Text(
                        'View All',
                        style: AppTypography.labelCaps(color: AppColors.secondary).copyWith(
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // Product Horizontal Scroller
              SizedBox(
                height: 480,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  itemCount: curatedArrivals.length,
                  itemBuilder: (context, index) {
                    final product = curatedArrivals[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: _buildProductCard(context, product),
                    );
                  },
                ),
              ),
            ],
          ),

          // 4. Style Quote/Editorial
          Container(
            color: AppColors.surfaceContainerLow,
            padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
            child: Column(
              children: [
                const Icon(
                  Icons.format_quote,
                  color: AppColors.primaryContainer,
                  size: 48,
                ),
                const SizedBox(height: 24),
                Text(
                  '"Style is a way to say who you are without having to speak."',
                  textAlign: TextAlign.center,
                  style: AppTypography.headlineMedium(color: AppColors.onSurface).copyWith(
                    fontSize: 26,
                    fontStyle: FontStyle.italic,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  'THE MARCO POLO PHILOSOPHY',
                  style: AppTypography.labelCaps(color: AppColors.tertiary).copyWith(
                    letterSpacing: 2.0,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBentoCard({
    required String title,
    required String imageUrl,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF3F3D56).withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.15),
              ),
            ),
            Positioned(
              bottom: 24,
              left: 24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.headlineMedium(color: Colors.white).copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: Colors.white, width: 1)),
                    ),
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Text(
                      subtitle.toUpperCase(),
                      style: AppTypography.labelTiny(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Product product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsScreen(product: product),
          ),
        );
      },
      child: SizedBox(
        width: 280,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Stack
            Container(
              height: 340,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(4),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF3F3D56).withOpacity(0.04),
                    blurRadius: 30,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.network(
                      product.imageUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Badge tag
                  if (product.badge != null)
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryFixedDim,
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: Text(
                          product.badge!.toUpperCase(),
                          style: AppTypography.labelTiny(color: AppColors.onPrimaryFixed).copyWith(
                            fontSize: 9,
                          ),
                        ),
                      ),
                    ),
                  // Add to Cart floating bottom layer
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      color: AppColors.secondary.withOpacity(0.9),
                      alignment: Alignment.center,
                      child: Text(
                        'ADD TO CART',
                        style: AppTypography.labelCaps(color: Colors.white).copyWith(
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Details
            Text(
              product.category.toUpperCase(),
              style: AppTypography.labelTiny(color: AppColors.tertiary),
            ),
            const SizedBox(height: 4),
            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.titleSmall(color: AppColors.onBackground),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  '\$${product.price.toStringAsFixed(0)}',
                  style: AppTypography.bodyMedium(color: AppColors.secondary).copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (product.originalPrice != null) ...[
                  const SizedBox(width: 8),
                  Text(
                    '\$${product.originalPrice!.toStringAsFixed(0)}',
                    style: AppTypography.bodyMedium(color: AppColors.outline).copyWith(
                      decoration: TextDecoration.lineThrough,
                      fontSize: 14,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
