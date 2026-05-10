import 'package:drift/drift.dart';
import 'app_database.dart';

abstract class ConversationDao {
  Future<List<Conversation>> getAllConversations();
  Future<List<Conversation>> getPinnedConversations();
  Future<Conversation?> getConversationById(String id);
  Future<Conversation> insertConversation(ConversationsCompanion companion);
  Future<bool> updateConversation(ConversationsCompanion companion, String id);
  Future<bool> togglePin(String id);
  Future<bool> deleteConversation(String id);
  Future<List<Conversation>> searchConversations(String query);
}

abstract class MessageNodeDao {
  Future<List<MessageNode>> getMessageNodesByConversationId(
      String conversationId);
  Future<MessageNode?> getMessageNodeById(String id);
  Future<MessageNode> insertMessageNode(MessageNodesCompanion companion);
  Future<bool> updateMessageNode(MessageNodesCompanion companion, String id);
  Future<bool> updateMessages(String id, String messagesJson);
  Future<bool> updateSelectIndex(String id, int selectIndex);
  Future<bool> deleteMessageNode(String id);
  Future<int> deleteMessageNodesByConversationId(String conversationId);
}

abstract class AssistantDao {
  Future<List<Assistant>> getAllAssistants();
  Future<Assistant?> getAssistantById(String id);
  Future<Assistant> insertAssistant(AssistantsCompanion companion);
  Future<bool> updateAssistant(AssistantsCompanion companion, String id);
  Future<bool> deleteAssistant(String id);
  Future<Assistant?> getDefaultAssistant();
}

abstract class ProviderSettingDao {
  Future<List<ProviderSetting>> getAllProviderSettings();
  Future<ProviderSetting?> getProviderSettingById(String id);
  Future<ProviderSetting> insertProviderSetting(
      ProviderSettingsCompanion companion);
  Future<bool> updateProviderSetting(
      ProviderSettingsCompanion companion, String id);
  Future<bool> deleteProviderSetting(String id);
}
