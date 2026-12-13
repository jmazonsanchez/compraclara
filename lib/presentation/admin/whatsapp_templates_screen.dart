import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../data/providers/app_providers.dart';

class WhatsAppTemplatesView extends ConsumerWidget {
  const WhatsAppTemplatesView({super.key, this.embedded = false});

  final bool embedded;

  static const _variables = [
    '{negocio}',
    '{cliente}',
    '{detalle}',
    '{subtotal}',
    '{descuento}',
    '{envio}',
    '{total}',
    '{abonado}',
    '{saldo}',
    '{fecha_cobro}',
    '{fecha_compromiso}',
    '{monto_compromiso}',
    '{numero_cuota}',
    '{cronograma_diferidos}',
    '{datos_bancarios}',
    '{banco}',
    '{tipo_cuenta}',
    '{numero_cuenta}',
    '{titular}',
    '{cedula}',
  ];

  Future<void> _openTemplateEditor(
    BuildContext context,
    WidgetRef ref,
    MessageTemplateRow template,
  ) async {
    final titleCtrl = TextEditingController(text: template.title);
    final bodyCtrl = TextEditingController(text: template.body);
    var isActive = template.isActive;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: Text('Editar plantilla · ${template.templateKey}'),
          content: SizedBox(
            width: 480,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(labelText: 'Título'),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: bodyCtrl,
                    maxLines: 6,
                    decoration: const InputDecoration(
                      labelText: 'Cuerpo del mensaje',
                      alignLabelWithHint: true,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Variables disponibles (toca para insertar):',
                    style: Theme.of(ctx).textTheme.labelMedium,
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final token in _variables)
                        ActionChip(
                          label: Text(
                            token,
                            style: const TextStyle(fontSize: 12),
                          ),
                          onPressed: () {
                            final text = bodyCtrl.text;
                            final sel = bodyCtrl.selection;
                            final start = sel.isValid ? sel.start : text.length;
                            final end = sel.isValid ? sel.end : text.length;
                            bodyCtrl.text =
                                text.replaceRange(start, end, token);
                            bodyCtrl.selection = TextSelection.collapsed(
                              offset: start + token.length,
                            );
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Plantilla activa'),
                    value: isActive,
                    onChanged: (v) => setModalState(() => isActive = v),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () async {
                await ref.read(adminRepositoryProvider).updateMessageTemplate(
                      id: template.id,
                      title: titleCtrl.text,
                      body: bodyCtrl.text,
                      isActive: isActive,
                    );
                if (ctx.mounted) Navigator.of(ctx).pop();
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(businessConfigStreamProvider).asData?.value;
    final templatesAsync = ref.watch(messageTemplatesProvider);
    final scheme = Theme.of(context).colorScheme;

    final phoneDisplay = (config != null && config.phoneNumber.isNotEmpty)
        ? '${config.phoneCountryCode} ${config.phoneNumber}'
        : 'Sin teléfono configurado (edítalo en Perfil de Empresa)';

    final content = ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: scheme.primaryContainer.withValues(alpha: 0.35),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.chat_rounded, color: scheme.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'WhatsApp Asistido (Activo en v1)',
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Teléfono del negocio: $phoneDisplay\n'
                  'Al registrar ventas o cobrar abonos, Compra Clara abrirá tu WhatsApp '
                  'con el mensaje prellenado en 1 toque.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            leading: Icon(Icons.auto_awesome_outlined, color: scheme.secondary),
            title: const Text(
              'Automatización (WhatsApp Cloud API)',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: const Text(
              'Próximamente · Estructura de teléfonos, plantillas y servicio '
              'desacoplado ya listos para futuras actualizaciones.',
            ),
            trailing: Chip(
              label: const Text('Fase 2'),
              backgroundColor: scheme.secondaryContainer,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Plantillas editables',
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        templatesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text('Error: $e'),
          data: (templates) => Column(
            children: [
              for (final tpl in templates)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  tpl.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Editar plantilla',
                                onPressed: () =>
                                    _openTemplateEditor(context, ref, tpl),
                                icon: const Icon(Icons.edit_outlined),
                              ),
                            ],
                          ),
                          Text(
                            tpl.body,
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );

    if (embedded) return content;
    return Scaffold(
      appBar: AppBar(title: const Text('Plantillas y WhatsApp')),
      body: SafeArea(child: content),
    );
  }
}
