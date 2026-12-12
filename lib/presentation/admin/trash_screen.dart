import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/utils/date_formatter.dart';
import '../../data/providers/app_providers.dart';

class TrashView extends ConsumerWidget {
  const TrashView({super.key, this.embedded = false});

  final bool embedded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trashAsync = ref.watch(trashSnapshotProvider);
    final scheme = Theme.of(context).colorScheme;

    Future<void> runRestore(Future<void> Function() action, String label) async {
      try {
        await action();
        ref.read(dataRevisionProvider.notifier).bump();
        ref.invalidate(trashSnapshotProvider);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('"$label" restaurado correctamente.')),
          );
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                e
                    .toString()
                    .replaceFirst('Bad state: ', '')
                    .replaceFirst('Invalid argument(s): ', ''),
              ),
            ),
          );
        }
      }
    }

    final content = trashAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error al cargar papelera: $e')),
      data: (trash) {
        if (trash.totalCount == 0) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.delete_sweep_outlined,
                    size: 52,
                    color: scheme.onSurfaceVariant,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'La papelera está vacía',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Los elementos eliminados lógicamente aparecerán aquí para restaurarlos si lo necesitas.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          );
        }

        final repo = ref.read(adminRepositoryProvider);
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (trash.categories.isNotEmpty) ...[
              _SectionHeader(title: 'Categorías (${trash.categories.length})'),
              for (final c in trash.categories)
                _TrashTile(
                  icon: Icons.category_outlined,
                  title: c.name,
                  subtitle:
                      'Eliminado: ${DateFormatter.formatIsoDate(c.deletedAt)}',
                  onRestore: () => runRestore(
                    () => repo.restoreCategory(c.id),
                    c.name,
                  ),
                ),
            ],
            if (trash.bankAccounts.isNotEmpty) ...[
              _SectionHeader(
                title: 'Cuentas Bancarias (${trash.bankAccounts.length})',
              ),
              for (final b in trash.bankAccounts)
                _TrashTile(
                  icon: Icons.account_balance_outlined,
                  title: '${b.bankName} · ${b.accountNumber}',
                  subtitle:
                      'Eliminado: ${DateFormatter.formatIsoDate(b.deletedAt)}',
                  onRestore: () => runRestore(
                    () => repo.restoreBankAccount(b.id),
                    b.bankName,
                  ),
                ),
            ],
            if (trash.customers.isNotEmpty) ...[
              _SectionHeader(title: 'Clientes (${trash.customers.length})'),
              for (final c in trash.customers)
                _TrashTile(
                  icon: Icons.person_outline_rounded,
                  title: c.name,
                  subtitle:
                      'Eliminado: ${DateFormatter.formatIsoDate(c.deletedAt)}',
                  onRestore: () => runRestore(
                    () => repo.restoreCustomer(c.id),
                    c.name,
                  ),
                ),
            ],
            if (trash.purchases.isNotEmpty) ...[
              _SectionHeader(
                title: 'Ingresos de Stock (${trash.purchases.length})',
              ),
              for (final p in trash.purchases)
                _TrashTile(
                  icon: Icons.inventory_2_outlined,
                  title: p.name,
                  subtitle:
                      'Eliminado: ${DateFormatter.formatIsoDate(p.deletedAt)}',
                  onRestore: () => runRestore(
                    () => repo.restorePurchase(p.id),
                    p.name,
                  ),
                ),
            ],
            if (trash.products.isNotEmpty) ...[
              _SectionHeader(title: 'Productos (${trash.products.length})'),
              for (final p in trash.products)
                _TrashTile(
                  icon: Icons.checkroom_outlined,
                  title: p.name,
                  subtitle:
                      'Eliminado: ${DateFormatter.formatIsoDate(p.deletedAt)}',
                  onRestore: () => runRestore(
                    () => repo.restoreProduct(p.id),
                    p.name,
                  ),
                ),
            ],
          ],
        );
      },
    );

    if (embedded) return content;
    return Scaffold(
      appBar: AppBar(title: const Text('Papelera')),
      body: SafeArea(child: content),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 6),
      child: Text(
        title,
        style: Theme.of(context)
            .textTheme
            .titleSmall
            ?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _TrashTile extends StatelessWidget {
  const _TrashTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onRestore,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onRestore;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Card(
        child: ListTile(
          leading: Icon(icon),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(subtitle),
          trailing: FilledButton.tonalIcon(
            onPressed: onRestore,
            icon: const Icon(Icons.restore_rounded, size: 18),
            label: const Text('Restaurar'),
          ),
        ),
      ),
    );
  }
}
