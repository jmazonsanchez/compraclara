class CountryDialOption {
  const CountryDialOption({
    required this.name,
    required this.dialCode,
    required this.flag,
  });

  final String name;
  final String dialCode;
  final String flag;

  String get displayLabel => '$flag $name ($dialCode)';
}

/// Catálogo de países con Ecuador (+593) primero por defecto.
const List<CountryDialOption> kCountryDialOptions = [
  CountryDialOption(name: 'Ecuador', dialCode: '+593', flag: '🇪🇨'),
  CountryDialOption(name: 'Colombia', dialCode: '+57', flag: '🇨🇴'),
  CountryDialOption(name: 'Perú', dialCode: '+51', flag: '🇵🇪'),
  CountryDialOption(name: 'México', dialCode: '+52', flag: '🇲🇽'),
  CountryDialOption(name: 'Estados Unidos', dialCode: '+1', flag: '🇺🇸'),
  CountryDialOption(name: 'Panamá', dialCode: '+507', flag: '🇵🇦'),
  CountryDialOption(name: 'El Salvador', dialCode: '+503', flag: '🇸🇻'),
  CountryDialOption(name: 'Chile', dialCode: '+56', flag: '🇨🇱'),
  CountryDialOption(name: 'Argentina', dialCode: '+54', flag: '🇦🇷'),
  CountryDialOption(name: 'España', dialCode: '+34', flag: '🇪🇸'),
  CountryDialOption(name: 'Otro', dialCode: '+', flag: '🌎'),
];

CountryDialOption findCountryByNameOrCode(String? name, String? code) {
  if (name != null && name.isNotEmpty) {
    final byName = kCountryDialOptions.where(
      (c) => c.name.toLowerCase() == name.toLowerCase(),
    );
    if (byName.isNotEmpty) return byName.first;
  }
  if (code != null && code.isNotEmpty) {
    final byCode = kCountryDialOptions.where((c) => c.dialCode == code);
    if (byCode.isNotEmpty) return byCode.first;
  }
  return kCountryDialOptions.first; // Ecuador (+593)
}
