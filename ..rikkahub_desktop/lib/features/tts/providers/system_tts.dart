import 'dart:io';

import '../../../../core/utils/logger.dart' as app_logger;
import '../services/tts_service.dart';
import '../models/tts_provider_setting.dart';
import '../models/tts_voice.dart';

class SystemTtsProvider implements TtsProvider {
  @override
  String get name => 'System TTS';

  @override
  String get identifier => 'system';

  @override
  Future<List<TtsVoice>> getVoices(TtsProviderSetting setting) async {
    return Platform.isWindows
        ? _getWindowsVoices()
        : Platform.isMacOS
            ? _getMacOSVoices()
            : _getLinuxVoices();
  }

  @override
  Future<TtsResult> synthesize(
    String text,
    TtsVoice voice,
    TtsProviderSetting setting,
  ) async {
    if (Platform.isWindows) {
      return _synthesizeWindows(text, voice, setting);
    } else if (Platform.isMacOS) {
      return _synthesizeMacOS(text, voice, setting);
    } else {
      return _synthesizeLinux(text, voice, setting);
    }
  }

  @override
  Stream<List<int>> streamSynthesize(
    String text,
    TtsVoice voice,
    TtsProviderSetting setting,
  ) async* {
    final result = await synthesize(text, voice, setting);
    yield result.audioBytes;
  }

  @override
  bool get supportsStreaming => false;

  @override
  Future<bool> testConnection(TtsProviderSetting setting) async {
    try {
      final voices = await getVoices(setting);
      return voices.isNotEmpty;
    } catch (e) {
      app_logger.Logger.error('System TTS connection test failed', error: e);
      return false;
    }
  }

  Future<List<TtsVoice>> _getWindowsVoices() async {
    try {
      final result = await Process.run('powershell', [
        '-Command',
        '''Add-Type -AssemblyName System.Speech; \$synth = New-Object System.Speech.Synthesis.SpeechSynthesizer; \$synth.GetInstalledVoices() | ForEach-Object { \$_.VoiceInfo.Name + "|" + \$_.VoiceInfo.Culture.Name }''',
      ]);

      if (result.exitCode != 0) return _fallbackWindowsVoices();

      final output = result.stdout.toString().trim();
      if (output.isEmpty) return _fallbackWindowsVoices();

      return output.split('\n').where((l) => l.trim().isNotEmpty).map((line) {
        final parts = line.trim().split('|');
        final name = parts.isNotEmpty ? parts[0].trim() : 'Unknown';
        final langCode = parts.length > 1 ? parts[1].trim() : 'en-US';
        return TtsVoice(
          id: name,
          name: name,
          language: _parseLanguageCode(langCode),
          metadata: {'platform': 'windows'},
        );
      }).toList();
    } catch (e) {
      app_logger.Logger.warning('Failed to get Windows TTS voices', error: e);
      return _fallbackWindowsVoices();
    }
  }

  List<TtsVoice> _fallbackWindowsVoices() {
    return [
      TtsVoice(id: 'Microsoft David Desktop', name: 'Microsoft David', language: VoiceLanguage.enUS, gender: VoiceGender.male),
      TtsVoice(id: 'Microsoft Zira Desktop', name: 'Microsoft Zira', language: VoiceLanguage.enUS, gender: VoiceGender.female),
      TtsVoice(id: 'Microsoft Huihui Desktop', name: 'Microsoft Huihui', language: VoiceLanguage.zhCN, gender: VoiceGender.female),
    ];
  }

  Future<List<TtsVoice>> _getMacOSVoices() async {
    try {
      final result = await Process.run('say', ['-v', '?']);

      if (result.exitCode != 0) return _fallbackMacOSVoices();

      final output = result.stdout.toString();
      final voices = <TtsVoice>[];
      final lines = output.split('\n');

      for (final line in lines) {
        final trimmed = line.trim();
        if (!trimmed.contains(' ') || trimmed.startsWith('No')) continue;

        final match = RegExp(r'^(\S+)\s+(.+?)(?:\s+#\s*(\S+))?\s*$').firstMatch(trimmed);
        if (match != null) {
          final name = match.group(1) ?? '';
          final langStr = match.group(3) ?? 'en-US';
          voices.add(TtsVoice(
            id: name,
            name: name,
            language: _parseLanguageCode(langStr),
            metadata: {'platform': 'macos'},
          ));
        }
      }

      return voices.isNotEmpty ? voices : _fallbackMacOSVoices();
    } catch (e) {
      app_logger.Logger.warning('Failed to get macOS TTS voices', error: e);
      return _fallbackMacOSVoices();
    }
  }

  List<TtsVoice> _fallbackMacOSVoices() {
    return [
      TtsVoice(id: 'Alex', name: 'Alex', language: VoiceLanguage.enUS, gender: VoiceGender.male),
      TtsVoice(id: 'Victoria', name: 'Victoria', language: VoiceLanguage.enUS, gender: VoiceGender.female),
      TtsVoice(id: 'Ting-Ting', name: 'Ting-Ting', language: VoiceLanguage.zhCN, gender: VoiceGender.female),
    ];
  }

  Future<List<TtsVoice>> _getLinuxVoices() async {
    try {
      var result = await Process.run('which', ['spd-say']);
      if (result.exitCode == 0) {
        result = await Process.run('spd-say', ['-L']);
        if (result.exitCode == 0) {
          final output = result.stdout.toString();
          return output.split('\n').where((l) => l.trim().isNotEmpty).map((line) {
            final trimmed = line.trim();
            return TtsVoice(
              id: trimmed,
              name: trimmed,
              metadata: {'platform': 'linux', 'engine': 'speech-dispatcher'},
            );
          }).toList();
        }
      }

      result = await Process.run('which', ['espeak']);
      if (result.exitCode == 0) {
        result = await Process.run('espeak', ['--voices']);
        if (result.exitCode == 0) {
          final output = result.stdout.toString();
          final voices = <TtsVoice>[];
          final lines = output.split('\n').skip(1);

          for (final line in lines) {
            final parts = line.trim().split(RegExp(r'\s+'));
            if (parts.length >= 4) {
              voices.add(TtsVoice(
                id: parts[3],
                name: parts[3],
                metadata: {'platform': 'linux', 'engine': 'espeak'},
              ));
            }
          }
          return voices.isNotEmpty ? voices : _fallbackLinuxVoices();
        }
      }
    } catch (e) {
      app_logger.Logger.warning('Failed to get Linux TTS voices', error: e);
    }
    return _fallbackLinuxVoices();
  }

  List<TtsVoice> _fallbackLinuxVoices() {
    return [
      TtsVoice(id: 'default', name: 'Default', metadata: {'platform': 'linux'}),
      TtsVoice(id: 'english', name: 'English', language: VoiceLanguage.enUS, metadata: {'platform': 'linux'}),
      TtsVoice(id: 'chinese', name: 'Chinese', language: VoiceLanguage.zhCN, metadata: {'platform': 'linux'}),
    ];
  }

  Future<TtsResult> _synthesizeWindows(
    String text,
    TtsVoice voice,
    TtsProviderSetting setting,
  ) async {
    final tempDir = Directory.systemTemp;
    final outputPath =
        '${tempDir.path}/tts_${DateTime.now().millisecondsSinceEpoch}.wav';

    final script = '''
Add-Type -AssemblyName System.Speech;
\$synth = New-Object System.Synthesis.SpeechSynthesizer;
\$synth.Rate = [int]((${setting.speed} - 1.0) * 10);
\$synth.SetOutputToWaveFile("$outputPath");
if ("${voice.id}" -ne "default") { \$synth.SelectVoice("${voice.id}") };
\$synth.Speak("$text".Replace('"', "'"));
\$synth.Dispose();
''';

    final result = await Process.run('powershell', ['-Command', script]);

    if (result.exitCode != 0 || !File(outputPath).existsSync()) {
      throw Exception('Windows TTS synthesis failed: ${result.stderr}');
    }

    final file = File(outputPath);
    final bytes = await file.readAsBytes();

    return TtsResult(
      audioBytes: bytes,
      filePath: outputPath,
      format: 'wav',
    );
  }

  Future<TtsResult> _synthesizeMacOS(
    String text,
    TtsVoice voice,
    TtsProviderSetting setting,
  ) async {
    final tempDir = Directory.systemTemp;
    final outputPath =
        '${tempDir.path}/tts_${DateTime.now().millisecondsSinceEpoch}.aiff';

    final rateArg = ((setting.speed - 1.0) * 200).toInt();
    final args = <String>[
      '-v',
      voice.id == 'default' ? 'Alex' : voice.id,
      '-r',
      '\$rateArg',
      '-o',
      outputPath,
      text,
    ];

    final result = await Process.run('say', args);

    if (result.exitCode != 0 || !File(outputPath).existsSync()) {
      throw Exception('macOS TTS synthesis failed: ${result.stderr}');
    }

    final file = File(outputPath);
    final bytes = await file.readAsBytes();

    return TtsResult(
      audioBytes: bytes,
      filePath: outputPath,
      format: 'aiff',
    );
  }

  Future<TtsResult> _synthesizeLinux(
    String text,
    TtsVoice voice,
    TtsProviderSetting setting,
  ) async {
    final tempDir = Directory.systemTemp;
    final outputPath =
        '${tempDir.path}/tts_${DateTime.now().millisecondsSinceEpoch}.wav';

    var result = await Process.run('which', ['spd-say']);
    if (result.exitCode == 0) {
      final args = <String>[];
      if (voice.id != 'default') {
        args.addAll(['-o', voice.id]);
      }
      args.add(text);

      result = await Process.run('spd-say', args);

      if (result.exitCode == 0) {
        return TtsResult(
          audioBytes: [],
          format: 'system',
        );
      }
    }

    result = await Process.run('which', ['espeak']);
    if (result.exitCode == 0) {
      final args = <String>['-w', outputPath];
      if (voice.id != 'default') {
        args.add('-v');
        args.add(voice.id);
      }
      args.add('-s');
      args.add((150 * setting.speed).round().toString());
      args.add(text);

      result = await Process.run('espeak', args);

      if (result.exitCode == 0 && File(outputPath).existsSync()) {
        final bytes = await File(outputPath).readAsBytes();
        return TtsResult(
          audioBytes: bytes,
          filePath: outputPath,
          format: 'wav',
        );
      }
    }

    throw Exception('No Linux TTS engine available');
  }

  VoiceLanguage _parseLanguageCode(String code) {
    for (final lang in VoiceLanguage.values) {
      if (lang.code.toLowerCase() == code.toLowerCase()) return lang;
    }
    return VoiceLanguage.enUS;
  }
}
