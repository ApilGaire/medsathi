import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../widgets/top_app_bar.dart';

class FindMedicineScreen extends StatelessWidget {
  const FindMedicineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomTopAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            const SizedBox(height: 24),
            _buildUrgentDelivery(),
            const SizedBox(height: 24),
            _buildMapView(),
            const SizedBox(height: 24),
            _buildPharmacyList(),
            const SizedBox(height: 24),
            _buildManufacturerTransparency(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppTheme.primaryContainer,
        icon: const Icon(Icons.add_box, color: Colors.white),
        label: const Text('Submit Inquiry', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(color: AppTheme.surfaceContainerLow, borderRadius: BorderRadius.circular(16)),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search for medication (e.g. Amoxicillin)...',
          hintStyle: const TextStyle(color: Colors.blueGrey, fontSize: 13),
          prefixIcon: const Icon(Icons.person_search, color: AppTheme.outline),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 20),
        ),
      ),
    );
  }

  Widget _buildUrgentDelivery() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5))]),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: AppTheme.primaryContainer, borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.speed, color: Colors.white)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('PRIORITY DELIVERY', style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: AppTheme.tertiary, borderRadius: BorderRadius.circular(12)), child: const Text('URGENT', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold))),
                  ],
                ),
                const SizedBox(height: 4),
                const Text('Rider assigned for Insulin Glargine', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 2),
                const Text('Estimated arrival: 12 mins • Runner: Sarah K.', style: TextStyle(color: Colors.white70, fontSize: 11)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildMapView() {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        image: const DecorationImage(image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuCKQ0quffoA4Us3tbOIzBuCENS6LVh3R7t9WhmCqOh-Sk1M1ioJm5KFB-F2EismQ4ex1LJkbWUIH7Wd3r88hza6Kw7Gazwh13VtlRbcijuGRkCnjFtJ3FmlJtOzGQGSRBYrF7Y0i7oTj8Fvea0QGevbfVpafcUl-OdyFsIJV8Vkb0-MQm_jMOAlsgOellD3u_0QmVqB-ap1BrGl-RZvA-teVPms4cDMrbjTs88gGBYJq8EKBSd1LmuXDF5g43djxlhybGkt-ATmfw'), fit: BoxFit.cover),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white.withOpacity(0.2))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('INVENTORY HEATMAP', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant, letterSpacing: 1)),
                  const SizedBox(height: 8),
                  Row(children: [Expanded(child: Container(height: 6, width: 60, decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(4)))), const SizedBox(width: 8), const Text('HIGH STOCK', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold))]),
                  const SizedBox(height: 8),
                  Row(children: [Expanded(child: Container(height: 6, width: 30, decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(4)))), const SizedBox(width: 8), const Text('SCARCE', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold))]),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPharmacyList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('Nearby Availability', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Filter', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.primary, decoration: TextDecoration.underline)),
          ],
        ),
        const SizedBox(height: 16),
        _pharmacyCard('City Care Pharmacy', '0.8 miles away • Open 24/7', 'IN STOCK', Colors.green, 24.50, true),
        const SizedBox(height: 12),
        _pharmacyCard('Apex Med Systems', '1.2 miles away • Closes 9PM', 'RARELY AVAILABLE', Colors.orange, 28.00, true),
        const SizedBox(height: 12),
        _pharmacyCard('Metro Health Hub', '2.5 miles away • Open Now', 'OUT OF STOCK', Colors.red, 0.0, false),
      ],
    );
  }

  Widget _pharmacyCard(String name, String sub, String status, Color statusColor, double price, bool available) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppTheme.surfaceContainerLowest, borderRadius: BorderRadius.circular(12), border: Border(bottom: BorderSide(color: available ? AppTheme.primaryContainer : AppTheme.surfaceContainerHigh, width: 2))),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: available ? AppTheme.onSurface : AppTheme.outline)),
                  Text(sub, style: const TextStyle(fontSize: 11, color: AppTheme.onSurfaceVariant)),
                ],
              ),
              Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(4)), child: Text(status, style: TextStyle(color: statusColor, fontSize: 9, fontWeight: FontWeight.bold))),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(available ? '\$${price.toStringAsFixed(2)}' : 'N/A', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: available ? AppTheme.primary : AppTheme.outlineVariant)),
              ElevatedButton(
                onPressed: available ? () {} : null,
                style: ElevatedButton.styleFrom(backgroundColor: available ? AppTheme.primary : AppTheme.surfaceContainerHighest, foregroundColor: available ? Colors.white : AppTheme.outlineVariant, padding: const EdgeInsets.symmetric(horizontal: 20), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                child: Text(available ? 'Select' : 'Notify Me', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildManufacturerTransparency() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.surfaceContainerHigh)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Manufacturer Transparency', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _transparencyRow(Icons.factory, Colors.blue, 'Global Supply Status', 'Stable Supply'),
          const SizedBox(height: 12),
          _transparencyRow(Icons.local_shipping, Colors.orange, 'Next Shipment', 'Tuesday, 9:00 AM'),
          const SizedBox(height: 12),
          _transparencyRow(Icons.verified, Colors.green, 'Authenticity Track', 'Blockchain Verified'),
        ],
      ),
    );
  }

  Widget _transparencyRow(IconData icon, MaterialColor color, String title, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppTheme.surfaceContainerLow, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.1))),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: color.shade100, shape: BoxShape.circle), child: Icon(icon, color: color.shade700, size: 20)),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant)),
              Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }
}
