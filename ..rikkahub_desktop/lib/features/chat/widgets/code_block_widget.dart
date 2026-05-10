import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/text_styles.dart';

class CodeBlockWidget extends StatefulWidget {
  final String code;
  final String? language;
  final bool showLineNumbers;

  const CodeBlockWidget({
    super.key,
    required this.code,
    this.language,
    this.showLineNumbers = true,
  });

  @override
  State<CodeBlockWidget> createState() => _CodeBlockWidgetState();
}

class _CodeBlockWidgetState extends State<CodeBlockWidget> {
  bool _copied = false;

  Future<void> _copyToClipboard() async {
    await Clipboard.setData(ClipboardData(text: widget.code));
    setState(() => _copied = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final lines = widget.code.split('\n');

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E2E) : const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildHeader(theme, isDark),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 12),
              scrollDirection: Axis.horizontal,
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SelectableText.rich(
                  TextSpan(
                    children: [
                      for (int i = 0; i < lines.length; i++) ...[
                        if (widget.showLineNumbers)
                          TextSpan(
                            text:
                                '${i + 1}'.padLeft(lines.length.toString().length),
                            style: AppTextStyles.code.copyWith(
                              color: isDark
                                  ? const Color(0xFF6C7086)
                                  : const Color(0xFF9CA3AF),
                            ),
                          ),
                        const TextSpan(text: '  '),
                        TextSpan(
                          text: '${lines[i]}\n',
                          style: AppTextStyles.code.copyWith(
                            color: isDark
                                ? Colors.white
                                : const Color(0xFF1F2937),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF181825) : const Color(0xFFEEEEEE),
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
      ),
      child: Row(
        children: [
          if (widget.language != null)
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                widget.language!,
                style: AppTextStyles.labelSmall.copyWith(
                  color: theme.colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          const Spacer(),
          GestureDetector(
            onTap: _copyToClipboard,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: _copied
                  ? Icon(Icons.check,
                      key: const ValueKey('check'),
                      size: 18,
                      color: theme.colorScheme.primary)
                  : Icon(Icons.copy_outlined,
                      key: const ValueKey('copy'),
                      size: 18,
                      color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}
