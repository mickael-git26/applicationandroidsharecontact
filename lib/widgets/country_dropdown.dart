import 'package:flutter/material.dart';

class CountryDropdown extends StatefulWidget {
  final Function(String country, String indicatif) onCountryChanged;

  const CountryDropdown({Key? key, required this.onCountryChanged}) : super(key: key);

  @override
  _CountryDropdownState createState() => _CountryDropdownState();
}

class _CountryDropdownState extends State<CountryDropdown> {
  String? _selectedCountry;
  final Map<String, String> _countries = {
    // Europe
    'France': '+33',
    'Allemagne': '+49',
    'Italie': '+39',
    'Espagne': '+34',
    'Royaume-Uni': '+44',
    'Portugal': '+351',
    'Pays-Bas': '+31',
    'Belgique': '+32',
    'Suisse': '+41',
    'Luxembourg': '+352',
    'Suède': '+46',
    'Norvège': '+47',
    'Danemark': '+45',
    'Finlande': '+358',
    'Pologne': '+48',
    'Grèce': '+30',
    'Autriche': '+43',
    'Irlande': '+353',
    'Roumanie': '+40',
    'Hongrie': '+36',
    
    // Afrique
    'Maroc': '+212',
    'Algérie': '+213',
    'Tunisie': '+216',
    'Sénégal': '+221',
    "Côte d'Ivoire": '+225',
    'Cameroun': '+237',
    'Mali': '+223',
    'Burkina Faso': '+226',
    'Bénin': '+229',
    'Niger': '+227',
    'Togo': '+228',
    'Guinée': '+224',
    'Guinée-Bissau': '+245',
    'Guinée Équatoriale': '+240',
    'Gabon': '+241',
    'Congo': '+242',
    'République Démocratique du Congo': '+243',
    'Burundi': '+257',
    'Rwanda': '+250',
    'Tanzanie': '+255',
    'Kenya': '+254',
    'Ouganda': '+256',
    'Éthiopie': '+251',
    'Somalie': '+252',
    'Soudan': '+249',
    'Égypte': '+20',
    'Libye': '+218',
    'Afrique du Sud': '+27',
    'Nigeria': '+234',
    'Ghana': '+233',
    'Angola': '+244',
    'Mozambique': '+258',
    'Madagascar': '+261',
    'Maurice': '+230',
    'Seychelles': '+248',
    
    // Amériques
    'États-Unis': '+1',
    'Canada': '+1',
    'Mexique': '+52',
    'Brésil': '+55',
    'Argentine': '+54',
    'Chili': '+56',
    'Colombie': '+57',
    'Pérou': '+51',
    'Venezuela': '+58',
    'Équateur': '+593',
    'Uruguay': '+598',
    'Paraguay': '+595',
    'Bolivie': '+591',
    'Costa Rica': '+506',
    'Panama': '+507',
    'République Dominicaine': '+1',
    'Cuba': '+53',
    'Haïti': '+509',
    'Jamaïque': '+1',
    
    // Asie
    'Chine': '+86',
    'Japon': '+81',
    'Corée du Sud': '+82',
    'Inde': '+91',
    'Pakistan': '+92',
    'Bangladesh': '+880',
    'Indonésie': '+62',
    'Philippines': '+63',
    'Vietnam': '+84',
    'Thaïlande': '+66',
    'Malaisie': '+60',
    'Singapour': '+65',
    'Arabie Saoudite': '+966',
    'Émirats Arabes Unis': '+971',
    'Qatar': '+974',
    'Koweït': '+965',
    'Israël': '+972',
    'Liban': '+961',
    'Turquie': '+90',
    'Russie': '+7',
    
    // Océanie
    'Australie': '+61',
    'Nouvelle-Zélande': '+64',
    'Fidji': '+679',
    'Papouasie-Nouvelle-Guinée': '+675',
  };

  List<String> get _sortedCountries {
    final countriesList = _countries.keys.toList();
    countriesList.sort();
    return countriesList;
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: _selectedCountry,
      decoration: InputDecoration(
        labelText: 'Pays *',
        border: const OutlineInputBorder(),
        prefixIcon: const Icon(Icons.flag),
        hintText: 'Sélectionnez votre pays',
      ),
      isExpanded: true,
      items: _sortedCountries.map((String country) {
        return DropdownMenuItem<String>(
          value: country,
          child: Row(
            children: [
              Expanded(
                child: Text(
                  country,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                _countries[country]!,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          _selectedCountry = newValue;
        });
        if (newValue != null) {
          widget.onCountryChanged(newValue, _countries[newValue]!);
        }
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Veuillez sélectionner votre pays';
        }
        return null;
      },
    );
  }
}