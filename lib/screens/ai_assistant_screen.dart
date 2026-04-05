import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../widgets/top_app_bar.dart';

class AiAssistantScreen extends StatelessWidget {
  const AiAssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomTopAppBar(),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 140),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildGreeting(),
                const SizedBox(height: 32),
                _buildUserMessage('Side effects of Metformin'),
                const SizedBox(height: 16),
                _buildBotMessage('Clinical Brief', 'Common side effects of Metformin include gastrointestinal issues like nausea, diarrhea, and stomach pain...'),
                const SizedBox(height: 16),
                _buildUserMessage('Dosage for Paracetamol (500mg) for an adult'),
                const SizedBox(height: 16),
                _buildBotDataCard(),
                const SizedBox(height: 32),
                _buildQuickChips(),
              ],
            ),
          ),
          Positioned(
            bottom: 80,
            left: 24,
            right: 24,
            child: _buildChatInput(),
          )
        ],
      ),
    );
  }

  Widget _buildGreeting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(color: AppTheme.primaryContainer, borderRadius: BorderRadius.circular(12)),
          child: const Icon(Icons.smart_toy, color: Colors.white, size: 28),
        ),
        const SizedBox(height: 16),
        const Text("Hello, I'm your Medsathi AI.", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
        const SizedBox(height: 4),
        const Text("How can I help with clinical info today?", style: TextStyle(fontWeight: FontWeight.w500, color: AppTheme.onSurfaceVariant)),
      ],
    );
  }

  Widget _buildUserMessage(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        margin: const EdgeInsets.only(left: 48),
        decoration: const BoxDecoration(
          color: AppTheme.surfaceContainerHigh,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
        ),
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
      ),
    );
  }

  Widget _buildBotMessage(String title, String content) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          margin: const EdgeInsets.only(top: 4),
          decoration: BoxDecoration(color: AppTheme.primaryContainer, borderRadius: BorderRadius.circular(8)),
          child: const Icon(Icons.smart_toy, color: Colors.white, size: 16),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              border: const Border(left: BorderSide(color: AppTheme.primary, width: 4)),
              borderRadius: const BorderRadius.only(topRight: Radius.circular(16), bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.primary, letterSpacing: 1)),
                const SizedBox(height: 8),
                Text(content, style: const TextStyle(fontSize: 14, height: 1.5)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _tag('DIABETES'),
                    const SizedBox(width: 8),
                    _tag('ORAL HYPOGLYCEMIC'),
                  ],
                )
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget _tag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: AppTheme.secondaryContainer, borderRadius: BorderRadius.circular(6)),
      child: Text(label, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppTheme.onSecondaryContainer)),
    );
  }

  Widget _buildBotDataCard() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          margin: const EdgeInsets.only(top: 4),
          decoration: BoxDecoration(color: AppTheme.primaryContainer, borderRadius: BorderRadius.circular(8)),
          child: const Icon(Icons.smart_toy, color: Colors.white, size: 16),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              border: const Border(left: BorderSide(color: AppTheme.tertiary, width: 4)),
              borderRadius: const BorderRadius.only(topRight: Radius.circular(16), bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.info, color: AppTheme.tertiary, size: 18),
                    SizedBox(width: 8),
                    Text('Dosage Guidance: Paracetamol', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _dataBox('Standard Dose', '500mg - 1g')),
                    const SizedBox(width: 12),
                    Expanded(child: _dataBox('Frequency', 'Every 4-6 hrs')),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppTheme.errorContainer.withOpacity(0.3), borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Icon(Icons.warning, color: AppTheme.error, size: 16),
                      SizedBox(width: 12),
                      Expanded(child: Text('Do not exceed 4g (4000mg) in any 24-hour period due to risk of severe liver damage.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.onErrorContainer))),
                    ],
                  ),
                )
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget _dataBox(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppTheme.surfaceContainerLow, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title.toUpperCase(), style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.primary)),
        ],
      ),
    );
  }

  Widget _buildQuickChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _chip(Icons.medication, 'Check Dosage'),
          _chip(Icons.description, 'Side Effects'),
          _chip(Icons.swap_horiz, 'Alternative Meds'),
          _chip(Icons.search, 'Find Specialist'),
        ],
      ),
    );
  }

  Widget _chip(IconData icon, String label) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.5)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: AppTheme.primary),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.primary)),
        ],
      ),
    );
  }

  Widget _buildChatInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
        border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          IconButton(icon: const Icon(Icons.attachment, color: AppTheme.onSurfaceVariant), onPressed: () {}),
          const Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Ask about clinical info, dosage...',
                border: InputBorder.none,
                hintStyle: TextStyle(fontSize: 14, color: AppTheme.outline),
              ),
            ),
          ),
          IconButton(icon: const Icon(Icons.mic, color: AppTheme.onSurfaceVariant), onPressed: () {}),
          Container(
            decoration: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))]),
            child: IconButton(icon: const Icon(Icons.send, color: Colors.white), onPressed: () {}),
          )
        ],
      ),
    );
  }
}
