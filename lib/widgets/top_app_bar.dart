import 'package:flutter/material.dart';
import '../core/theme.dart';

class CustomTopAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool hasNotification;

  const CustomTopAppBar({super.key, this.hasNotification = false});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white.withOpacity(0.8),
      elevation: 0,
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ColorFilter.mode(
            Colors.white.withOpacity(0.1),
            BlendMode.srcOver,
          ),
          child: Container(color: Colors.transparent),
        ),
      ),
      title: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.primaryContainer, width: 2),
              image: const DecorationImage(
                image: NetworkImage(
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuD5hcVNCsLGTjPTIgm_1_EUdKcFwbeS3Rcfg-QR_4ebB4q3NdNrnPt_P3fOkI_jwpaW2GRapP96nmT-QF8mscz-74WZcEwAqlK_rIrfMXcxHYfpbqjgSQwJa1kr6PJ5uIlhRacwOVcVbjlcs4ja9I0yqO3-vId-6yvw5n-5m71fjvPuRkH7axLJRYPNjxliCHLYP9D819_QwGOcBEKW7RzxOsdrRo7CZH2pjCsIerfhF9vzNo-DxCr4hgXIE87zQizpgxEePRcVZg',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Text('Medsathi'),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: hasNotification 
                  ? AppTheme.error.withOpacity(0.1) 
                  : Colors.blue.shade50,
              ),
              child: Icon(
                Icons.settings,
                color: hasNotification ? AppTheme.error : Colors.blue.shade700,
              ),
            ),
          ),
        )
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(64.0);
}
