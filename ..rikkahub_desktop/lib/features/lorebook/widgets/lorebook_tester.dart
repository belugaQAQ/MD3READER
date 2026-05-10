import 'package:flutter/material.dart';
import '../models/lorebook_model.dart';

class LorebookTester extends StatefulWidget {
  final List<LorebookEntry> entries;

  const LorebookTester({super.key, required this.entries});

  @override
  State<LorebookTester> createState() => _LorebookTesterState();
}

class _LorebookTesterState extends State<LorebookTester> {
  final _testTextController = TextEditingController();
  List<_MatchResult> _results = [];
  bool _hasTested = false;

  @override
  void dispose() {
    _testTextController.dispose();
    super.dispose();
  }

  void _runTest() {
    final testText = _testTextController.text;
    if (testText.isEmpty) return;

    final results = <_MatchResult>[];
    for (final entry in widget.entries) {
      final matched = _checkEntry(entry, testText);
      if (matched) {
        results.add(_MatchResult(
          entry: entry,
          matchDetail: _getMatchDetail(entry, testText),
        ));
      }
    }

    setState(() {
      _results = results;
      _hasTested = true;
    });
  }

  bool _checkEntry(LorebookEntry entry, String text) {
    if (entry.alwaysActive) return true;

    final searchTarget = entry.caseSensitive ? text : text.toLowerCase();

    if (entry.useRegex && entry.regexPattern != null) {
      try {
        final regex = RegExp(
          entry.regexPattern!,
          caseSensitive: entry.caseSensitive,
        );
        return regex.hasMatch(text);
      } catch (_) {
        return false;
      }
    }

    for (final keyword in entry.keywords) {
      final kw = entry.caseSensitive ? keyword : keyword.toLowerCase();
      if (searchTarget.contains(kw)) return true;
    }

    return false;
  }

  String _getMatchDetail(LorebookEntry entry, String text) {
    if (entry.alwaysActive) return 'Always active - no trigger check needed';

    if (entry.useRegex && entry.regexPattern != null) {
      try {
        final regex = RegExp(entry.regexPattern!, caseSensitive: entry.caseSensitive);
        final match = regex.firstMatch(text);
        if (match != null) {
          return 'Regex matched: "${match.group(0)}"';
        }
      } catch (_) {}
      return 'Regex pattern error or no match';
    }

    final matchedKeywords = <String>[];
    for (final keyword in entry.keywords) {
      final kw = entry.caseSensitive ? keyword : keyword.toLowerCase();
      final target = entry.caseSensitive ? text : text.toLowerCase();
      if (target.contains(kw)) {
        matchedKeywords.add(keyword);
      }
    }

    if (matchedKeywords.isNotEmpty) {
      return 'Matched keywords: ${matchedKeywords.join(", ")}';
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.science_outlined, size: 18, color: colorScheme.primary),
              const SizedBox(width: 6),
              Text(
                'Lorebook Tester',
                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
              const Spacer(),
              Text(
                '${widget.entries.length} entries',
                style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _testTextController,
            maxLines: 4,
            minLines: 2,
            textAlignVertical: TextAlignVertical.top,
            decoration: InputDecoration(
              hintText: 'Enter test text to see which entries will be triggered...',
              suffixIcon: IconButton(
                onPressed: _runTest,
                icon: const Icon(Icons.play_arrow_rounded),
                tooltip: 'Run Test',
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (_hasTested) _buildResults(theme, colorScheme),
        ],
      ),
    );
  }

  Widget _buildResults(ThemeData theme, ColorScheme colorScheme) {
    if (_results.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.errorContainer.withOpacity(0.3),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(Icons.block, size: 20, color: colorScheme.error),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'No entries matched',
                style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.error),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer.withOpacity(0.5),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(Icons.check_circle, size: 18, color: colorScheme.primary),
              const SizedBox(width: 8),
              Text(
                '${_results.length} entr${_results.length == 1 ? "y" : "ies"} matched',
                style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ..._results.asMap().entries.map((e) {
          final index = e.key;
          final result = e.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.15)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 11,
                        backgroundColor: colorScheme.primaryContainer,
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: colorScheme.primary),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          result.entry.comment ?? 'Entry #${index + 1}',
                          style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      _buildPositionBadge(result.entry.position, colorScheme),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    result.matchDetail,
                    style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(maxHeight: 60),
                    child: SingleChildScrollView(
                      child: SelectableText(
                        result.entry.content.length > 150
                            ? '${result.entry.content.substring(0, 150)}...'
                            : result.entry.content,
                        style: theme.textTheme.bodySmall?.copyWith(
                              fontFamily: 'monospace',
                              fontSize: 11,
                              height: 1.4,
                            ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildPositionBadge(InjectionPosition position, ColorScheme colorScheme) {
    final label = switch (position) {
      InjectionPosition.beforeSystemPrompt => 'Before Sys',
      InjectionPosition.afterSystemPrompt => 'After Sys',
      InjectionPosition.topOfChat => 'Top Chat',
      InjectionPosition.bottomOfChat => 'Bottom Chat',
      InjectionPosition.atDepth => 'At Depth',
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: colorScheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(label, style: TextStyle(fontSize: 10, color: colorScheme.tertiary)),
    );
  }
}

class _MatchResult {
  final LorebookEntry entry;
  final String matchDetail;

  const _MatchResult({required this.entry, required this.matchDetail});
}
