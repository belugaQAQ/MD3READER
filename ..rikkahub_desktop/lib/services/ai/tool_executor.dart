import 'models/ai_models.dart';

class ToolExecutionResult {
  final String toolId;
  final bool success;
  final String result;
  final String? error;

  const ToolExecutionResult({
    required this.toolId,
    required this.success,
    required this.result,
    this.error,
  });
}

class ToolExecutor {
  Future<ToolApprovalState> approveToolCall(
    UIMessage message,
    ToolPart tool,
    ToolApprovalState currentState,
  ) async {
    switch (currentState) {
      case ToolApprovalState.auto:
        return ToolApprovalState.approved;
      case ToolApprovalState.pending:
        return currentState;
      case ToolApprovalState.approved:
      case ToolApprovalState.denied:
      case ToolApprovalState.answered:
        return currentState;
    }
  }

  Future<ToolExecutionResult> executeTool(ToolPart tool) async {
    try {
      switch (tool.name.toLowerCase()) {
        case 'web_search':
          return await _executeWebSearch(tool.input);
        case 'get_current_time':
          return _executeGetCurrentTime(tool.input);
        case 'get_current_location':
          return _executeGetLocation(tool.input);
        default:
          return ToolExecutionResult(
            toolId: tool.id,
            success: false,
            result: '',
            error: 'Unknown tool: ${tool.name}',
          );
      }
    } catch (e) {
      return ToolExecutionResult(
        toolId: tool.id,
        success: false,
        result: '',
        error: e.toString(),
      );
    }
  }

  Future<ToolExecutionResult> _executeWebSearch(Map<String, dynamic> input) async {
    final query = input['query'] as String? ?? '';
    return ToolExecutionResult(
      toolId: input['id'] as String? ?? '',
      success: true,
      result: 'Search results for: $query\n[搜索功能将在后续任务中完整实现]',
    );
  }

  Future<ToolExecutionResult> _executeGetCurrentTime(Map<String, dynamic> input) async {
    return ToolExecutionResult(
      toolId: input['id'] as String? ?? '',
      success: true,
      result: DateTime.now().toIso8601String(),
    );
  }

  Future<ToolExecutionResult> _executeGetLocation(Map<String, dynamic> input) async {
    return ToolExecutionResult(
      toolId: input['id'] as String? ?? '',
      success: true,
      result: '{"latitude": 0, "longitude": 0}',
    );
  }
}
