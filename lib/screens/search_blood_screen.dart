import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../widgets/top_app_bar.dart';

class SearchBloodScreen extends StatelessWidget {
  const SearchBloodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomTopAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Find Blood Donors', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, letterSpacing: -0.5)),
            const SizedBox(height: 4),
            const Text('Real-time matching for critical care support.', style: TextStyle(color: AppTheme.onSurfaceVariant, fontWeight: FontWeight.w500)),
            const SizedBox(height: 24),
            const Text('SELECT BLOOD TYPE', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant, letterSpacing: 1)),
            const SizedBox(height: 12),
            _buildBloodTypeSelector(),
            const SizedBox(height: 24),
            _buildViewControls(),
            const SizedBox(height: 16),
            _buildDonorList(),
            const SizedBox(height: 24),
            _buildMapSnippet(),
          ],
        ),
      ),
    );
  }

  Widget _buildBloodTypeSelector() {
    final types = ['O-', 'A+', 'B+', 'AB+', 'O+', 'A-', 'B-'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: types.map((type) {
          final isActive = type == 'O-';
          return Container(
            margin: const EdgeInsets.only(right: 12),
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: isActive ? AppTheme.primary : AppTheme.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(12),
              border: isActive ? null : Border.all(color: AppTheme.outlineVariant.withOpacity(0.3)),
              boxShadow: isActive ? [BoxShadow(color: AppTheme.primary.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 4))] : null,
            ),
            child: Center(
              child: Text(
                type,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: isActive ? FontWeight.w800 : FontWeight.bold,
                  color: isActive ? AppTheme.onPrimary : AppTheme.onSurface,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildViewControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Nearby Matches', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                child: const Text('List View', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.primary)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: const Text('Map View', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant)),
              )
            ],
          ),
        )
      ],
    );
  }

  Widget _buildDonorList() {
    return Column(
      children: [
        _donorCard('Marcus Chen', '2.4 km away', 'O Negative', '12 Oct 2023 (Eligible)', AppTheme.primary),
        const SizedBox(height: 12),
        _donorCard('Sarah Jenkins', '3.8 km away', 'O Negative', '05 Jan 2024 (Eligible)', AppTheme.tertiaryContainer.withOpacity(0.3)),
        const SizedBox(height: 12),
        _donorCard('Amina Al-Farsi', '5.2 km away', 'O Negative', '18 Nov 2023 (Eligible)', AppTheme.tertiaryContainer.withOpacity(0.3)),
      ],
    );
  }

  Widget _donorCard(String name, String distance, String bloodGroup, String lastDonation, Color borderColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border(left: BorderSide(color: borderColor, width: 4)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 14, color: AppTheme.primary),
                      const SizedBox(width: 4),
                      Text(distance, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.primary)),
                    ],
                  )
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(color: AppTheme.secondaryContainer, borderRadius: BorderRadius.circular(16)),
                child: Text(bloodGroup, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.onSecondaryContainer)),
              )
            ],
          ),
          const SizedBox(height: 16),
          const Text('LAST DONATION', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant, letterSpacing: 1)),
          const SizedBox(height: 4),
          Text(lastDonation, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: AppTheme.onPrimary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text('Contact', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppTheme.outlineVariant),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: IconButton(
                  icon: const Icon(Icons.share, color: AppTheme.onSurfaceVariant, size: 20),
                  onPressed: () {},
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildMapSnippet() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Coverage Area', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Container(
          height: 250,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: const DecorationImage(
              image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuB2QmUV5wjV2JChfwiDnWGUC7oud8lPN4sNjK5ZFxq9D20ichUedZxze_CTT1BuakcoalXYSTPtb-Cdn7ZzDikJhTHZo7O5w7uxHItU3Q3d8TFlXZBmS690PXUZxXX4lsB-DPzsGikNWZpm3KR-yrWrTUXgEu9h4hUkSIYytSE6mhRtiXGAsOJAaX-cTSCLIcQUcFJ3r1jkuuW0vJwWTZazhdAsksY1p5w-jiMOl7yL_fpa91vUcW_hga6OSB4wZcw-yCue3m_P4Q'),
              fit: BoxFit.cover,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: 16,
                left: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('DONOR DENSITY', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: AppTheme.onSurfaceVariant, letterSpacing: 1)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle)),
                          const SizedBox(width: 6),
                          const Text('12 High Priority', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                        ],
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.errorContainer.withOpacity(0.4),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.error.withOpacity(0.1)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.error, color: AppTheme.error),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                     Text('Critical Shortage Alert', style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.onErrorContainer, fontSize: 13)),
                     SizedBox(height: 4),
                     Text('Local hospitals reporting low O- stocks. Active broadcasts sent to all nearby eligible donors.', style: TextStyle(fontSize: 11, color: AppTheme.onErrorContainer)),
                  ],
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
