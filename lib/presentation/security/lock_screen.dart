import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/security_service.dart';
import '../../data/providers/app_providers.dart';
import '../widgets/company_logo_avatar.dart';

/// Pantalla de desbloqueo local por PIN (4–6 dígitos), Biometría y
/// recuperación local mediante pregunta secreta o código de 8 dígitos.
class LockScreen extends ConsumerStatefulWidget {
  const LockScreen({super.key});

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> {
  String _pin = '';
  String? _error;
  bool _checking = false;
  bool _biometricAvailable = false;

  @override
  void initState() {
    super.initState();
    _initBiometrics();
  }

  Future<void> _initBiometrics() async {
    final config = ref.read(businessConfigStreamProvider).asData?.value;
    final bioEnabled = config?.biometricEnabled ?? false;
    if (!bioEnabled) return;
    final available = await ref.read(securityServiceProvider).canUseBiometrics();
    if (!mounted) return;
    setState(() => _biometricAvailable = available);
  }

  void _appendDigit(String digit) {
    if (_pin.length >= 6 || _checking) return;
    setState(() {
      _pin += digit;
      _error = null;
    });
  }

  void _backspace() {
    if (_pin.isEmpty || _checking) return;
    setState(() {
      _pin = _pin.substring(0, _pin.length - 1);
      _error = null;
    });
  }

  Future<void> _verifyPin() async {
    if (!SecurityService.isValidPinFormat(_pin)) {
      setState(() => _error = 'Ingresa tu PIN de 4 a 6 dígitos');
      return;
    }
    setState(() => _checking = true);
    final ok = await ref.read(securityServiceProvider).verifyPin(_pin);
    if (!mounted) return;
    if (ok) {
      ref.read(appLockProvider.notifier).unlock();
    } else {
      setState(() {
        _pin = '';
        _error = 'PIN incorrecto. Intenta nuevamente.';
        _checking = false;
      });
    }
  }

  Future<void> _tryBiometric() async {
    setState(() => _checking = true);
    final ok =
        await ref.read(securityServiceProvider).authenticateWithBiometrics();
    if (!mounted) return;
    setState(() => _checking = false);
    if (ok) {
      ref.read(appLockProvider.notifier).unlock();
    } else {
      setState(() => _error = 'Autenticación biométrica cancelada.');
    }
  }

  Future<void> _openRecoveryDialog() async {
    final config = ref.read(businessConfigStreamProvider).asData?.value;
    final question = config?.securityRecoveryQuestion ??
        'Responde tu pregunta secreta o usa tu código de 8 dígitos';
    final answerCtrl = TextEditingController();
    final newPinCtrl = TextEditingController();
    var useCode = false;
    String? dialogError;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Recuperar acceso'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: false, label: Text('Pregunta')),
                    ButtonSegment(value: true, label: Text('Código 8 díg.')),
                  ],
                  selected: {useCode},
                  onSelectionChanged: (s) => setModalState(() {
                    useCode = s.first;
                    dialogError = null;
                    answerCtrl.clear();
                  }),
                ),
                const SizedBox(height: 12),
                if (!useCode) ...[
                  Text(
                    question,
                    style: Theme.of(ctx).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 8),
                ],
                TextField(
                  controller: answerCtrl,
                  decoration: InputDecoration(
                    labelText: useCode
                        ? 'Código de recuperación (XXXX-XXXX)'
                        : 'Tu respuesta secreta',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: newPinCtrl,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Nuevo PIN (4 a 6 dígitos)',
                  ),
                ),
                if (dialogError != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    dialogError!,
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
                final sec = ref.read(securityServiceProvider);
                final verified = useCode
                    ? await sec.verifyRecoveryCode(answerCtrl.text)
                    : await sec.verifyRecoveryAnswer(answerCtrl.text);
                if (!verified) {
                  setModalState(() {
                    dialogError = useCode
                        ? 'Código de recuperación inválido.'
                        : 'Respuesta secreta incorrecta.';
                  });
                  return;
                }
                if (!SecurityService.isValidPinFormat(newPinCtrl.text.trim())) {
                  setModalState(() {
                    dialogError = 'El nuevo PIN debe tener 4 a 6 dígitos.';
                  });
                  return;
                }
                await sec.updatePinOnly(newPinCtrl.text.trim());
                if (ctx.mounted) Navigator.of(ctx).pop();
                if (mounted) {
                  ref.read(appLockProvider.notifier).unlock();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('PIN restablecido correctamente.'),
                    ),
                  );
                }
              },
              child: const Text('Restablecer PIN'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(businessConfigStreamProvider).asData?.value;
    final scheme = Theme.of(context).colorScheme;
    final size = MediaQuery.sizeOf(context);
    final isWideLowHeight = size.width >= 600 && size.height < 540;

    final header = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CompanyLogoAvatar(
          logoPath: config?.logoPath,
          size: 64,
          borderRadius: 18,
        ),
        const SizedBox(height: 12),
        Text(
          (config?.companyName.isNotEmpty ?? false)
              ? config!.companyName
              : AppConstants.appName,
          textAlign: TextAlign.center,
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          'Ingresa tu PIN para continuar',
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(6, (i) {
            final filled = i < _pin.length;
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 6),
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: filled ? scheme.primary : scheme.surfaceContainerHigh,
                border: Border.all(
                  color: filled ? scheme.primary : scheme.outlineVariant,
                ),
              ),
            );
          }),
        ),
        if (_error != null) ...[
          const SizedBox(height: 10),
          Text(
            _error!,
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: scheme.error, fontWeight: FontWeight.w600),
          ),
        ],
        const SizedBox(height: 10),
        TextButton(
          onPressed: _openRecoveryDialog,
          child: const Text('¿Olvidaste tu PIN?'),
        ),
      ],
    );

    final keypad = SizedBox(
      width: 268,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final row in const [
            ['1', '2', '3'],
            ['4', '5', '6'],
            ['7', '8', '9'],
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (final digit in row)
                    _PinKey(label: digit, onTap: () => _appendDigit(digit)),
                ],
              ),
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _biometricAvailable
                  ? _PinIconKey(
                      icon: Icons.fingerprint_rounded,
                      tooltip: 'Desbloquear con biometría',
                      onTap: _tryBiometric,
                    )
                  : _PinIconKey(
                      icon: Icons.backspace_outlined,
                      tooltip: 'Borrar',
                      onTap: _backspace,
                    ),
              _PinKey(label: '0', onTap: () => _appendDigit('0')),
              _PinIconKey(
                icon: Icons.check_rounded,
                tooltip: 'Entrar',
                highlighted: _pin.length >= 4,
                onTap: _verifyPin,
              ),
            ],
          ),
          if (_biometricAvailable) ...[
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: _backspace,
              icon: const Icon(Icons.backspace_outlined, size: 18),
              label: const Text('Borrar dígito'),
            ),
          ],
        ],
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: isWideLowHeight
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Flexible(child: header),
                      const SizedBox(width: 32),
                      keypad,
                    ],
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      header,
                      const SizedBox(height: 16),
                      keypad,
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _PinKey extends StatelessWidget {
  const _PinKey({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 68,
      height: 54,
      child: FilledButton.tonal(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: scheme.surfaceContainerHigh,
          foregroundColor: scheme.onSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class _PinIconKey extends StatelessWidget {
  const _PinIconKey({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.highlighted = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: tooltip,
      child: SizedBox(
        width: 68,
        height: 54,
        child: FilledButton(
          onPressed: onTap,
          style: FilledButton.styleFrom(
            backgroundColor:
                highlighted ? scheme.primary : scheme.surfaceContainer,
            foregroundColor:
                highlighted ? scheme.onPrimary : scheme.onSurfaceVariant,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            padding: EdgeInsets.zero,
          ),
          child: Icon(icon),
        ),
      ),
    );
  }
}
