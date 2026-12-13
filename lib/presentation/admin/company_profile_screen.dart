import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/countries.dart';
import '../../core/services/media_storage_service.dart';
import '../../data/providers/app_providers.dart';
import '../widgets/company_logo_avatar.dart';

class CompanyProfileView extends ConsumerStatefulWidget {
  const CompanyProfileView({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<CompanyProfileView> createState() => _CompanyProfileViewState();
}

class _CompanyProfileViewState extends ConsumerState<CompanyProfileView> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _socialCtrl = TextEditingController();
  final _thankYouCtrl = TextEditingController();
  final _picker = ImagePicker();

  CountryDialOption _country = kCountryDialOptions.first;
  String _dialCode = '+593';
  String? _currentLogoPath;
  Uint8List? _pendingLogoBytes;
  bool _removeLogo = false;
  bool _loaded = false;
  bool _saving = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    _socialCtrl.dispose();
    _thankYouCtrl.dispose();
    super.dispose();
  }

  void _syncFromConfig() {
    if (_loaded) return;
    final config = ref.read(businessConfigStreamProvider).asData?.value;
    if (config == null) return;
    _loaded = true;
    _nameCtrl.text = config.companyName;
    _phoneCtrl.text = config.phoneNumber;
    _addressCtrl.text = config.address ?? '';
    _socialCtrl.text = config.socialLinks ?? '';
    _thankYouCtrl.text = config.thankYouMessage;
    _country =
        findCountryByNameOrCode(config.countryName, config.phoneCountryCode);
    _dialCode = config.phoneCountryCode;
    _currentLogoPath = config.logoPath;
  }

  Future<void> _pickLogo(ImageSource source) async {
    try {
      final picked = await _picker.pickImage(source: source);
      if (picked == null) return;
      final raw = await picked.readAsBytes();
      final compressed = MediaStorageService.compressImageBytes(raw);
      setState(() {
        _pendingLogoBytes = compressed;
        _removeLogo = false;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo cargar imagen: $e')),
      );
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      String? newLogoPath = _currentLogoPath;
      var updateLogo = false;
      if (_pendingLogoBytes != null) {
        newLogoPath = await ref.read(mediaStorageProvider).saveCompressedImage(
              rawBytes: _pendingLogoBytes!,
              folder: MediaFolder.logo,
              customFileName: 'company_logo.jpg',
            );
        CompanyLogoAvatar.invalidateCache();
        CompanyLogoAvatar.primeCache(newLogoPath, _pendingLogoBytes!);
        updateLogo = true;
      } else if (_removeLogo) {
        if (_currentLogoPath != null) {
          await ref.read(mediaStorageProvider).deleteFile(_currentLogoPath!);
        }
        CompanyLogoAvatar.invalidateCache();
        newLogoPath = null;
        updateLogo = true;
      }

      await ref.read(adminRepositoryProvider).updateCompanyProfile(
            companyName: _nameCtrl.text.trim(),
            logoPath: newLogoPath,
            updateLogo: updateLogo,
            countryName: _country.name,
            phoneCountryCode: _dialCode.trim(),
            phoneNumber: _phoneCtrl.text.trim(),
            address: _addressCtrl.text.trim(),
            socialLinks: _socialCtrl.text.trim(),
            thankYouMessage: _thankYouCtrl.text.trim(),
          );
      setState(() {
        _currentLogoPath = newLogoPath;
        _pendingLogoBytes = null;
        _removeLogo = false;
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Perfil de empresa actualizado.')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al guardar: $e')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(businessConfigStreamProvider);
    _syncFromConfig();
    final scheme = Theme.of(context).colorScheme;

    final content = SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            if (_pendingLogoBytes != null)
                              ClipRRect(
                                borderRadius: BorderRadius.circular(18),
                                child: Image.memory(
                                  _pendingLogoBytes!,
                                  width: 72,
                                  height: 72,
                                  fit: BoxFit.cover,
                                ),
                              )
                            else
                              CompanyLogoAvatar(
                                logoPath: _removeLogo ? null : _currentLogoPath,
                                size: 72,
                                borderRadius: 18,
                              ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  FilledButton.tonalIcon(
                                    onPressed: () =>
                                        _pickLogo(ImageSource.gallery),
                                    icon: const Icon(
                                      Icons.photo_library_outlined,
                                      size: 18,
                                    ),
                                    label: const Text('Galería'),
                                  ),
                                  if (_currentLogoPath != null ||
                                      _pendingLogoBytes != null)
                                    TextButton.icon(
                                      onPressed: () => setState(() {
                                        _pendingLogoBytes = null;
                                        _removeLogo = true;
                                      }),
                                      icon: const Icon(
                                        Icons.delete_outline,
                                        size: 18,
                                      ),
                                      label: const Text('Quitar'),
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
                            labelText: 'Nombre de la empresa / tienda *',
                            prefixIcon: Icon(Icons.storefront_outlined),
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'El nombre es obligatorio'
                              : null,
                        ),
                        const SizedBox(height: 14),
                        DropdownButtonFormField<CountryDialOption>(
                          initialValue: _country,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'País',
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
                              _country = val;
                              _dialCode = val.dialCode;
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
                                key: ValueKey(_dialCode),
                                initialValue: _dialCode,
                                decoration: const InputDecoration(
                                  labelText: 'Prefijo',
                                ),
                                onChanged: (v) => _dialCode = v,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextFormField(
                                controller: _phoneCtrl,
                                keyboardType: TextInputType.phone,
                                decoration: const InputDecoration(
                                  labelText: 'Teléfono WhatsApp del negocio',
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
                            labelText: 'Dirección / Ciudad',
                            prefixIcon: Icon(Icons.location_on_outlined),
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _socialCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Redes sociales (Instagram / TikTok)',
                            prefixIcon: Icon(Icons.alternate_email_rounded),
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _thankYouCtrl,
                          maxLines: 2,
                          decoration: const InputDecoration(
                            labelText: 'Mensaje de agradecimiento en recibos',
                            prefixIcon: Icon(Icons.favorite_border_rounded),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.attach_money_rounded,
                                color: scheme.primary,
                              ),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Text(
                                  'Moneda configurada: Dólar estadounidense (USD \$)',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        FilledButton.icon(
                          onPressed: _saving ? null : _save,
                          icon: const Icon(Icons.save_outlined),
                          label: Text(
                            _saving ? 'Guardando...' : 'Guardar cambios',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (widget.embedded) return content;
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil de la Empresa')),
      body: SafeArea(child: content),
    );
  }
}
