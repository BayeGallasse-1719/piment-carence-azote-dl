# Diagnostic Piment — Application Flutter

Application mobile de **diagnostic de la carence en azote du piment** à partir d’une photo de feuille.

Alignée sur le mémoire :
- modèle **TensorFlow Lite** (inférence **locale / hors-ligne**)
- prétraitement **160 × 160**, normalisation **[0, 1]**
- seuil de décision **0,5**
- notification claire du résultat au producteur

## Fonctionnalités

1. **Écran d’accueil**
   - Prendre une photo (caméra)
   - Choisir une image (galerie)
   - Indicateur de chargement du modèle

2. **Service de classification** (`ClassifierService`)
   - Redimensionnement 160×160
   - Normalisation RGB [0, 1]
   - Inférence TFLite (sortie sigmoïde = P(carence))
   - Seuil 0,5 → label `carence` / `pas_de_carence`

3. **Écran résultat**
   - Image analysée
   - Label en français + niveau de confiance (%)
   - Message / conseil pour le producteur
   - Bouton « Nouvelle analyse »

## Structure

```
app_flutter_piment_final/
├── assets/models/carence_piment_model.tflite
├── lib/
│   ├── main.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   └── result_screen.dart
│   └── services/
│       └── classifier_service.dart
├── android/...
├── pubspec.yaml
└── README.md
```

## Lancer l’application

### Prérequis
- Flutter SDK (≥ 3.0)
- Android Studio ou VS Code
- Un téléphone Android (recommandé) ou un émulateur

### Commandes

```bash
cd app_flutter_piment_final

# Si le projet n’a pas encore les dossiers android/ios complets :
flutter create . --project-name piment_diagnostic

# Récupérer les dépendances
flutter pub get

# Lancer sur appareil / émulateur
flutter run
```

> Après `flutter create .`, vérifiez que `pubspec.yaml` et `lib/` n’ont pas été écrasés, et que le modèle est toujours dans `assets/models/`.

### Permissions Android

Déjà déclarées dans `AndroidManifest.xml` :
- `CAMERA`
- `READ_MEDIA_IMAGES` / stockage

## Notes techniques

| Paramètre | Valeur |
|-----------|--------|
| Entrée modèle | 160 × 160 × 3 |
| Normalisation | pixels / 255 → [0, 1] |
| Sortie | 1 valeur (sigmoïde) = proba carence |
| Seuil | ≥ 0,5 → carence |
| Labels | `pas_de_carence`, `carence` |

## Mémoire — formulation possible

> L’application mobile, développée avec Flutter, permet au producteur de capturer ou sélectionner une photographie de feuille. L’image est redimensionnée à 160×160 pixels, normalisée dans l’intervalle [0, 1], puis analysée localement par le modèle TensorFlow Lite. Le résultat (présence ou absence de carence, avec niveau de confiance) est affiché sous forme de notification claire, sans nécessiter de connexion internet.
