import 'package:flutter/material.dart';
import '../database/baby_names_repository.dart';

class DebugScreen extends StatefulWidget {
  const DebugScreen({super.key});

  @override
  State<DebugScreen> createState() => _DebugScreenState();
}

class _DebugScreenState extends State<DebugScreen> {
  late BabyNamesRepository _repository;
  String _debugInfo = 'Loading...';

  @override
  void initState() {
    super.initState();
    _repository = BabyNamesRepository();
    _loadDebugInfo();
  }

  Future<void> _loadDebugInfo() async {
    try {
      final names = await _repository.getAllBabyNames();
      final maleCount = names.where((n) => n.gender == 'male').length;
      final femaleCount = names.where((n) => n.gender == 'female').length;

      setState(() {
        _debugInfo =
            '''
📊 DATABASE INFO
━━━━━━━━━━━━━━━━━━━━━━━━
Total Names: ${names.length}
Male: $maleCount
Female: $femaleCount

📝 Sample Data:
${names.take(3).map((n) => '• ${n.name} (${n.gender})\n  ${n.meaning}').join('\n')}

✅ Database Connected!
        ''';
      });
    } catch (e) {
      setState(() {
        _debugInfo = '❌ Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🔧 Debug Screen')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Text(
                  _debugInfo,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12,
                    height: 1.6,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _loadDebugInfo,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Refresh Data'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.close),
                  label: const Text('Close'),
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  '💡 Tips: Gunakan adb command untuk pull database:\n'
                  'adb shell run-as com.example.babynames cat databases/baby_names.db > baby_names.db',
                  style: TextStyle(fontSize: 11),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
