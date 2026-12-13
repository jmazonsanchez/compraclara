import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/countries.dart';
import '../../core/services/media_storage_service.dart';
import '../../data/providers/app_providers.dart';
import '../widgets/company_logo_avatar.dart';
import '../theme/app_theme.dart';

/// Configuración inicial única al abrir CompraClara por primera vez en un dispositivo:
/// - Paso 0: Pantalla de presentación y bienvenida con botón **Comenzar**.
/// - Paso 1: Formulario de identidad del negocio y selección de tema pastel.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key, this.initialStep = 0});

  final int initialStep;

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _dialCodeCtrl = TextEditingController(
    text: AppConstants.defaultPhoneCountryCode,
  );
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _socialCtrl = TextEditingController();
  final _picker = ImagePicker();

  late int _step;
  CountryDialOption _selectedCountry = kCountryDialOptions.first; // Ecuador +593
  AppPastelPalette _selectedPalette = AppPastelPalette.pastelRose;
  ThemeMode _selectedMode = ThemeMode.system;

  Uint8List? _logoPreviewBytes;
  String? _savedLogoPath;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _step = widget.initialStep.clamp(0, 1);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _dialCodeCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    _socialCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickLogo() async {
    try {
      final picked = await _picker.pickImage(source: ImageSource.gallery);
      if (picked == null) return;
      final rawBytes = await picked.readAsBytes();
      final compressed = MediaStorageService.compressImageBytes(rawBytes);
      setState(() => _logoPreviewBytes = compressed);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo cargar el logo: $e')),
      );
    }
  }

  Future<void> _applyLiveTheme(
    AppPastelPalette palette,
    ThemeMode mode,
  ) async {
    setState(() {
      _selectedPalette = palette;
      _selectedMode = mode;
    });
    await ref.read(adminRepositoryProvider).updateTheme(
          themeMode: AppTheme.serializeThemeMode(mode),
          themePaletteId: palette.id,
        );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      if (_logoPreviewBytes != null) {
        _savedLogoPath = await ref.read(mediaStorageProvider).saveCompressedImage(
              rawBytes: _logoPreviewBytes!,
              folder: MediaFolder.logo,
              customFileName: 'company_logo.jpg',
            );
        CompanyLogoAvatar.invalidateCache();
        CompanyLogoAvatar.primeCache(_savedLogoPath!, _logoPreviewBytes!);
      }
      await ref.read(adminRepositoryProvider).completeOnboarding(
            companyName: _nameCtrl.text.trim(),
            logoPath: _savedLogoPath,
            countryName: _selectedCountry.name,
            phoneCountryCode: _dialCodeCtrl.text.trim(),
            phoneNumber: _phoneCtrl.text.trim(),
            address: _addressCtrl.text.trim(),
            socialLinks: _socialCtrl.text.trim(),
            themeMode: AppTheme.serializeThemeMode(_selectedMode),
            themePaletteId: _selectedPalette.id,
          );
      ref.invalidate(appBootstrapProvider);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al guardar configuración: $e')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _importBackupFromOnboarding() async {
    final picked = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['zip'],
    );
    if (picked.isEmpty) return;
    final bytes = await picked.first.xFile.readAsBytes();
    if (bytes.isEmpty) return;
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
            'Respaldo restaurado (${res.restoredRecords} registros y ${res.restoredMediaFiles} fotos).',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo importar respaldo: $e')),
      );
    }
  }

  Widget _buildWelcomeStep(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final size = MediaQuery.sizeOf(context);
    final isWide = size.width >= 720;

    final heroSection = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment:
          isWide ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: scheme.primaryContainer.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.offline_pin_outlined,
                size: 16,
                color: scheme.onPrimaryContainer,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  '100% local · Sin internet',
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: scheme.onPrimaryContainer,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Container(
          width: 108,
          height: 108,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: scheme.primary.withValues(alpha: 0.22),
                blurRadius: 26,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Image.asset(
              'assets/images/app_logo.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'Bienvenido a ${AppConstants.appName}',
          textAlign: isWide ? TextAlign.start : TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
              ),
        ),
        const SizedBox(height: 10),
        Text(
          'Registra cada compra de stock por lote, controla tus existencias en tiempo real, gestiona ventas con abonos y conoce tus ganancias reales en USD sin complicaciones.',
          textAlign: isWide ? TextAlign.start : TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: scheme.onSurfaceVariant,
                height: 1.45,
              ),
        ),
      ],
    );

    final highlights = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: const [
        _WelcomeFeatureTile(
          icon: Icons.inventory_2_outlined,
          title: 'Ingreso de Stock e Inventario',
          subtitle:
              'Organiza cada compra de stock por separado, controla existencias y genera catálogos PDF sin mostrar costos.',
        ),
        SizedBox(height: 10),
        _WelcomeFeatureTile(
          icon: Icons.point_of_sale_rounded,
          title: 'Ventas Multi-Compra y Abonos',
          subtitle:
              'Envío a domicilio aparte, abonos parciales con recordatorios, comprobantes y envío asistido a WhatsApp.',
        ),
        SizedBox(height: 10),
        _WelcomeFeatureTile(
          icon: Icons.pie_chart_outline_rounded,
          title: 'Ganancias Claras y Seguridad',
          subtitle:
              'Punto de equilibrio y métricas por compra, bloqueo con PIN, Modo Privacidad y respaldos .zip.',
        ),
      ],
    );

    final actions = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          onPressed: () => setState(() => _step = 1),
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(54),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          icon: const Icon(Icons.arrow_forward_rounded),
          iconAlignment: IconAlignment.end,
          label: const Text(
            'Comenzar',
            style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: _importBackupFromOnboarding,
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(46),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          icon: const Icon(Icons.upload_file_rounded, size: 20),
          label: const Text(
            '¿Ya tienes respaldo? Importar .zip',
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );

    return Center(
      key: const ValueKey('onboarding_welcome_step'),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: isWide ? 940 : 520),
          child: isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 5,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          heroSection,
                          const SizedBox(height: 26),
                          actions,
                        ],
                      ),
                    ),
                    const SizedBox(width: 32),
                    Expanded(
                      flex: 5,
                      child: highlights,
                    ),
                  ],
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    heroSection,
                    const SizedBox(height: 24),
                    highlights,
                    const SizedBox(height: 24),
                    actions,
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildIdentityStep(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      key: const ValueKey('onboarding_identity_step'),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 580),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    IconButton.filledTonal(
                      tooltip: 'Volver a bienvenida',
                      onPressed: () => setState(() => _step = 0),
                      icon: const Icon(Icons.arrow_back_rounded),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Configura tu negocio',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            'Se solicita una sola vez en este dispositivo.',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Identidad de tu negocio',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            InkWell(
                              onTap: _pickLogo,
                              borderRadius: BorderRadius.circular(18),
                              child: Container(
                                width: 72,
                                height: 72,
                                decoration: BoxDecoration(
                                  color: scheme.surfaceContainer,
                                  borderRadius: BorderRadius.circular(18),
                                  border: Border.all(
                                    color: scheme.outlineVariant,
                                  ),
                                ),
                                child: _logoPreviewBytes != null
                                    ? ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(17),
                                        child: Image.memory(
                                          _logoPreviewBytes!,
                                          fit: BoxFit.cover,
                                        ),
                                      )
                                    : Icon(
                                        Icons.add_a_photo_outlined,
                                        color: scheme.primary,
                                      ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Logo de la empresa (opcional)',
                                    style:
                                        Theme.of(context).textTheme.labelLarge,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Se mostrará en la app, catálogos PDF y notas de venta.',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: scheme.onSurfaceVariant,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _nameCtrl,
                          textCapitalization: TextCapitalization.words,
                          decoration: const InputDecoration(
                            labelText: 'Nombre del negocio *',
                            hintText: 'Ej. Boutique Bella Moda',
                            prefixIcon: Icon(Icons.storefront_outlined),
                          ),
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) {
                              return 'Ingresa el nombre de tu negocio';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                        DropdownButtonFormField<CountryDialOption>(
                          initialValue: _selectedCountry,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'País (prefijo WhatsApp)',
                            prefixIcon: Icon(Icons.public_rounded),
                          ),
                          items: [
                            for (final c in kCountryDialOptions)
                              DropdownMenuItem(
                                value: c,
                                child: Text(c.displayLabel),
                              ),
                          ],
                          onChanged: (val) {
                            if (val == null) return;
                            setState(() {
                              _selectedCountry = val;
                              _dialCodeCtrl.text = val.dialCode;
                            });
                          },
                        ),
                        const SizedBox(height: 14),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 96,
                              child: TextFormField(
                                controller: _dialCodeCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'Prefijo',
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextFormField(
                                controller: _phoneCtrl,
                                keyboardType: TextInputType.phone,
                                decoration: const InputDecoration(
                                  labelText: 'WhatsApp',
                                  hintText: 'Ej. 0991234567',
                                  prefixIcon: Icon(Icons.phone_outlined),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _addressCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Ciudad / Dirección (opcional)',
                            hintText: 'Ej. Quito, Ecuador',
                            prefixIcon: Icon(Icons.location_on_outlined),
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _socialCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Instagram / TikTok (opcional)',
                            hintText: 'Ej. @miboutique.ec',
                            prefixIcon: Icon(Icons.alternate_email_rounded),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Elige tu tema pastel',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 10),
                        SegmentedButton<ThemeMode>(
                          showSelectedIcon: false,
                          segments: const [
                            ButtonSegment(
                              value: ThemeMode.light,
                              label: Text('Claro', maxLines: 1),
                              icon: Icon(Icons.light_mode_outlined),
                            ),
                            ButtonSegment(
                              value: ThemeMode.dark,
                              label: Text('Oscuro', maxLines: 1),
                              icon: Icon(Icons.dark_mode_outlined),
                            ),
                            ButtonSegment(
                              value: ThemeMode.system,
                              label: Text('Auto', maxLines: 1),
                              icon: Icon(Icons.brightness_auto_outlined),
                            ),
                          ],
                          selected: {_selectedMode},
                          onSelectionChanged: (set) =>
                              _applyLiveTheme(_selectedPalette, set.first),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final p in AppPastelPalette.values)
                              ChoiceChip(
                                selected: _selectedPalette == p,
                                label: Text(
                                  isDark ? p.darkName : p.lightName,
                                ),
                                avatar: CircleAvatar(
                                  backgroundColor: (isDark
                                          ? p.darkPreview
                                          : p.lightPreview)
                                      .first,
                                  radius: 8,
                                ),
                                onSelected: (_) =>
                                    _applyLiveTheme(p, _selectedMode),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: _saving ? null : _submit,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: _saving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.check_circle_outline_rounded),
                  label: Text(
                    _saving
                        ? 'Guardando...'
                        : 'Guardar y entrar a ${AppConstants.appName}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 280),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: _step == 0
              ? _buildWelcomeStep(context)
              : _buildIdentityStep(context),
        ),
      ),
    );
  }
}

class _WelcomeFeatureTile extends StatelessWidget {
  const _WelcomeFeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: scheme.primaryContainer.withValues(alpha: 0.75),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 22,
                color: scheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                          height: 1.35,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
