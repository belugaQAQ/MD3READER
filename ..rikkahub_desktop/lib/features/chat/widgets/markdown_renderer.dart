import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/theme/text_styles.dart';

class MarkdownRenderer extends StatelessWidget {
  final String data;
  final TextStyle? style;
  final bool selectable;

  const MarkdownRenderer({
    super.key,
    required this.data,
    this.style,
    this.selectable = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final baseStyle = (style ?? AppTextStyles.bodyLarge).copyWith(
      color: theme.colorScheme.onSurface,
      fontFamily: 'Noto Sans SC, PingFang SC, Microsoft YaHei, sans-serif',
    );

    return MarkdownBody(
      data: data,
      selectable: selectable,
      styleSheet: MarkdownStyleSheet.fromTheme(theme).copyWith(
        p: baseStyle.copyWith(height: 1.8),
        h1: AppTextStyles.headlineSmall
            .copyWith(color: theme.colorScheme.onSurface),
        h2: AppTextStyles.titleLarge
            .copyWith(color: theme.colorScheme.onSurface),
        h3: AppTextStyles.titleMedium
            .copyWith(color: theme.colorScheme.onSurface),
        h4: AppTextStyles.titleSmall
            .copyWith(color: theme.colorScheme.onSurface),
        h5: AppTextStyles.labelLarge
            .copyWith(color: theme.colorScheme.onSurface),
        h6: AppTextStyles.labelMedium
            .copyWith(color: theme.colorScheme.onSurface),
        code: AppTextStyles.code.copyWith(
          backgroundColor: theme.colorScheme.surfaceContainerHighest,
          fontFamily: 'Monaco, Menlo, Consolas, monospace',
        ),
        codeblockPadding: const EdgeInsets.all(12),
        codeblockDecoration: BoxDecoration(
          color: theme.brightness == Brightness.dark
              ? const Color(0xFF1E1E2E)
              : const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
        blockquote: baseStyle.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontStyle: FontStyle.italic,
        ),
        blockquotePadding: const EdgeInsets.only(left: 12),
        listBullet: baseStyle,
        tableHead: baseStyle.copyWith(fontWeight: FontWeight.w600),
        tableBody: baseStyle,
        tableBorder: TableBorder.all(
          color: theme.colorScheme.outlineVariant,
          width: 1,
        ),
        a: baseStyle.copyWith(
          color: theme.colorScheme.primary,
          decoration: TextDecoration.underline,
        ),
        horizontalRuleDecoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
        ),
      ),
      onTapLink: (text, href, title) {
        if (href != null) _launchUrl(href);
      },
      syntaxHighlighter: _CustomSyntaxHighlighter(),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

class _CustomSyntaxHighlighter extends SyntaxHighlighter {
  @override
  TextSpan format(String source) {
    return TextSpan(text: source);
  }
}