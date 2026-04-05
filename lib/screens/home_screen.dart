import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../widgets/top_app_bar.dart';
import 'search_blood_screen.dart';
import 'request_blood_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomTopAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildUrgentRequest(),
            const SizedBox(height: 24),
            _buildWelcomeCard(),
            const SizedBox(height: 24),
            _buildQuickActions(context),
            const SizedBox(height: 24),
            _buildUpcomingEvent(),
            const SizedBox(height: 24),
            _buildLogisticsFeed(),
          ],
        ),
      ),
    );
  }

  Widget _buildUrgentRequest() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.error,
        borderRadius: BorderRadius.circular(16),
        border: const Border(left: BorderSide(color: AppTheme.onErrorContainer, width: 8)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.error.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.bloodtype, color: Colors.white),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Flexible(
                            child: Text(
                              'URGENT REQUEST',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white70, letterSpacing: 1),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                                color: Colors.white, shape: BoxShape.circle),
                          )
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Text('O- Negative Required',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
                      const Text('City General Hospital • 1.2km away',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: Colors.white70)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppTheme.error,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              minimumSize: const Size(0, 36),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Respond', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppTheme.primary, AppTheme.primaryContainer],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome, Dr. Sarah',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white)),
              SizedBox(height: 8),
              Text('Your clinical oversight is helping manage 24 active blood supply chains today.',
                  style: TextStyle(fontSize: 14, color: AppTheme.onPrimaryContainer)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('DAILY SUMMARY',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.outline, letterSpacing: 1)),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('12', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppTheme.primary)),
                      Text('Active Requests', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppTheme.onSurfaceVariant)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: const [
                      Text('14m', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppTheme.tertiary)),
                      Text('Avg. Wait Time', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppTheme.onSurfaceVariant)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(flex: 2, child: Container(height: 8, decoration: const BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.horizontal(left: Radius.circular(4))))),
                  Expanded(flex: 1, child: Container(height: 8, decoration: const BoxDecoration(color: AppTheme.tertiary, borderRadius: BorderRadius.horizontal(right: Radius.circular(4))))),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Quick Actions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _actionCard(context, Icons.person_search, 'Search Blood', const SearchBloodScreen()),
            _actionCard(context, Icons.health_and_safety, 'Request Supply', const RequestBloodScreen()),
            _actionCard(context, Icons.history, 'History', null),
            _actionCard(context, Icons.settings, 'Settings', null),
          ],
        )
      ],
    );
  }

  Widget _actionCard(BuildContext context, IconData icon, String label, Widget? destination) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (destination != null) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => destination));
          } else {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Coming Soon'), duration: Duration(seconds: 1)));
          }
        },
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(icon, color: AppTheme.primary, size: 28),
              const SizedBox(height: 8),
              Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUpcomingEvent() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.secondaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Container(
            height: 120,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              image: DecorationImage(
                image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuAygm3wUYycd60LBAgsskzL7NEK-whd2aYOSm1RG6fcZyLp_JQmwozTZLAxqtDy3eGQyxpIT6ajV_DaDq4CX-0Yzc2PWLKNNUxOsZiuHYOeoafk1llUTZ_YsxF8sVs9OYR2bBsg3_YVcNd3EFlNHPUG4Qk77P3Lfz69-hxMQERnVaAARkhaXsUTU3yZPI6QGqyTsNnyS_7Jzsnxygxt9ErGSyZFrxGj8nDCTT1pvRNDdP2NtOWXWS0Mk8InzD_P5uOtHWENkfYrHg'),
                fit: BoxFit.cover,
              )
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.onSecondaryContainer.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('Upcoming Event', style: TextStyle(color: AppTheme.onSecondaryContainer, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 12),
                const Text('Central Plaza Donation Camp', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.onSecondaryContainer)),
                const SizedBox(height: 12),
                Row(
                  children: const [
                    Icon(Icons.calendar_today, size: 16, color: AppTheme.primary),
                    SizedBox(width: 8),
                    Text('Oct 24, 2023', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                    SizedBox(width: 16),
                    Icon(Icons.location_on, size: 16, color: AppTheme.primary),
                    SizedBox(width: 8),
                    Text('Downtown Hub', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  ],
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: const Text('Register Volunteers', style: TextStyle(fontWeight: FontWeight.bold)),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildLogisticsFeed() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Logistics Feed', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextButton(onPressed: () {}, child: const Text('View Archive', style: TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
        const SizedBox(height: 8),
        _logCard(Icons.check_circle, Colors.green.shade700, Colors.green.shade100, 'AB+ Delivery Confirmed', 'St. Jude Medical Center • 10m ago', '#TRK-9021'),
        const SizedBox(height: 12),
        _logCard(Icons.local_shipping, Colors.blue.shade700, Colors.blue.shade100, 'Emergency Transport Dispatched', 'Route 5 Dispatch Hub • 24m ago', '#TRK-8854'),
      ],
    );
  }

  Widget _logCard(IconData icon, Color iconColor, Color bgColor, String title, String subtitle, String tracking) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                Text(subtitle, style: const TextStyle(color: AppTheme.outline, fontSize: 11)),
              ],
            ),
          ),
          Text(tracking, style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.outline, fontSize: 11)),
        ],
      ),
    );
  }
}
