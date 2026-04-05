import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../widgets/top_app_bar.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomTopAppBar(hasNotification: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Alerts', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, letterSpacing: -0.5)),
            const SizedBox(height: 4),
            const Text('Stay updated with real-time medical needs and system status.', style: TextStyle(color: AppTheme.onSurfaceVariant, fontWeight: FontWeight.w500)),
            const SizedBox(height: 24),
            _buildTabs(),
            const SizedBox(height: 24),
            _buildUrgentAlert(),
            const SizedBox(height: 16),
            _buildMatchCard(),
            const SizedBox(height: 16),
            _buildUpcomingEventCard(),
            const SizedBox(height: 16),
            _buildSystemUpdateCard(),
            const SizedBox(height: 16),
            _buildVitalsCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return Row(
      children: [
        _tab('All', true),
        _tab('Emergency', false),
        _tab('System', false),
      ],
    );
  }

  Widget _tab(String label, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? AppTheme.primary : AppTheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isActive ? [BoxShadow(color: AppTheme.primary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 2))] : null,
      ),
      child: Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isActive ? AppTheme.onPrimary : AppTheme.onSurfaceVariant)),
    );
  }

  Widget _buildUrgentAlert() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.errorContainer.withOpacity(0.4),
        borderRadius: BorderRadius.circular(16),
        border: const Border(left: BorderSide(color: AppTheme.error, width: 6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(color: AppTheme.error, shape: BoxShape.circle),
                child: const Icon(Icons.bloodtype, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Text('URGENT REQUEST', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: AppTheme.error, letterSpacing: 1)),
                        SizedBox(width: 8),
                        Text('• 2 mins ago', style: TextStyle(fontSize: 9, color: AppTheme.onSurfaceVariant)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Text('A+ Needed Immediately at City Hospital', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, height: 1.2)),
                    const SizedBox(height: 4),
                    const Text('Emergency surgery in progress. Critical shortage for Patient ID: MED-8821. Response required within 15 minutes.', style: TextStyle(fontSize: 12, color: AppTheme.onSurfaceVariant)),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12)),
              onPressed: () {},
              child: const Text('Respond Now', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildMatchCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.2))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: AppTheme.secondaryContainer, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.person_search, color: AppTheme.onSecondaryContainer)),
              const Text('New Match', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.primary)),
            ],
          ),
          const SizedBox(height: 16),
          const Text('Donor Found for your Request #1245', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          const Text('A verified O- donor has responded to your clinical request in Delhi NCR.', style: TextStyle(fontSize: 12, color: AppTheme.onSurfaceVariant)),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppTheme.outlineVariant), image: const DecorationImage(image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuA6usE4IPCM53FM9tkcBO2akiqURBg1uUl_KQwmAbkWa2-Y7iY4Whzmr2ZjT4XYqmcWKVGl8GfxeyEQwjeJYKF5REosRr2PFSXRjU1wj_cVGtXA2jDTAW98GjQg5GuVkkUTZlefhRfn2XyNWTUITirCw193mcZlZmBqmSxYJsZkj-o54jYAIymLvmrr14_2oyJjws7mxyIuw7ANp8V6QVPqdc8wUrPpn6OmctgGXE2U_bzdCZ3uu6yN_Hh5nmU-5QmAZUJRb6B5MA'), fit: BoxFit.cover)),
              ),
              const SizedBox(width: 8),
              const Text('Dr. Amit Sharma verified match', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppTheme.onSurfaceVariant)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildUpcomingEventCard() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: const DecorationImage(image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuCM0zFC2Lq2Jh97_0g85604Lb2wNzuoKD-WxUUCug6wKwt8NZBVJX3a54RQI8w4wzuLkl3748guiWmg8aZGmbRGDJH95pdCjLzuR2717E1IpQyZ8TeL3W9gEbBDNnNklfM7_hxUmxuWypMU2a8QKY0LFkLq02N5uYvvHMYJaHlxTRoEIoJeHxFtRIGC8srfDEj5HvN97VKDBOf2lgf8DZ9ITrkZ_8IVGTzHkS_rPXOGVR3HQ77XT-b1OmuQP75zVAnhxmO3mUsWgQ'), fit: BoxFit.cover),
      ),
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [AppTheme.primary.withOpacity(0.9), Colors.transparent])),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: AppTheme.tertiary, borderRadius: BorderRadius.circular(4)), child: const Text('EVENT', style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1))),
            const SizedBox(height: 8),
            const Text('Upcoming Blood Drive', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white)),
            const SizedBox(height: 4),
            const Text('National Medical Center • Tomorrow, 09:00 AM', style: TextStyle(fontSize: 12, color: Colors.white70)),
            const SizedBox(height: 12),
            Row(
              children: const [
                Text('Set Reminder', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
                Icon(Icons.arrow_forward, color: Colors.white, size: 16),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSystemUpdateCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppTheme.surfaceContainerLow, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.2))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.green.shade100, shape: BoxShape.circle), child: Icon(Icons.verified, color: Colors.green.shade600)),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Verification Complete', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  Text('1 hour ago', style: TextStyle(fontSize: 9, color: AppTheme.onSurfaceVariant)),
                ],
              )
            ],
          ),
          const SizedBox(height: 12),
          const Text('Your professional credentials have been successfully validated. You can now authorize emergency requests.', style: TextStyle(fontSize: 11, color: AppTheme.onSurfaceVariant, height: 1.5)),
        ],
      ),
    );
  }

  Widget _buildVitalsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppTheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(16), border: const Border(left: BorderSide(color: AppTheme.tertiary, width: 4))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('LIVE NETWORK STATUS', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppTheme.tertiary, letterSpacing: -0.5)),
              const SizedBox(height: 4),
              Row(
                children: [
                  Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle)),
                  const SizedBox(width: 8),
                  const Text('Optimal (4.2m)', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
                ],
              )
            ],
          ),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text('Active', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant)),
                  Text('124', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppTheme.primary)),
                ],
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text('Donors', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant)),
                  Text('1.8k', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppTheme.primary)),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
