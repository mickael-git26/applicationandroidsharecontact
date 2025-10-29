import 'package:flutter/material.dart';
import 'dart:io'; // AJOUT DE CET IMPORT
import 'package:qr_flutter/qr_flutter.dart';
import '../models/contact_model.dart';

class ContactCard extends StatelessWidget {
  final Contact contact;
  final VoidCallback onDelete;

  const ContactCard({
    Key? key,
    required this.contact,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Photo ou avatar
                CircleAvatar(
                  radius: 30,
                  backgroundImage: contact.photoPath != null
                      ? FileImage(File(contact.photoPath!)) // File EST MAINTENANT IMPORTÉ
                      : null,
                  backgroundColor: Colors.blue[100],
                  child: contact.photoPath == null
                      ? Icon(Icons.person, size: 30, color: Colors.blue)
                      : null,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${contact.prenom} ${contact.nom}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      _buildInfoRow(Icons.email, contact.email),
                      _buildInfoRow(Icons.phone, '${contact.indicatif} ${contact.telephone}'),
                      _buildInfoRow(Icons.flag, contact.pays),
                      _buildInfoRow(Icons.cake, contact.dateNaissance),
                      if (contact.note != null && contact.note!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        _buildInfoRow(Icons.note, 'Note: ${contact.note!}'),
                      ],
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: onDelete,
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
            Center(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: QrImageView(
                      data: contact.toJsonString(),
                      version: QrVersions.auto,
                      size: 100.0,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'QR Code du contact',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Créé le: ${_formatDate(contact.dateCreation)}',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey),
          const SizedBox(width: 4),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} à ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}