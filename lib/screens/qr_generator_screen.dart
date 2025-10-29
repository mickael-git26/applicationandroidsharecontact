import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/contact_model.dart';
import 'history_screen.dart';

class QrGeneratorScreen extends StatefulWidget {
  final Contact contact;

  const QrGeneratorScreen({super.key, required this.contact});

  @override
  _QrGeneratorScreenState createState() => _QrGeneratorScreenState();
}

class _QrGeneratorScreenState extends State<QrGeneratorScreen> {
  bool _isScanning = false;

  void _saveContactFromScan(Contact contact) async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Contact enregistré avec succès!'),
        backgroundColor: Colors.green,
      ),
    );

    // Ouvrir l'application de contacts avec les informations pré-remplies
    final telUrl = 'tel:${contact.indicatif}${contact.telephone}';
    if (await canLaunchUrl(Uri.parse(telUrl))) {
      await launchUrl(Uri.parse(telUrl));
    }
  }

  void _startScanning() {
    setState(() {
      _isScanning = true;
    });
  }

  void _stopScanning() {
    setState(() {
      _isScanning = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('QR Code Contact'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          // BOUTON HISTORIQUE AJOUTÉ ICI
          IconButton(
            icon: Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HistoryScreen()),
              );
            },
            tooltip: 'Voir l\'historique des contacts',
          ),
        ],
      ),
      body: _isScanning ? _buildScanner() : _buildQrCode(),
    );
  }

  Widget _buildQrCode() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Card(
            elevation: 4,
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    'Votre QR Code',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: QrImageView(
                      data: widget.contact.toJsonString(),
                      version: QrVersions.auto,
                      size: 200.0,
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          Clipboard.setData(
                            ClipboardData(text: widget.contact.toJsonString()),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('QR Code copié!')),
                          );
                        },
                        icon: Icon(Icons.copy),
                        label: Text('Copier'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: _startScanning,
                        icon: Icon(Icons.qr_code_scanner),
                        label: Text('Scanner'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  // BOUTON HISTORIQUE ADDITIONNEL
                  SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HistoryScreen()),
                      );
                    },
                    icon: Icon(Icons.history),
                    label: Text('Voir l\'historique'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      minimumSize: Size(200, 50),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          // Affichage des informations du contact
          Card(
            elevation: 4,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Informations du contact:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  _buildInfoRow('Nom', '${widget.contact.prenom} ${widget.contact.nom}'),
                  _buildInfoRow('Email', widget.contact.email),
                  _buildInfoRow('Téléphone', '${widget.contact.indicatif} ${widget.contact.telephone}'),
                  _buildInfoRow('Pays', widget.contact.pays),
                  _buildInfoRow('Date de naissance', widget.contact.dateNaissance),
                  if (widget.contact.note != null && widget.contact.note!.isNotEmpty)
                    _buildInfoRow('Note', widget.contact.note!),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  Widget _buildScanner() {
    return Column(
      children: [
        Expanded(
          child: Container(
            color: Colors.black,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.qr_code_scanner, size: 80, color: Colors.white),
                  SizedBox(height: 20),
                  Text(
                    'Mode Scanner Activé',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Fonction scanner à implémenter\navec mobile_scanner',
                    style: TextStyle(color: Colors.white54),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: _stopScanning,
                child: Text('Arrêter le scan'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 50),
                ),
              ),
              SizedBox(height: 10),
              // BOUTON HISTORIQUE DANS LE MODE SCANNER AUSSI
              ElevatedButton.icon(
                onPressed: () {
                  _stopScanning();
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HistoryScreen()),
                  );
                },
                icon: Icon(Icons.history),
                label: Text('Historique des contacts'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 50),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}