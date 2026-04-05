import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/chat_message.dart';

class AiService extends ChangeNotifier {
  late final GenerativeModel _model;
  
  final List<ChatMessage> messages = [];
  bool isLoading = false;

  void initialize(String apiKey) {
    if (apiKey.isEmpty) return;
    _model = GenerativeModel(
      model: 'gemini-1.5-pro',
      apiKey: apiKey,
    );
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final userMsg = ChatMessage(
      id: DateTime.now().toString(),
      content: text,
      isUser: true,
      timestamp: DateTime.now(),
    );
    
    messages.add(userMsg);
    isLoading = true;
    notifyListeners();

    try {
      final content = [Content.text(text)];
      final response = await _model.generateContent(content);
      
      final botMsg = ChatMessage(
        id: DateTime.now().toString(),
        content: response.text ?? 'I could not process that request.',
        isUser: false,
        timestamp: DateTime.now(),
      );
      
      messages.add(botMsg);
    } catch (e) {
      final errorMsg = ChatMessage(
        id: DateTime.now().toString(),
        content: 'Error: Could not connect to AI service.',
        isUser: false,
        timestamp: DateTime.now(),
      );
      messages.add(errorMsg);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
