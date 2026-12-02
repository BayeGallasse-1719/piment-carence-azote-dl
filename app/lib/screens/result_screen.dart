import 'dart:io';
import 'package:flutter/material.dart';
import '../services/classifier_service.dart';

class ResultScreen extends StatelessWidget {
  final File imageFile;
  final ClassificationResult result;

  const ResultScreen({
    super.key,
    required this.imageFile,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    final isCarence = result.isCarence;
    final color = isCarence ? const Color(0xFFC62828) : const Color(0xFF2E7D32);
    final bg = isCarence ? const Color(0xFFFFEBEE) : const Color(0xFFE8F5E9);
    final icon = isCarence ? Icons.warning_amber_rounded : Icons.check_circle;
    final pct = (result.confidence * 100).toStringAsFixed(1);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Résultat du diagnostic'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image analysée
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Image.file(
                    imageFile,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Carte résultat (notification visuelle)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: color.withValues(alpha: 0.35)),
                ),
                child: Column(
                  children: [
                    Icon(icon, size: 56, color: color),
                    const SizedBox(height: 10),
                    Text(
                      result.labelFr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Confiance : $pct %',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: color.withValues(alpha: 0.9),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      isCarence
                          ? 'Le modèle estime une probabilité de carence de ${(result.rawProbability * 100).toStringAsFixed(1)} %.'
                          : 'Le modèle n\'a pas détecté de signe dominant de carence en azote.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: Colors.grey[800]),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Conseil producteur
              Card(
                elevation: 0,
                color: Colors.blue.shade50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue.shade700),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          isCarence
                              ? 'Conseil : vérifiez la fertilisation azotée et, si possible, confirmez avec un conseiller agricole. Ce résultat est une aide au diagnostic, pas un substitut à l\'expertise de terrain.'
                              : 'Conseil : continuez le suivi habituel de la parcelle. En cas de doute (autres stress possibles), consultez un technicien agricole.',
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.35,
                            color: Colors.blue.shade900,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              ElevatedButton.icon(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.camera_alt),
                label: const Text('Nouvelle analyse'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () =>
                    Navigator.of(context).popUntil((r) => r.isFirst),
                child: const Text('Retour à l\'accueil'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
