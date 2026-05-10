import 'package:flutter/material.dart';
import '../models/search_service_options.dart';
import '../services/engines/search_engine_factory.dart';

class SearchConfigForm extends StatefulWidget {
  final String engineIdentifier;
  final SearchServiceOptions initialOptions;
  final ValueChanged<SearchServiceOptions> onOptionsChanged;

  const SearchConfigForm({
    super.key,
    required this.engineIdentifier,
    required this.initialOptions,
    required this.onOptionsChanged,
  });

  @override
  State<SearchConfigForm> createState() => _SearchConfigFormState();
}

class _SearchConfigFormState extends State<SearchConfigForm> {
  late TextEditingController _apiKeyController;
  late TextEditingController _apiUrlController;
  late TextEditingController _maxResultsController;
  late TextEditingController _depthController;
  late TextEditingController _modelController;
  int _maxResults = 10;
  int _depth = 1;

  @override
  void initState() {
    super.initState();
    _apiKeyController = TextEditingController(text: widget.initialOptions.apiKey ?? '');
    _apiUrlController = TextEditingController(text: widget.initialOptions.apiUrl ?? '');
    _maxResults = widget.initialOptions.maxResults ?? 10;
    _depth = widget.initialOptions.depth ?? 1;
    _maxResultsController = TextEditingController(text: _maxResults.toString());
    _depthController = TextEditingController(text: _depth.toString());
    _modelController = TextEditingController(text: widget.initialOptions.model ?? '');
  }

  @override
  void dispose() {
    _apiKeyController.dispose();
    _apiUrlController.dispose();
    _maxResultsController.dispose();
    _depthController.dispose();
    _modelController.dispose();
    super.dispose();
  }

  SearchServiceOptions get _currentOptions => SearchServiceOptions(
    apiKey: _apiKeyController.text.isEmpty ? null : _apiKeyController.text,
    apiUrl: _apiUrlController.text.isEmpty ? null : _apiUrlController.text,
    maxResults: _maxResults,
    depth: _depth,
    model: _modelController.text.isEmpty ? null : _modelController.text,
  );

  void _notifyChange() {
    widget.onOptionsChanged(_currentOptions);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final engine = SearchEngineFactory.create(widget.engineIdentifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (engine.requiresApiKey)
          _buildTextField(
            controller: _apiKeyController,
            label: 'API Key',
            hint: 'Enter your ${engine.name} API key',
            icon: Icons.key_outlined,
            obscureText: true,
            onChanged: (_) => _notifyChange(),
          ),
        const SizedBox(height: 12),
        _buildTextField(
          controller: _apiUrlController,
          label: 'API URL',
          hint: engine.identifier == 'searxng'
              ? 'http://localhost:8888'
              : 'Custom API endpoint (optional)',
          icon: Icons.link_outlined,
          onChanged: (_) => _notifyChange(),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                controller: _maxResultsController,
                label: 'Max Results',
                hint: '10',
                icon: Icons.list_outlined,
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  final parsed = int.tryParse(value);
                  if (parsed != null && parsed > 0 && parsed <= 100) {
                    setState(() => _maxResults = parsed);
                    _notifyChange();
                  }
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTextField(
                controller: _depthController,
                label: 'Search Depth',
                hint: '1',
                icon: Icons.layers_outlined,
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  final parsed = int.tryParse(value);
                  if (parsed != null && parsed >= 1 && parsed <= 5) {
                    setState(() => _depth = parsed);
                    _notifyChange();
                  }
                },
              ),
            ),
          ],
        ),
        if (_shouldShowModelField()) ...[
          const SizedBox(height: 12),
          _buildTextField(
            controller: _modelController,
            label: 'Model',
            hint: _getModelHint(),
            icon: Icons.model_training_outlined,
            onChanged: (_) => _notifyChange(),
          ),
        ],
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    bool obscureText = false,
    TextInputType? keyboardType,
    ValueChanged<String>? onChanged,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, size: 20),
        border: const OutlineInputBorder(),
      ),
      onChanged: onChanged,
    );
  }

  bool _shouldShowModelField() {
    return ['zhipu', 'perplexity', 'exa'].contains(widget.engineIdentifier);
  }

  String _getModelHint() {
    switch (widget.engineIdentifier) {
      case 'zhipu':
        return 'e.g. glm-4-flash';
      case 'perplexity':
        return 'e.g. sonar-pro';
      case 'exa':
        return 'e.g. auto, keyword, neural';
      default:
        return '';
    }
  }
}
