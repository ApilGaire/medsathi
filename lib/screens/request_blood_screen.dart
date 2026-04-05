import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../widgets/top_app_bar.dart';

class RequestBloodScreen extends StatefulWidget {
  const RequestBloodScreen({super.key});

  @override
  State<RequestBloodScreen> createState() => _RequestBloodScreenState();
}

class _RequestBloodScreenState extends State<RequestBloodScreen> {
  double _priorityValue = 0.8;
  String _selectedBlood = 'A+';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomTopAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildBloodGrid(),
            const SizedBox(height: 24),
            _buildPrioritySlider(),
            const SizedBox(height: 24),
            _buildDataInputs(),
            const SizedBox(height: 24),
            _buildDeliveryMap(),
            const SizedBox(height: 24),
            _buildBroadcastButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Request Blood', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: -0.5)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: AppTheme.errorContainer, borderRadius: BorderRadius.circular(12)),
              child: const Text('EMERGENCY BROADCAST', style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: AppTheme.error, letterSpacing: 1)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text('Initiate an urgent broadcast to nearest blood banks and verified donors within a 15km radius.', style: TextStyle(fontSize: 13, color: AppTheme.onSurfaceVariant)),
      ],
    );
  }

  Widget _buildBloodGrid() {
    final types = ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: types.length,
      itemBuilder: (context, index) {
        final type = types[index];
        final isSelected = type == _selectedBlood;
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedBlood = type;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.surfaceContainerLowest : AppTheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12),
              border: isSelected ? Border.all(color: AppTheme.primaryContainer, width: 2) : null,
            ),
            child: Center(
              child: Text(
                type,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.bold,
                  color: isSelected ? AppTheme.primary : AppTheme.onSurface,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPrioritySlider() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('PRIORITY LEVEL', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant, letterSpacing: 1)),
              Text('CRITICAL', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppTheme.error)),
            ],
          ),
          const SizedBox(height: 16),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppTheme.error,
              inactiveTrackColor: AppTheme.surfaceContainerHighest,
              thumbColor: Colors.white,
              trackHeight: 8,
              overlayColor: AppTheme.error.withOpacity(0.2),
            ),
            child: Slider(
              value: _priorityValue,
              onChanged: (val) {
                setState(() {
                  _priorityValue = val;
                });
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('ROUTINE', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppTheme.secondary)),
              Text('URGENT', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppTheme.tertiary)),
              Text('EMERGENCY', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppTheme.error)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildDataInputs() {
    return Row(
      children: [
        Expanded(
          child: _inputField('Units Required', '0.0 ml/units'),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _inputField('Reason for Request', 'e.g. Major Surgery'),
        ),
      ],
    );
  }

  Widget _inputField(String label, String placeholder) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(), style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant, letterSpacing: 1)),
          TextField(
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.blueGrey),
              border: InputBorder.none,
              isDense: true,
              contentPadding: const EdgeInsets.only(top: 8),
            ),
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          )
        ],
      ),
    );
  }

  Widget _buildDeliveryMap() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppTheme.surfaceContainerLow,
        image: const DecorationImage(
          image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuAV9UBbSIklOEnoU3tujkk63vNhGaHvnhPUoJ289c_-N_Pic_e7tjFdVX5XDitzC6NOHTZmJZes9NO2RHtzd_drTs9T-ZemRhgk0Aj9rwmXNkicdNKRN7p0jAkv3tOmAvm5CtoXctVxcL7iTftZihz1WKMpSqESEl79aLWPoh1Rod4pRLu-xM5LmVhTZIQlNTFGZ9AMYy7uM83bOZdyTkrlH-oPHr9IjzWaPFVQZIzucopsRJYNFA5d7pGe7LbqhPBVj6CghV9CnA'),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.location_on, color: AppTheme.primary),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('City General Hospital', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                      Text('North Wing, Emergency Care Unit', style: TextStyle(fontSize: 10, color: AppTheme.onSurfaceVariant)),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildBroadcastButton() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [AppTheme.primary, AppTheme.primaryContainer]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 5))],
      ),
      child: ElevatedButton.icon(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        icon: const Icon(Icons.podcasts, color: Colors.white),
        label: const Text('BROADCAST REQUEST', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white)),
      ),
    );
  }
}
