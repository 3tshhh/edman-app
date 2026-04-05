import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/app_strings.dart';
import '../core/enums/app_enums.dart';
import '../core/utils/id_generator.dart';
import '../data/models/chat_message_model.dart';
import '../data/repositories/chat_repository.dart';
import 'auth_provider.dart';

final chatRepositoryProvider = Provider<ChatRepositoryBase>((ref) {
  return ChatRepository(ref.watch(dioClientProvider));
});

final chatNotifierProvider =
    StateNotifierProvider<ChatNotifier, ChatState>((ref) {
  return ChatNotifier(ref.watch(chatRepositoryProvider));
});

class ChatState {
  final String? sessionId;
  final List<ChatMessageModel> messages;
  final DateTime? lastActiveAt;
  final bool isLoading;

  const ChatState({
    this.sessionId,
    this.messages = const [],
    this.lastActiveAt,
    this.isLoading = false,
  });

  bool get isExpired {
    if (lastActiveAt == null) return true;
    return DateTime.now().difference(lastActiveAt!).inMinutes >= 5;
  }

  bool get hasSession => sessionId != null;

  ChatState copyWith({
    String? sessionId,
    List<ChatMessageModel>? messages,
    DateTime? lastActiveAt,
    bool? isLoading,
  }) {
    return ChatState(
      sessionId: sessionId ?? this.sessionId,
      messages: messages ?? this.messages,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class ChatNotifier extends StateNotifier<ChatState> {
  final ChatRepositoryBase _repository;

  ChatNotifier(this._repository) : super(const ChatState());

  void onChatTabOpened() {
    if (!state.hasSession || state.isExpired) {
      _startNewSession();
    } else {
      state = state.copyWith(lastActiveAt: DateTime.now());
    }
  }

  void onChatTabLeft() {
    if (state.hasSession) {
      state = state.copyWith(lastActiveAt: DateTime.now());
    }
  }

  void _startNewSession() {
    final greeting = ChatMessageModel(
      id: IdGenerator.uuid(),
      content: AppStrings.chatGreeting,
      role: MessageRole.assistant.name,
      timestamp: DateTime.now(),
    );
    state = ChatState(
      sessionId: IdGenerator.uuid(),
      messages: [greeting],
      lastActiveAt: DateTime.now(),
    );
  }

  Future<void> sendMessage(String content) async {
    final text = content.trim();
    if (text.isEmpty || state.isLoading) return;

    final userMessage = ChatMessageModel(
      id: IdGenerator.uuid(),
      content: text,
      role: MessageRole.user.name,
      timestamp: DateTime.now(),
      status: MessageStatus.sending.name,
    );

    state = state.copyWith(
      messages: [...state.messages, userMessage],
      isLoading: true,
      lastActiveAt: DateTime.now(),
    );

    try {
      final response = await _repository.sendMessage(
        state.sessionId!,
        text,
      );
      if (!mounted) return;

      final assistantMessage = ChatMessageModel(
        id: IdGenerator.uuid(),
        content: response['content'] as String,
        role: MessageRole.assistant.name,
        timestamp: DateTime.parse(response['timestamp'] as String),
      );

      final updatedMessages = state.messages.map((m) {
        if (m.id == userMessage.id) {
          return m.copyWith(status: MessageStatus.sent.name);
        }
        return m;
      }).toList()
        ..add(assistantMessage);

      state = state.copyWith(
        messages: updatedMessages,
        isLoading: false,
        lastActiveAt: DateTime.now(),
      );
    } catch (_) {
      if (!mounted) return;

      final updatedMessages = state.messages.map((m) {
        if (m.id == userMessage.id) {
          return m.copyWith(status: MessageStatus.error.name);
        }
        return m;
      }).toList();

      state = state.copyWith(
        messages: updatedMessages,
        isLoading: false,
      );
    }
  }

  Future<void> retryMessage(String messageId) async {
    if (state.isLoading) return;

    final failedMessage = state.messages.firstWhere(
      (m) => m.id == messageId,
    );

    final updatedMessages = state.messages.map((m) {
      if (m.id == messageId) {
        return m.copyWith(status: MessageStatus.sending.name);
      }
      return m;
    }).toList();

    state = state.copyWith(
      messages: updatedMessages,
      isLoading: true,
      lastActiveAt: DateTime.now(),
    );

    try {
      final response = await _repository.sendMessage(
        state.sessionId!,
        failedMessage.content,
      );
      if (!mounted) return;

      final assistantMessage = ChatMessageModel(
        id: IdGenerator.uuid(),
        content: response['content'] as String,
        role: MessageRole.assistant.name,
        timestamp: DateTime.parse(response['timestamp'] as String),
      );

      final finalMessages = state.messages.map((m) {
        if (m.id == messageId) {
          return m.copyWith(status: MessageStatus.sent.name);
        }
        return m;
      }).toList()
        ..add(assistantMessage);

      state = state.copyWith(
        messages: finalMessages,
        isLoading: false,
        lastActiveAt: DateTime.now(),
      );
    } catch (_) {
      if (!mounted) return;

      final errorMessages = state.messages.map((m) {
        if (m.id == messageId) {
          return m.copyWith(status: MessageStatus.error.name);
        }
        return m;
      }).toList();

      state = state.copyWith(
        messages: errorMessages,
        isLoading: false,
      );
    }
  }
}
