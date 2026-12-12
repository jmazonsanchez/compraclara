import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../data/providers/app_providers.dart';

class CustomersView extends ConsumerStatefulWidget {
  const CustomersView({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<CustomersView> createState() => _CustomersViewState();
}

class _CustomersViewState extends ConsumerState<CustomersView> {
  String _query = '';

  Future<void> _openEditor({CustomerRow? existing}) async {
    final config = ref.read(businessConfigStreamProvider).asData?.value;
    final defaultCode = config?.phoneCountryCode ?? '+593';

    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final codeCtrl = TextEditingController(
      text: existing?.phoneCountryCode ?? defaultCode,
    );
    final phoneCtrl = TextEditingController(text: existing?.phoneNumber ?? '');
    final emailCtrl = TextEditingController(text: existing?.email ?? '');
    final addressCtrl = TextEditingController(text: existing?.address ?? '');
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(existing == null ? 'Nuevo cliente' : 'Editar cliente'),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nameCtrl,
                  autofocus: true,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Nombre del cliente *',
                    prefixIcon: Icon(Icons.person_outline_rounded),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'El nombre es obligatorio'
                      : null,
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    SizedBox(
                      width: 86,
                      child: TextFormField(
                        controller: codeCtrl,
                        decoration: const InputDecoration(labelText: 'Prefijo'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: phoneCtrl,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'WhatsApp (opcional)',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Correo electrónico (opcional)',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: addressCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Dirección de entrega (opcional)',
                    prefixIcon: Icon(Icons.location_on_outlined),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: notesCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Notas (opcional)',
                  ),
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
              if (!formKey.currentState!.validate()) return;
              await ref.read(adminRepositoryProvider).saveCustomer(
                    id: existing?.id,
                    name: nameCtrl.text,
                    phoneCountryCode: codeCtrl.text.trim().isEmpty
                        ? defaultCode
                        : codeCtrl.text.trim(),
                    phoneNumber: phoneCtrl.text,
                    email: emailCtrl.text,
                    address: addressCtrl.text,
                    notes: notesCtrl.text,
                  );
              if (ctx.mounted) Navigator.of(ctx).pop();
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final customersAsync = ref.watch(activeCustomersProvider);
    final scheme = Theme.of(context).colorScheme;

    final body = Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Buscar por nombre o teléfono...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                  onChanged: (v) => setState(() => _query = v.trim()),
                ),
              ),
              const SizedBox(width: 10),
              FilledButton.icon(
                onPressed: () => _openEditor(),
                icon: const Icon(Icons.person_add_alt_1_rounded),
                label: const Text('Nuevo'),
              ),
            ],
          ),
        ),
        Expanded(
          child: customersAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error: $e')),
            data: (customers) {
              final q = _query.toLowerCase();
              final filtered = q.isEmpty
                  ? customers
                  : customers
                      .where(
                        (c) =>
                            c.name.toLowerCase().contains(q) ||
                            (c.phoneNumber ?? '').toLowerCase().contains(q) ||
                            (c.email ?? '').toLowerCase().contains(q),
                      )
                      .toList();

              if (filtered.isEmpty) {
                return Center(
                  child: Text(
                    customers.isEmpty
                        ? 'Aún no tienes clientes registrados.'
                        : 'Sin resultados para "$_query".',
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                itemCount: filtered.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, idx) {
                  final c = filtered[idx];
                  final subtitleParts = <String>[
                    if (c.phoneNumber != null && c.phoneNumber!.isNotEmpty)
                      '${c.phoneCountryCode} ${c.phoneNumber}',
                    if (c.email != null && c.email!.isNotEmpty) c.email!,
                    if (c.address != null && c.address!.isNotEmpty) c.address!,
                  ];
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: scheme.secondaryContainer,
                        foregroundColor: scheme.onSecondaryContainer,
                        child: Text(
                          c.name.substring(0, 1).toUpperCase(),
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      title: Text(
                        c.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: subtitleParts.isEmpty
                          ? const Text('Sin datos de contacto adicionales')
                          : Text(subtitleParts.join(' · ')),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Editar',
                            onPressed: () => _openEditor(existing: c),
                            icon: const Icon(Icons.edit_outlined),
                          ),
                          IconButton(
                            tooltip: 'Eliminar',
                            onPressed: () async {
                              await ref
                                  .read(adminRepositoryProvider)
                                  .softDeleteCustomer(c.id);
                              ref.invalidate(trashSnapshotProvider);
                            },
                            icon: Icon(
                              Icons.delete_outline_rounded,
                              color: scheme.error,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );

    if (widget.embedded) return body;
    return Scaffold(
      appBar: AppBar(title: const Text('Directorio de Clientes')),
      body: SafeArea(child: body),
    );
  }
}
