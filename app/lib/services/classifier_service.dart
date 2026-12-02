import 'dart:io';
import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

/// Résultat d'une classification.
class ClassificationResult {
  final String label;
  final String labelFr;
  final double confidence;
  final double rawProbability;
  final bool isCarence;

  ClassificationResult({
    required this.label,
    required this.labelFr,
    required this.confidence,
    required this.rawProbability,
    required this.isCarence,
  });
}

/// Service de classification TFLite.
class ClassifierService {
  Interpreter? _interpreter;

  static const int inputSize = 160;
  static const double threshold = 0.5;
  static const String labelCarence = 'carence';
  static const String labelSain = 'pas_de_carence';

  bool get isLoaded => _interpreter != null;

  Future<void> loadModel() async {
    try {
      _interpreter = await Interpreter.fromAsset(
        'assets/models/carence_piment_model.tflite',
      );
      _interpreter!.allocateTensors();
    } catch (e) {
      try {
        final data = await rootBundle.load(
          'assets/models/carence_piment_model.tflite',
        );
        final bytes = data.buffer.asUint8List();
        _interpreter = Interpreter.fromBuffer(bytes);
        _interpreter!.allocateTensors();
      } catch (e2) {
        throw Exception(
          'Impossible de charger le modèle TFLite.\nDétail : $e\n$e2',
        );
      }
    }
  }

  Future<ClassificationResult> classify(File imageFile) async {
    if (_interpreter == null) {
      throw Exception('Modèle non chargé. Appelez loadModel() d\'abord.');
    }

    final bytes = await imageFile.readAsBytes();
    final decoded = img.decodeImage(bytes);
    if (decoded == null) {
      throw Exception('Impossible de décoder l\'image.');
    }

    final resized = img.copyResize(
      decoded,
      width: inputSize,
      height: inputSize,
      interpolation: img.Interpolation.linear,
    );

    final input = _toInputTensor(resized);
    final output = List.generate(1, (_) => List.filled(1, 0.0));
    _interpreter!.run(input, output);

    final double probCarence = output[0][0];
    final bool isCarence = probCarence >= threshold;
    final String label = isCarence ? labelCarence : labelSain;
    final String labelFr =
        isCarence ? 'Carence en azote détectée' : 'Pas de carence détectée';
    final double confidence =
        isCarence ? probCarence : (1.0 - probCarence);

    return ClassificationResult(
      label: label,
      labelFr: labelFr,
      confidence: confidence,
      rawProbability: probCarence,
      isCarence: isCarence,
    );
  }

  List<List<List<List<double>>>> _toInputTensor(img.Image image) {
    return [
      List.generate(
        inputSize,
        (y) => List.generate(
          inputSize,
          (x) {
            final pixel = image.getPixel(x, y);
            return [
              pixel.r / 255.0,
              pixel.g / 255.0,
              pixel.b / 255.0,
            ];
          },
        ),
      ),
    ];
  }

  void dispose() {
    _interpreter?.close();
    _interpreter = null;
  }
}