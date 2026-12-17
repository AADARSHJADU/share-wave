/// Country dialing code metadata for mobile OTP login.
class CountryCodeModel {
  const CountryCodeModel({
    required this.isoCode,
    required this.name,
    required this.dialCode,
    required this.flagEmoji,
    this.useCameroonVector = false,
  });

  final String isoCode;
  final String name;
  final String dialCode;
  final String flagEmoji;
  final bool useCameroonVector;

  static const CountryCodeModel cameroon = CountryCodeModel(
    isoCode: 'CM',
    name: 'Cameroon',
    dialCode: '+237',
    flagEmoji: '🇨🇲',
    useCameroonVector: true,
  );

  static const List<CountryCodeModel> supportedCountries = [
    cameroon,
    CountryCodeModel(
      isoCode: 'NG',
      name: 'Nigeria',
      dialCode: '+234',
      flagEmoji: '🇳🇬',
    ),
    CountryCodeModel(
      isoCode: 'CI',
      name: 'Côte d’Ivoire',
      dialCode: '+225',
      flagEmoji: '🇨🇮',
    ),
    CountryCodeModel(
      isoCode: 'SN',
      name: 'Senegal',
      dialCode: '+221',
      flagEmoji: '🇸🇳',
    ),
    CountryCodeModel(
      isoCode: 'FR',
      name: 'France',
      dialCode: '+33',
      flagEmoji: '🇫🇷',
    ),
    CountryCodeModel(
      isoCode: 'GB',
      name: 'United Kingdom',
      dialCode: '+44',
      flagEmoji: '🇬🇧',
    ),
  ];
}
