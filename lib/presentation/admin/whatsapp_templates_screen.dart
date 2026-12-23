import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../data/database/app_database.dart';
import '../../data/providers/app_providers.dart';

class WhatsAppTemplatesView extends ConsumerStatefulWidget {
  const WhatsAppTemplatesView({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<WhatsAppTemplatesView> createState() =>
      _WhatsAppTemplatesViewState();
}

class _WhatsAppTemplatesViewState extends ConsumerState<WhatsAppTemplatesView> {
  String _moduleFilter = 'TODAS';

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

  Future<void> _openTemplateEditor({MessageTemplateRow? template}) async {
    final isNew = template == null;
    final titleCtrl = TextEditingController(text: template?.title ?? '');
    final bodyCtrl = TextEditingController(text: template?.body ?? '');
    var targetModule = template?.targetModule ?? TemplateModule.cobros;
    var isActive = template?.isActive ?? true;
    String? errorText;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: Text(
            isNew
                ? 'Nueva plantilla de WhatsApp'
                : 'Editar plantilla',
          ),
          content: SizedBox(
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: titleCtrl,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Título de la plantilla *',
                      hintText: 'Ej. Recordatorio amable de pago',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Módulo donde se mostrará *',
                    style: Theme.of(ctx)
                        .textTheme
                        .labelLarge
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment(
                        value: TemplateModule.ventas,
                        icon: Icon(Icons.point_of_sale_outlined, size: 16),
                        label: Text('Ventas'),
                      ),
                      ButtonSegment(
                        value: TemplateModule.cobros,
                        icon: Icon(Icons.request_quote_outlined, size: 16),
                        label: Text('Cobros'),
                      ),
                      ButtonSegment(
                        value: TemplateModule.ambos,
                        icon: Icon(Icons.all_inclusive_rounded, size: 16),
                        label: Text('Ambos'),
                      ),
                    ],
                    selected: {targetModule},
                    onSelectionChanged: (v) =>
                        setModalState(() => targetModule = v.first),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: bodyCtrl,
                    maxLines: 6,
                    decoration: const InputDecoration(
                      labelText: 'Cuerpo del mensaje *',
                      hintText:
                          'Hola {cliente}, te saludamos de *{negocio}*...',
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
                    subtitle: const Text(
                      'Solo las plantillas activas aparecen en el botón de WhatsApp',
                    ),
                    value: isActive,
                    onChanged: (v) => setModalState(() => isActive = v),
                  ),
                  if (errorText != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      errorText!,
                      style: TextStyle(color: Theme.of(ctx).colorScheme.error),
                    ),
                  ],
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
                if (titleCtrl.text.trim().isEmpty) {
                  setModalState(
                    () => errorText = 'Ingresa un título para la plantilla.',
                  );
                  return;
                }
                if (bodyCtrl.text.trim().isEmpty) {
                  setModalState(
                    () => errorText = 'Ingresa el cuerpo del mensaje.',
                  );
                  return;
                }
                try {
                  final repo = ref.read(adminRepositoryProvider);
                  if (isNew) {
                    await repo.createMessageTemplate(
                      title: titleCtrl.text,
                      body: bodyCtrl.text,
                      targetModule: targetModule,
                      isActive: isActive,
                    );
                  } else {
                    await repo.updateMessageTemplate(
                      id: template.id,
                      title: titleCtrl.text,
                      body: bodyCtrl.text,
                      targetModule: targetModule,
                      isActive: isActive,
                    );
                  }
                  if (ctx.mounted) Navigator.of(ctx).pop();
                } catch (e) {
                  setModalState(
                    () => errorText = e
                        .toString()
                        .replaceFirst('Invalid argument(s): ', '')
                        .replaceFirst('Bad state: ', ''),
                  );
                }
              },
              child: Text(isNew ? 'Crear plantilla' : 'Guardar'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDeleteTemplate(MessageTemplateRow tpl) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.delete_outline_rounded),
        title: const Text('Eliminar plantilla'),
        content: Text(
          '¿Seguro que deseas eliminar la plantilla "${tpl.title}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(adminRepositoryProvider).deleteMessageTemplate(tpl.id);
    }
  }

  Color _moduleChipBg(ColorScheme scheme, String module) => switch (module) {
        TemplateModule.ventas => scheme.secondaryContainer,
        TemplateModule.cobros => scheme.primaryContainer,
        _ => scheme.tertiaryContainer,
      };

  Color _moduleChipFg(ColorScheme scheme, String module) => switch (module) {
        TemplateModule.ventas => scheme.onSecondaryContainer,
        TemplateModule.cobros => scheme.onPrimaryContainer,
        _ => scheme.onTertiaryContainer,
      };

  @override
  Widget build(BuildContext context) {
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
                        'WhatsApp Asistido por Módulo',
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
                  'Asigna cada plantilla a Ventas, Cobros o Ambos para que el '
                  'botón de WhatsApp muestre únicamente los mensajes de cada módulo.',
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
        Row(
          children: [
            Expanded(
              child: Text(
                'Plantillas de mensajes',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            FilledButton.icon(
              onPressed: () => _openTemplateEditor(),
              icon: const Icon(Icons.add_rounded, size: 18),
              label: const Text('Nueva'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final f in const [
                ('TODAS', 'Todas'),
                (TemplateModule.ventas, 'Ventas'),
                (TemplateModule.cobros, 'Cobros'),
                (TemplateModule.ambos, 'Ambos'),
              ])
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    label: Text(f.$2),
                    selected: _moduleFilter == f.$1,
                    onSelected: (_) => setState(() => _moduleFilter = f.$1),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        templatesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text('Error: $e'),
          data: (templates) {
            final filtered = templates.where((t) {
              if (_moduleFilter == 'TODAS') return true;
              return t.targetModule == _moduleFilter;
            }).toList();

            if (filtered.isEmpty) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    'No hay plantillas configuradas en este filtro.',
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                ),
              );
            }

            return Column(
              children: [
                for (final tpl in filtered)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        tpl.title,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                      const SizedBox(height: 4),
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 4,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: _moduleChipBg(
                                                scheme,
                                                tpl.targetModule,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(999),
                                            ),
                                            child: Text(
                                              'Módulo: ${TemplateModule.shortLabel(tpl.targetModule)}',
                                              style: TextStyle(
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w700,
                                                color: _moduleChipFg(
                                                  scheme,
                                                  tpl.targetModule,
                                                ),
                                              ),
                                            ),
                                          ),
                                          if (!tpl.isActive)
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 2,
                                              ),
                                              decoration: BoxDecoration(
                                                color: scheme
                                                    .surfaceContainerHighest,
                                                borderRadius:
                                                    BorderRadius.circular(999),
                                              ),
                                              child: Text(
                                                'Inactiva',
                                                style: TextStyle(
                                                  fontSize: 11.5,
                                                  color:
                                                      scheme.onSurfaceVariant,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Editar plantilla',
                                  onPressed: () =>
                                      _openTemplateEditor(template: tpl),
                                  icon: const Icon(Icons.edit_outlined),
                                ),
                                if (!MessageTemplateKey.isBuiltIn(
                                  tpl.templateKey,
                                ))
                                  IconButton(
                                    tooltip: 'Eliminar plantilla',
                                    onPressed: () =>
                                        _confirmDeleteTemplate(tpl),
                                    icon: Icon(
                                      Icons.delete_outline_rounded,
                                      color: scheme.error,
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 6),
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
            );
          },
        ),
      ],
    );

    if (widget.embedded) return content;
    return Scaffold(
      appBar: AppBar(title: const Text('Plantillas y WhatsApp')),
      body: SafeArea(child: content),
    );
  }
}
