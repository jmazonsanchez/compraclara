import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../data/providers/app_providers.dart';

class BankAccountsView extends ConsumerWidget {
  const BankAccountsView({super.key, this.embedded = false});

  final bool embedded;

  Future<void> _openEditor(
    BuildContext context,
    WidgetRef ref, {
    BankAccountRow? existing,
  }) async {
    final formKey = GlobalKey<FormState>();
    final bankCtrl = TextEditingController(text: existing?.bankName ?? '');
    final numberCtrl =
        TextEditingController(text: existing?.accountNumber ?? '');
    final holderCtrl = TextEditingController(text: existing?.holderName ?? '');
    final docCtrl = TextEditingController(text: existing?.holderIdDoc ?? '');
    var accountType = existing?.accountType ?? 'Ahorros';
    var isPrimary = existing?.isPrimary ?? false;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: Text(
            existing == null
                ? 'Nueva cuenta bancaria'
                : 'Editar cuenta bancaria',
          ),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: bankCtrl,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Banco *',
                      hintText: 'Ej. Banco Pichincha / Produbanco',
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Requerido' : null,
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: accountType,
                    decoration:
                        const InputDecoration(labelText: 'Tipo de cuenta'),
                    items: const [
                      DropdownMenuItem(value: 'Ahorros', child: Text('Ahorros')),
                      DropdownMenuItem(
                        value: 'Corriente',
                        child: Text('Corriente'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) setModalState(() => accountType = v);
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: numberCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Número de cuenta *',
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Requerido' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: holderCtrl,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Titular de la cuenta *',
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Requerido' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: docCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Cédula / RUC (opcional)',
                    ),
                  ),
                  const SizedBox(height: 8),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: isPrimary,
                    title: const Text('Cuenta principal para transferencias'),
                    onChanged: (v) =>
                        setModalState(() => isPrimary = v ?? false),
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
                await ref.read(adminRepositoryProvider).saveBankAccount(
                      id: existing?.id,
                      bankName: bankCtrl.text,
                      accountType: accountType,
                      accountNumber: numberCtrl.text,
                      holderName: holderCtrl.text,
                      holderIdDoc: docCtrl.text,
                      isPrimary: isPrimary,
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

  String _formatCopyText(BankAccountRow account) {
    final buffer = StringBuffer()
      ..writeln('Banco: ${account.bankName}')
      ..writeln('Tipo: ${account.accountType}')
      ..writeln('Cuenta: ${account.accountNumber}')
      ..writeln('Titular: ${account.holderName}');
    if (account.holderIdDoc != null && account.holderIdDoc!.isNotEmpty) {
      buffer.writeln('C.I./RUC: ${account.holderIdDoc}');
    }
    return buffer.toString().trim();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsAsync = ref.watch(activeBankAccountsProvider);
    final scheme = Theme.of(context).colorScheme;

    final body = Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Se incluyen en mensajes WhatsApp y notas de venta pendientes.',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ),
              const SizedBox(width: 10),
              FilledButton.icon(
                onPressed: () => _openEditor(context, ref),
                icon: const Icon(Icons.add_rounded),
                label: const Text('Agregar'),
              ),
            ],
          ),
        ),
        Expanded(
          child: accountsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error: $e')),
            data: (accounts) {
              if (accounts.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.account_balance_outlined,
                          size: 48,
                          color: scheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 10),
                        const Text('Aún no registras cuentas bancarias'),
                        const SizedBox(height: 10),
                        FilledButton.tonalIcon(
                          onPressed: () => _openEditor(context, ref),
                          icon: const Icon(Icons.add_rounded),
                          label: const Text('Registrar primera cuenta'),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                itemCount: accounts.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, idx) {
                  final acc = accounts[idx];
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.account_balance_rounded,
                                color: scheme.primary,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '${acc.bankName} · ${acc.accountType}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                              if (acc.isPrimary)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: scheme.primaryContainer,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    'Principal',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                          color: scheme.onPrimaryContainer,
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Cuenta: ${acc.accountNumber}',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          Text('Titular: ${acc.holderName}'),
                          if (acc.holderIdDoc != null &&
                              acc.holderIdDoc!.isNotEmpty)
                            Text('C.I./RUC: ${acc.holderIdDoc}'),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              FilledButton.tonalIcon(
                                onPressed: () {
                                  Clipboard.setData(
                                    ClipboardData(text: _formatCopyText(acc)),
                                  );
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Datos bancarios copiados'),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.copy_rounded, size: 16),
                                label: const Text('Copiar datos'),
                              ),
                              if (!acc.isPrimary)
                                OutlinedButton(
                                  onPressed: () => ref
                                      .read(adminRepositoryProvider)
                                      .setPrimaryBankAccount(acc.id),
                                  child: const Text('Marcar principal'),
                                ),
                              IconButton(
                                tooltip: 'Editar',
                                onPressed: () =>
                                    _openEditor(context, ref, existing: acc),
                                icon: const Icon(Icons.edit_outlined),
                              ),
                              IconButton(
                                tooltip: 'Eliminar',
                                onPressed: () async {
                                  await ref
                                      .read(adminRepositoryProvider)
                                      .softDeleteBankAccount(acc.id);
                                  ref.invalidate(trashSnapshotProvider);
                                },
                                icon: Icon(
                                  Icons.delete_outline_rounded,
                                  color: scheme.error,
                                ),
                              ),
                            ],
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

    if (embedded) return body;
    return Scaffold(
      appBar: AppBar(title: const Text('Cuentas Bancarias')),
      body: SafeArea(child: body),
    );
  }
}
