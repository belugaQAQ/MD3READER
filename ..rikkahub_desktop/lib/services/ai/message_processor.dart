import 'package:uuid/uuid.dart';
import 'models/ai_models.dart';
import 'models/message_chunk.dart';

class MessageProcessor {
  static const _uuid = Uuid();

  static UIMessage mergeChunks(
    UIMessage baseMessage,
    List<MessageChunk> chunks,
  ) {
    if (chunks.isEmpty) return baseMessage;

    final lastChunk = chunks.last;

    final textBuffer = StringBuffer();
    final reasoningBuffer = StringBuffer();
    final parts = <UIMessagePart>[];
    TokenUsage? totalUsage;
    String? modelId;

    for (final chunk in chunks) {
      if (chunk.delta != null && chunk.delta!.isNotEmpty) {
        textBuffer.write(chunk.delta);
      }

      if (chunk.reasoningDelta != null && chunk.reasoningDelta!.isNotEmpty) {
        reasoningBuffer.write(chunk.reasoningDelta);
      }

      if (chunk.toolCallId != null || chunk.toolCallName != null) {
        parts.add(UIMessagePart.tool(
          id: chunk.toolCallId ?? _uuid.v4(),
          name: chunk.toolCallName ?? '',
          input: chunk.toolCallInput ?? {},
        ));
      }

      if (chunk.tokenUsage != null) {
        totalUsage = _mergeTokenUsage(totalUsage, chunk.tokenUsage!);
      }

      modelId = chunk.modelId ?? modelId;
    }

    final allParts = <UIMessagePart>[];

    if (reasoningBuffer.isNotEmpty) {
      allParts.add(UIMessagePart.reasoning(text: reasoningBuffer.toString()));
    }

    if (textBuffer.isNotEmpty) {
      allParts.add(UIMessagePart.text(content: textBuffer.toString()));
    }

    allParts.addAll(parts);

    if (allParts.isEmpty && lastChunk.parts != null) {
      allParts.addAll(lastChunk.parts!);
    }

    return UIMessage(
      id: _uuid.v4(),
      role: MessageRole.assistant,
      parts: allParts.isEmpty ? [UIMessagePart.text(content: '')] : allParts,
      createdAt: DateTime.now(),
      finishedAt: lastChunk.isFinished ? DateTime.now() : null,
      modelId: modelId,
      usage: totalUsage,
    );
  }

  static TokenUsage? _mergeTokenUsage(TokenUsage? a, TokenUsage b) {
    return TokenUsage(
      promptTokens: (a?.promptTokens ?? 0) + (b.promptTokens ?? 0),
      completionTokens: (a?.completionTokens ?? 0) + (b.completionTokens ?? 0),
      totalTokens: (a?.totalTokens ?? 0) + (b.totalTokens ?? 0),
    );
  }

  static UIMessage appendChunk(
    UIMessage currentMessage,
    MessageChunk chunk,
  ) {
    var newParts = List<UIMessagePart>.from(currentMessage.parts);
    TokenUsage? newUsage = currentMessage.usage;

    if (chunk.delta != null && chunk.delta!.isNotEmpty) {
      TextPart? lastTextPart;
      for (int i = newParts.length - 1; i >= 0; i--) {
        if (newParts[i] is TextPart) {
          lastTextPart = newParts[i] as TextPart;
          break;
        }
      }

      if (lastTextPart != null) {
        final idx = newParts.indexOf(lastTextPart);
        newParts[idx] = TextPart(content: lastTextPart.content + chunk.delta!);
      } else {
        newParts.add(TextPart(content: chunk.delta!));
      }
    }

    if (chunk.reasoningDelta != null && chunk.reasoningDelta!.isNotEmpty) {
      ReasoningPart? lastReasoning;
      for (int i = newParts.length - 1; i >= 0; i--) {
        if (newParts[i] is ReasoningPart) {
          lastReasoning = newParts[i] as ReasoningPart;
          break;
        }
      }

      if (lastReasoning != null) {
        final idx = newParts.indexOf(lastReasoning);
        newParts[idx] = ReasoningPart(
          text: lastReasoning.text + chunk.reasoningDelta!,
          signatures: lastReasoning.signatures,
        );
      } else {
        newParts.add(ReasoningPart(text: chunk.reasoningDelta!));
      }
    }

    if (chunk.toolCallId != null) {
      ToolPart? existingTool;
      for (final part in newParts) {
        if (part is ToolPart && part.id == chunk.toolCallId) {
          existingTool = part;
          break;
        }
      }

      if (existingTool != null) {
        final idx = newParts.indexOf(existingTool);
        final updatedInput = Map<String, dynamic>.from(existingTool.input);
        if (chunk.toolCallInput != null) {
          updatedInput.addAll(chunk.toolCallInput!);
        }

        newParts[idx] = ToolPart(
          id: existingTool.id,
          name: existingTool.name,
          input: updatedInput,
          output: chunk.toolCallOutput ?? existingTool.output,
          approvalState: existingTool.approvalState,
        );
      } else {
        newParts.add(ToolPart(
          id: chunk.toolCallId!,
          name: chunk.toolCallName ?? '',
          input: chunk.toolCallInput ?? {},
          output: chunk.toolCallOutput,
        ));
      }
    }

    if (chunk.tokenUsage != null) {
      newUsage = _mergeTokenUsage(newUsage, chunk.tokenUsage!);
    }

    return currentMessage.copyWith(
      parts: newParts,
      usage: newUsage,
      modelId: chunk.modelId ?? currentMessage.modelId,
      finishedAt: chunk.isFinished ? DateTime.now() : currentMessage.finishedAt,
    );
  }

  static Map<String, dynamic> convertToApiFormat(UIMessage message) {
    return {
      'role': message.role.name,
      'content': message.parts
          .whereType<TextPart>()
          .map((p) => p.content)
          .join('\n'),
      'parts': message.parts.map((p) => _partToMap(p)).toList(),
    };
  }

  static Map<String, dynamic> _partToMap(UIMessagePart part) {
    return part.when(
      text: (content) => {'type': 'text', 'content': content},
      image: (url, base64, mimeType) => {'type': 'image', 'url': url},
      video: (url) => {'type': 'video', 'url': url},
      audio: (url) => {'type': 'audio', 'url': url},
      document: (fileName, mimeType, content, pageCount) => {
        'type': 'document',
        'fileName': fileName,
        'mimeType': mimeType,
        'content': content,
      },
      reasoning: (text, signatures) => {'type': 'reasoning', 'text': text},
      tool: (id, name, input, output, approvalState) => {
        'type': 'tool',
        'id': id,
        'name': name,
        'input': input,
        'output': output,
        'approvalState': approvalState.name,
      },
    );
  }
}
