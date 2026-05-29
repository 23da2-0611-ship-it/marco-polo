import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../models/product.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Recent additions (first 3 demo items)
    final wishlistItems = demoProducts.skip(2).take(3).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 100), // nav bar padding
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. Profile Hero Section
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.primary, width: 2),
                        color: AppColors.surfaceContainerLowest,
                      ),
                      child: const ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(50)),
                        child: Image(
                          image: NetworkImage(
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuBnMNIKoMwBwWE_diPmfJLSlHISMITVi_vJn7_8Qm0qD2cS65n_jp-vLPMYWSA-ienSFC7ZgTSv3c0A6vfDGL7-N40lcb-0VRA7qa9o3370Z1C2t2g-f9l_zk0atePO7daZe1Bqn2kA-dIAUgXoJS1_Hl7Md4AgsIEKCQLBVbBJr1VObZQa49lN0xk_muv5Bgmq8mjIGVfoSTdsD0kmr0u3nP9RMzQchXoPmufGBz4vq9Gp65F-o3WFOzJloV4zjLRUjRIueKCVw5w',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(4),
                      child: const Icon(Icons.verified, color: Colors.white, size: 14),
                    ),
                  ],
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Afqa Samrath',
                        style: AppTypography.displayLarge(color: AppColors.primary).copyWith(fontSize: 26),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'MEMBER SINCE APRIL 2026',
                        style: AppTypography.labelTiny(color: AppColors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.secondaryContainer,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'STYLE ENTHUSIAST',
                              style: AppTypography.labelTiny(color: AppColors.onSecondaryContainer).copyWith(fontSize: 8),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'CURATOR',
                              style: AppTypography.labelTiny(color: AppColors.onSurfaceVariant).copyWith(fontSize: 8),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 2. Bento Grid Dashboard
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Samrath Gold Loyalty Card
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF3F3D56).withOpacity(0.08),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'EXCLUSIVE STATUS',
                        style: AppTypography.labelTiny(color: Colors.white.withOpacity(0.8)),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Samrath Gold',
                        style: AppTypography.headlineMedium(color: Colors.white).copyWith(fontSize: 22),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'POINTS BALANCE',
                                style: AppTypography.labelTiny(color: Colors.white.withOpacity(0.7)).copyWith(fontSize: 8),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '12,450 pts',
                                style: AppTypography.headlineMedium(color: Colors.white).copyWith(fontSize: 24),
                              ),
                            ],
                          ),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppColors.secondary,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              elevation: 0,
                            ),
                            child: Text(
                              'REDEEM NOW',
                              style: AppTypography.labelTiny(color: AppColors.secondary),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Active Order Tracker
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.surfaceContainerHigh),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Icon(Icons.local_shipping, color: AppColors.primary, size: 24),
                          Text(
                            'ACTIVE ORDER',
                            style: AppTypography.labelTiny(color: AppColors.onSurfaceVariant),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'In Transit',
                        style: AppTypography.titleSmall(color: AppColors.primary).copyWith(fontSize: 16),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Arriving Wednesday, May 12',
                        style: AppTypography.bodyMedium(color: AppColors.onSurfaceVariant).copyWith(fontSize: 13),
                      ),
                      const SizedBox(height: 16),
                      // Delivery Progress bar
                      Container(
                        height: 4,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(2),
                        ),
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor: 0.75,
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Quick Navigation Grid
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.1,
                  children: [
                    _buildQuickLinkCard(Icons.shopping_bag_outlined, 'My Orders', 'View purchase history and return statuses.'),
                    _buildQuickLinkCard(Icons.favorite_border, 'Wishlist', '24 items saved to your board for inspirations.'),
                    _buildQuickLinkCard(Icons.location_on_outlined, 'Addresses', 'Manage your shipping and billing coordinates.'),
                    _buildQuickLinkCard(Icons.settings_outlined, 'Settings', 'Preferences, notifications, and profiles.'),
                  ],
                ),
              ],
            ),
          ),

          // 3. Featured Wishlist Addition
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Recent Additions',
                  style: AppTypography.headlineMedium(color: AppColors.primary),
                ),
                const SizedBox(height: 16),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.52,
                  ),
                  itemCount: wishlistItems.length + 1,
                  itemBuilder: (context, index) {
                    if (index == wishlistItems.length) {
                      // View all mock card
                      return Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.surfaceContainerHigh, style: BorderStyle.none), // custom dashed replacement
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_circle_outline, color: Colors.grey[400], size: 28),
                            const SizedBox(height: 8),
                            Text(
                              'VIEW ALL',
                              style: AppTypography.labelTiny(color: AppColors.outline),
                            ),
                          ],
                        ),
                      );
                    }
                    final p = wishlistItems[index];
                    return _buildWishlistItemCard(p);
                  },
                ),
              ],
            ),
          ),

          // 4. Logout Zone
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Center(
              child: TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.logout, color: AppColors.error, size: 16),
                label: Text(
                  'LOG OUT FROM ALL DEVICES',
                  style: AppTypography.labelCaps(color: AppColors.error).copyWith(fontSize: 10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickLinkCard(IconData icon, String title, String desc) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.surfaceContainerHigh),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3F3D56).withOpacity(0.04),
            blurRadius: 20,
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(8),
                child: Icon(icon, color: AppColors.secondary, size: 20),
              ),
            ],
          ),
          const Spacer(),
          Text(
            title,
            style: AppTypography.titleSmall().copyWith(fontSize: 14),
          ),
          const SizedBox(height: 2),
          Text(
            desc,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.bodyMedium(color: AppColors.onSurfaceVariant).copyWith(fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _buildWishlistItemCard(Product p) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: NetworkImage(p.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(4),
                  child: const Icon(Icons.favorite, color: AppColors.primary, size: 12),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          p.category.toUpperCase(),
          style: AppTypography.labelTiny(color: AppColors.onSurfaceVariant).copyWith(fontSize: 8),
          maxLines: 1,
        ),
        Text(
          p.name,
          style: AppTypography.titleSmall().copyWith(fontSize: 11),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          '\$${p.price.toStringAsFixed(0)}',
          style: AppTypography.bodyMedium(color: AppColors.primary).copyWith(fontSize: 11, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
