import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:course_emis/config/web_pages_catalog.dart';

/// Generic module page used for every course_web route that does not already
/// have a dedicated Flutter screen. It keeps the page reachable and loads the
/// matching table when one can be inferred.
class WebModuleScreen extends StatefulWidget {
  final String path;
  final Map<String, String> params;
  const WebModuleScreen({
    super.key,
    required this.path,
    this.params = const {},
  });

  @override
  State<WebModuleScreen> createState() => _WebModuleScreenState();
}

class _WebModuleScreenState extends State<WebModuleScreen> {
  late Future<List<Map<String, dynamic>>> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  String get _title {
    return WebPagesCatalog.byPath(widget.path)?.title ??
        widget.path.split('/').last;
  }

  String? get _table {
    final parts =
        widget.path.split('/').where((p) => p.isNotEmpty && !p.startsWith('[')).toList();
    if (parts.isEmpty) return null;
    final leaf = parts.last.replaceAll('-', '_');
    const aliases = {
      'student_fees': 'student_fees',
      'fee_structures': 'fee_structures',
      'chart_of_accounts': 'chart_of_accounts',
      'academic_years': 'academic_years',
      'waiting_list': 'waiting_list',
      'id_cards': 'id_cards',
    };
    return aliases[leaf] ?? leaf;
  }

  Future<List<Map<String, dynamic>>> _load() async {
    final table = _table;
    if (table == null) return const [];
    try {
      var query = Supabase.instance.client.from(table).select();
      final id = widget.params['id'];
      if (id != null && id.isNotEmpty) {
        query = query.eq('id', id);
      }
      final data = await query.limit(50);
      return List<Map<String, dynamic>>.from(data as List);
    } catch (_) {
      return const [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final pad = width >= 1024
        ? 24.0
        : width >= 600
            ? 20.0
            : 12.0;

    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _future,
      builder: (context, snapshot) {
        final rows = snapshot.data ?? const <Map<String, dynamic>>[];
        return ListView(
          padding: EdgeInsets.all(pad),
          children: [
            Text(_title,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text(widget.path, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 16),
            if (snapshot.connectionState != ConnectionState.done)
              const Center(child: CircularProgressIndicator())
            else if (rows.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    'No records yet for this module. The page is available on every screen size.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              )
            else
              ...rows.map((row) {
                final title = (row['name'] ??
                        row['title'] ??
                        row['full_name'] ??
                        row['id'] ??
                        'Record')
                    .toString();
                return Card(
                  child: ListTile(
                    title: Text(title),
                    subtitle: Text(
                      row.entries
                          .take(4)
                          .map((e) => '${e.key}: ${e.value}')
                          .join(' · '),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                );
              }),
          ],
        );
      },
    );
  }
}
