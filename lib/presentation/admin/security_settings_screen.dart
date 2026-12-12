import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/services/security_service.dart';
import '../../data/providers/app_providers.dart';

class SecuritySettingsView extends ConsumerStatefulWidget {
  const SecuritySettingsView({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<SecuritySettingsView> createState() =>
      _SecuritySettingsViewState();
}

class _SecuritySettingsViewState extends ConsumerState<SecuritySettingsView> {
  bool _biometricSupported = false;

  @override
  void initState() {
    super.initState();
    _checkBiometrics();
  }

  Future<void> _checkBiometrics() async {
    final ok = await ref.read(securityServiceProvider).canUseBiometrics();
    if (mounted) setState(() => _biometricSupported = ok);
  }

  Future<void> _openSetupPinDialog() async {
    final pinCtrl = TextEditingController();
    final confirmCtrl = TextEditingController();
    final questionCtrl = TextEditingController(
      text: '¿Cuál es el nombre de tu primera mascota o ciudad favorita?',
    );
    final answerCtrl = TextEditingController();
    String? error;

    final recoveryCode = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Configurar PIN de seguridad'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: pinCtrl,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'PIN (4 a 6 dígitos) *',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: confirmCtrl,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Confirmar PIN *',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: questionCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Pregunta secreta (recuperación) *',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: answerCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Respuesta secreta *',
                  ),
                ),
                if (error != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    error!,
                    style: TextStyle(color: Theme.of(ctx).colorScheme.error),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () async {
                final pin = pinCtrl.text.trim();
                if (!SecurityService.isValidPinFormat(pin)) {
                  setModalState(
                    () => error = 'El PIN debe tener entre 4 y 6 dígitos.',
                  );
                  return;
                }
                if (pin != confirmCtrl.text.trim()) {
                  setModalState(() => error = 'Los PIN no coinciden.');
                  return;
                }
                if (questionCtrl.text.trim().length < 5) {
                  setModalState(
                    () => error = 'Escribe una pregunta secreta clara.',
                  );
                  return;
                }
                if (answerCtrl.text.trim().length < 2) {
                  setModalState(
                    () => error = 'Escribe una respuesta secreta.',
                  );
                  return;
                }

                final code = await ref.read(securityServiceProvider).setupPin(
                      pin: pin,
                      recoveryAnswer: answerCtrl.text.trim(),
                    );
                await ref.read(adminRepositoryProvider).updateSecuritySettings(
                      securityEnabled: true,
                      recoveryQuestion: questionCtrl.text.trim(),
                    );
                if (ctx.mounted) Navigator.of(ctx).pop(code);
              },
              child: const Text('Activar PIN'),
            ),
          ],
        ),
      ),
    );

    if (recoveryCode != null && mounted) {
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          icon: const Icon(Icons.key_rounded),
          title: const Text('Guarda tu código de recuperación'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Si alguna vez olvidas tu PIN, podrás restablecer el acceso '
                'localmente con tu pregunta secreta o este código de 8 dígitos:',
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(ctx).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SelectableText(
                  recoveryCode,
                  style: Theme.of(ctx).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2,
                      ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton.icon(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: recoveryCode));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Código copiado al portapapeles')),
                );
              },
              icon: const Icon(Icons.copy_rounded),
              label: const Text('Copiar'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Ya lo guardé'),
            ),
          ],
        ),
      );
    }
  }

  Future<void> _disablePin() async {
    final pinCtrl = TextEditingController();
    String? error;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Desactivar bloqueo PIN'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Ingresa tu PIN actual para desactivar el bloqueo.'),
              const SizedBox(height: 12),
              TextField(
                controller: pinCtrl,
                keyboardType: TextInputType.number,
                maxLength: 6,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'PIN actual'),
              ),
              if (error != null)
                Text(
                  error!,
                  style: TextStyle(color: Theme.of(ctx).colorScheme.error),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () async {
                final ok = await ref
                    .read(securityServiceProvider)
                    .verifyPin(pinCtrl.text.trim());
                if (!ok) {
                  setModalState(() => error = 'PIN incorrecto.');
                  return;
                }
                await ref.read(securityServiceProvider).clearSecurity();
                await ref.read(adminRepositoryProvider).updateSecuritySettings(
                      securityEnabled: false,
                      biometricEnabled: false,
                      clearRecoveryQuestion: true,
                    );
                if (ctx.mounted) Navigator.of(ctx).pop();
              },
              child: const Text('Desactivar'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(businessConfigStreamProvider).asData?.value;
    final hideAmounts = ref.watch(privacyHideAmountsProvider);
    final securityEnabled = config?.securityEnabled ?? false;
    final biometricEnabled = config?.biometricEnabled ?? false;
    final autoLockSeconds = config?.autoLockSeconds ?? 60;

    final content = SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      secondary: const Icon(Icons.lock_outline_rounded),
                      title: const Text('Bloqueo de app con PIN'),
                      subtitle: Text(
                        securityEnabled
                            ? 'Activo · Protege el ingreso con PIN y recuperación local'
                            : 'Desactivado · Opcional para proteger ganancias y comprobantes',
                      ),
                      value: securityEnabled,
                      onChanged: (val) =>
                          val ? _openSetupPinDialog() : _disablePin(),
                    ),
                    if (securityEnabled) ...[
                      const Divider(height: 1),
                      SwitchListTile(
                        secondary: const Icon(Icons.fingerprint_rounded),
                        title: const Text('Desbloqueo con Biometría'),
                        subtitle: Text(
                          _biometricSupported
                              ? 'Huella digital o Face ID del dispositivo'
                              : 'Disponible al instalar en un móvil/tablet con sensor biométrico',
                        ),
                        value: biometricEnabled,
                        onChanged: (val) => ref
                            .read(adminRepositoryProvider)
                            .updateSecuritySettings(biometricEnabled: val),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.timer_outlined),
                        title: const Text('Tiempo de auto-bloqueo'),
                        subtitle: const Text(
                          'Al salir o minimizar la aplicación',
                        ),
                        trailing: DropdownButton<int>(
                          value: [0, 60, 300].contains(autoLockSeconds)
                              ? autoLockSeconds
                              : 60,
                          underline: const SizedBox.shrink(),
                          items: const [
                            DropdownMenuItem(value: 0, child: Text('Inmediato')),
                            DropdownMenuItem(value: 60, child: Text('1 minuto')),
                            DropdownMenuItem(
                              value: 300,
                              child: Text('5 minutos'),
                            ),
                          ],
                          onChanged: (val) {
                            if (val == null) return;
                            ref
                                .read(adminRepositoryProvider)
                                .updateSecuritySettings(autoLockSeconds: val);
                          },
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.phonelink_lock_rounded),
                        title: const Text('Probar pantalla de bloqueo ahora'),
                        subtitle: const Text(
                          'Bloquea inmediatamente para verificar tu PIN',
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => ref.read(appLockProvider.notifier).lock(),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Card(
                child: SwitchListTile(
                  secondary: Icon(
                    hideAmounts
                        ? Icons.visibility_off_rounded
                        : Icons.visibility_rounded,
                  ),
                  title: const Text('Modo Privacidad (Ocultar montos 👁️)'),
                  subtitle: const Text(
                    'Enmascara montos en USD con \$•••• cuando muestres la app frente a un cliente',
                  ),
                  value: hideAmounts,
                  onChanged: (_) =>
                      ref.read(privacyHideAmountsProvider.notifier).toggle(),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (widget.embedded) return content;
    return Scaffold(
      appBar: AppBar(title: const Text('Seguridad y Privacidad')),
      body: SafeArea(child: content),
    );
  }
}
