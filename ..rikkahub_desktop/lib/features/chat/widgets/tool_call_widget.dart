import 'dart:convert';
import 'package:flutter/material.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../services/ai/models/ai_models.dart';

class ToolCallWidget extends StatelessWidget {
  final ToolPart toolPart;

  const ToolCallWidget({super.key, required this.toolPart});

  Color _getBorderColor(ColorScheme colors) {
    switch (toolPart.approvalState) {
      case ToolApprovalState.auto:
        return colors.outline;
      case ToolApprovalState.pending:
        return colors.tertiary;
      case ToolApprovalState.approved:
        return colors.primary;
      case ToolApprovalState.denied:
        return colors.error;
      case ToolApprovalState.answered:
        return colors.secondary;
    }
  }

  IconData _getStatusIcon() {
    switch (toolPart.approvalState) {
      case ToolApprovalState.auto:
        return Icons.auto_awesome_outlined;
      case ToolApprovalState.pending:
        return Icons.hourglass_empty;
      case ToolApprovalState.approved:
        return Icons.check_circle_outline;
      case ToolApprovalState.denied:
        return Icons.cancel_outlined;
      case ToolApprovalState.answered:
        return Icons.done_all;
    }
  }

  String _getStatusText() {
    switch (toolPart.approvalState) {
      case ToolApprovalState.auto:
        return '自动执行';
      case ToolApprovalState.pending:
        return '等待审批';
      case ToolApprovalState.approved:
        return '已批准';
      case ToolApprovalState.denied:
        return '已拒绝';
      case ToolApprovalState.answered:
        return '已回答';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final borderColor = _getBorderColor(theme.colorScheme);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(theme, borderColor),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (toolPart.input.isNotEmpty) ...[
                  _buildSectionLabel('参数', theme),
                  const SizedBox(height: 4),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.brightness == Brightness.dark
                          ? const Color(0xFF1E1E2E)
                          : const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: SelectableText(
                      _formatJson(toolPart.input),
                      style: AppTextStyles.code.copyWith(fontSize: 12),
                    ),
                  ),
                ],
                if (toolPart.output != null && toolPart.output!.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  _buildSectionLabel('结果', theme),
                  const SizedBox(height: 4),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: toolPart.approvalState ==
                              ToolApprovalState.denied
                          ? theme.colorScheme.errorContainer
                              .withValues(alpha: 0.3)
                          : theme.brightness == Brightness.dark
                              ? const Color(0xFF1E1E2E)
                              : const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: SelectableText(
                      toolPart.output!,
                      style: AppTextStyles.bodySmall.copyWith(
                        height: 1.5,
                        color: toolPart.approvalState ==
                                ToolApprovalState.denied
                            ? theme.colorScheme.error
                            : null,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, Color borderColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHigh,
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
      ),
      child: Row(
        children: [
          Icon(_getStatusIcon(), size: 18, color: borderColor),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              toolPart.name.isNotEmpty ? toolPart.name : '工具调用',
              style: AppTextStyles.titleSmall
                  .copyWith(fontWeight: FontWeight.w600),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: borderColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              _getStatusText(),
              style: AppTextStyles.labelSmall.copyWith(
                color: borderColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String label, ThemeData theme) {
    return Text(label,
        style: AppTextStyles.labelSmall.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ));
  }

  String _formatJson(Map<String, dynamic> data) {
    try {
      const encoder = JsonEncoder.withIndent('  ');
      return encoder.convert(data);
    } catch (_) {
      return data.toString();
    }
  }
}
