import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../models/contact_model.dart';
import '../database/database_helper.dart';
import '../widgets/country_dropdown.dart';
import 'qr_generator_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  File? _image;
  final ImagePicker _picker = ImagePicker();
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _telephoneController = TextEditingController();
  final TextEditingController _dateNaissanceController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  String? _selectedCountry;
  String? _selectedIndicatif;

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _image = File(image.path);
      });
    }
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dateNaissanceController.text =
            "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
      });
    }
  }

  void _onCountryChanged(String country, String indicatif) {
    setState(() {
      _selectedCountry = country;
      _selectedIndicatif = indicatif;
      // Réinitialiser le champ téléphone quand le pays change
      _telephoneController.clear();
    });
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      // Le numéro complet inclut l'indicatif + le numéro saisi
      final numeroComplet = '$_selectedIndicatif${_telephoneController.text}';
      
      final contact = Contact(
        nom: _nomController.text,
        prenom: _prenomController.text,
        email: _emailController.text,
        pays: _selectedCountry!,
        indicatif: _selectedIndicatif!,
        telephone: _telephoneController.text, // On garde seulement le numéro sans indicatif
        dateNaissance: _dateNaissanceController.text,
        note: _noteController.text.isEmpty ? null : _noteController.text,
        photoPath: _image?.path,
        dateCreation: DateTime.now(),
      );

      await _databaseHelper.insertContact(contact);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => QrGeneratorScreen(contact: contact),
        ),
      );

      _resetForm();
    }
  }

  void _resetForm() {
    setState(() {
      _image = null;
      _selectedCountry = null;
      _selectedIndicatif = null;
    });
    _nomController.clear();
    _prenomController.clear();
    _emailController.clear();
    _telephoneController.clear();
    _dateNaissanceController.clear();
    _noteController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nouveau Contact'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Photo
              GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.grey[300],
                  backgroundImage: _image != null ? FileImage(_image!) : null,
                  child: _image == null
                      ? Icon(Icons.camera_alt, size: 40, color: Colors.grey[600])
                      : null,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Photo (optionnelle)',
                style: TextStyle(color: Colors.grey[600]),
              ),
              const SizedBox(height: 20),

              // Nom
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre nom';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Prénom
              TextFormField(
                controller: _prenomController,
                decoration: const InputDecoration(
                  labelText: 'Prénom *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre prénom';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Email
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre email';
                  }
                  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                    return 'Veuillez entrer un email valide';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Pays
              CountryDropdown(onCountryChanged: _onCountryChanged),
              const SizedBox(height: 16),

              // Numéro de téléphone avec indicatif PRÉ-AFFICHÉ
              if (_selectedIndicatif != null)
                TextFormField(
                  controller: _telephoneController,
                  decoration: InputDecoration(
                    labelText: 'Numéro de téléphone *',
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.phone),
                    prefixText: '$_selectedIndicatif ', // L'indicatif est déjà affiché
                    hintText: '612345678', // Exemple de format
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Veuillez entrer votre numéro de téléphone';
                    }
                    // On valide seulement la partie après l'indicatif
                    final numeroSeul = value.replaceFirst('$_selectedIndicatif ', '');
                    if (!RegExp(r'^[0-9]{8,15}$').hasMatch(numeroSeul)) {
                      return 'Le numéro doit contenir 8 à 15 chiffres';
                    }
                    return null;
                  },
                ),
              const SizedBox(height: 16),

              // Date de naissance
              TextFormField(
                controller: _dateNaissanceController,
                decoration: const InputDecoration(
                  labelText: 'Date de naissance *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.calendar_today),
                  suffixIcon: Icon(Icons.calendar_month),
                ),
                readOnly: true,
                onTap: _selectDate,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez sélectionner votre date de naissance';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Note
              TextFormField(
                controller: _noteController,
                decoration: const InputDecoration(
                  labelText: 'Note (optionnelle)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.note),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 30),

              // Bouton Valider
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'VALIDER',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _emailController.dispose();
    _telephoneController.dispose();
    _dateNaissanceController.dispose();
    _noteController.dispose();
    super.dispose();
  }
}