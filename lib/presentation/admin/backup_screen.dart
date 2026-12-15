import 'package:drift/drift.dart' show Value;
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/utils/date_formatter.dart';
import '../../data/database/app_database.dart';
import '../../data/providers/app_providers.dart';
import '../widgets/company_logo_avatar.dart';

/// Pantalla de Backup Local (Manual y Automático Programable) en `.zip`.
class BackupView extends ConsumerStatefulWidget {
  const BackupView({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<BackupView> createState() => _BackupViewState();
}

class _BackupViewState extends ConsumerState<BackupView> {
  bool _busy = false;

  Future<void> _exportBackup() async {
    setState(() => _busy = true);
    try {
      final result = await ref.read(backupServiceProvider).buildBackupZip();
      ref.read(dataRevisionProvider.notifier).bump();
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              result.zipBytes,
              mimeType: 'application/zip',
              name: result.fileName,
            ),
          ],
          text:
              'Respaldo Compra Clara (${result.totalRecords} registros, ${result.mediaCount} imágenes)',
          subject: result.fileName,
        ),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Backup generado: ${result.fileName} (${result.totalRecords} registros, ${result.mediaCount} fotos).',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al exportar backup: $e')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _sendBackupToTelegram() async {
    setState(() => _busy = true);
    try {
      final result = await ref.read(backupServiceProvider).buildBackupZip();
      ref.read(dataRevisionProvider.notifier).bump();
      final tgRes = await ref.read(telegramServiceProvider).sendDocument(
            bytes: result.zipBytes,
            fileName: result.fileName,
            caption:
                '💾 <b>Respaldo Compra Clara</b>\n'
                'Archivo: <code>${result.fileName}</code>\n'
                'Registros: ${result.totalRecords} · Imágenes: ${result.mediaCount}',
            toCatalogChannel: false,
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(tgRes.message)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al enviar backup a Telegram: $e')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _runAutoBackupNow() async {
    setState(() => _busy = true);
    try {
      final path = await ref.read(backupServiceProvider).saveAutoBackupCopy();
      ref.read(dataRevisionProvider.notifier).bump();

      var extraTg = '';
      final tgSvc = ref.read(telegramServiceProvider);
      final tgSettings = await tgSvc.loadSettings();
      if (tgSettings.isBotReady && tgSettings.autoSendBackup) {
        final bytes = await ref.read(mediaStorageProvider).readBytes(path);
        if (bytes != null && bytes.isNotEmpty) {
          final fileName = path.split('/').last;
          final res = await tgSvc.sendDocument(
            bytes: bytes,
            fileName: fileName,
            caption: '🔄 <b>Respaldo Automático Compra Clara</b>\n<code>$fileName</code>',
          );
          extraTg = res.ok ? ' · Enviado a Telegram ✓' : ' · Telegram: ${res.message}';
        }
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Copia local guardada en $path$extraTg')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error en respaldo automático: $e')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _importBackup() async {
    final picked = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['zip'],
    );
    if (picked.isEmpty) return;
    final bytes = await picked.first.xFile.readAsBytes();
    if (bytes.isEmpty) return;

    if (!mounted) return;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.restore_rounded),
        title: const Text('Restaurar respaldo .zip'),
        content: const Text(
          'Esta acción reemplazará los datos actuales con los del respaldo seleccionado.\n\n'
          'Por seguridad, Compra Clara guardará primero un respaldo preventivo automático antes de sobrescribir.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Sí, restaurar'),
          ),
        ],
      ),
    );
    if (confirm != true) return;

    setState(() => _busy = true);
    try {
      final res =
          await ref.read(backupServiceProvider).restoreFromZip(bytes);
      CompanyLogoAvatar.invalidateCache();
      ref.read(dataRevisionProvider.notifier).bump();
      ref.invalidate(appBootstrapProvider);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Respaldo restaurado: ${res.restoredRecords} registros y ${res.restoredMediaFiles} imágenes.',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo restaurar el respaldo: $e')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _updateFrequency(int days) async {
    final db = ref.read(appDatabaseProvider);
    await (db.update(db.businessConfigs)..where((t) => t.id.equals(1))).write(
      BusinessConfigsCompanion(
        autoBackupFrequencyDays: Value(days),
        updatedAt: Value(DateFormatter.nowIsoUtc()),
      ),
    );
    ref.read(dataRevisionProvider.notifier).bump();
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(businessConfigStreamProvider).asData?.value;
    final freqDays = config?.autoBackupFrequencyDays ?? 7;
    final lastBackup = config?.lastBackupAt;
    final scheme = Theme.of(context).colorScheme;

    final content = SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.backup_rounded, color: scheme.primary),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Respaldo Manual (.zip completo)',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Incluye toda la base de datos SQLite (12 tablas) + logo, fotos de productos y comprobantes de transferencia.\n'
                        'Último respaldo: ${lastBackup == null ? 'Nunca' : DateFormatter.formatIsoDate(lastBackup)}',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        children: [
                          FilledButton.icon(
                            onPressed: _busy ? null : _exportBackup,
                            icon: const Icon(Icons.download_rounded),
                            label: const Text('Exportar Backup .zip'),
                          ),
                          FilledButton.tonalIcon(
                            onPressed: _busy ? null : _sendBackupToTelegram,
                            icon: const Icon(Icons.send_rounded),
                            label: const Text('Enviar a Telegram'),
                          ),
                          OutlinedButton.icon(
                            onPressed: _busy ? null : _importBackup,
                            icon: const Icon(Icons.upload_file_rounded),
                            label: const Text('Importar / Restaurar .zip'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.schedule_rounded,
                            color: scheme.secondary,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Respaldo Automático y Recordatorio',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Define cada cuántos días Compra Clara genera una copia rotativa local (conservando las últimas 5) y te avisa en Inicio para exportar una copia externa.',
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<int>(
                        initialValue: [0, 1, 3, 7, 15, 30].contains(freqDays)
                            ? freqDays
                            : 7,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Frecuencia de respaldo automático',
                        ),
                        items: const [
                          DropdownMenuItem(value: 0, child: Text('Desactivado')),
                          DropdownMenuItem(value: 1, child: Text('Diario')),
                          DropdownMenuItem(value: 3, child: Text('Cada 3 días')),
                          DropdownMenuItem(
                            value: 7,
                            child: Text('Semanal (7 días)'),
                          ),
                          DropdownMenuItem(
                            value: 15,
                            child: Text('Quincenal (15 días)'),
                          ),
                          DropdownMenuItem(
                            value: 30,
                            child: Text('Mensual (30 días)'),
                          ),
                        ],
                        onChanged: (v) {
                          if (v != null) _updateFrequency(v);
                        },
                      ),
                      const SizedBox(height: 12),
                      FilledButton.tonalIcon(
                        onPressed: _busy ? null : _runAutoBackupNow,
                        icon: const Icon(Icons.save_alt_rounded),
                        label: const Text('Guardar copia local ahora'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (widget.embedded) return content;
    return Scaffold(
      appBar: AppBar(title: const Text('Backup y Restauración')),
      body: SafeArea(child: content),
    );
  }
}
