# Diagnostic de la carence en azote du piment par Deep Learning

**Mémoire de Licence** — Classification d'images de feuilles de piment (*Capsicum* spp.) pour détecter la carence en azote, avec déploiement mobile (TensorFlow Lite).

---

## Contexte

La carence en azote est un stress nutritionnel fréquent en culture de piment. Un diagnostic précoce, accessible sur smartphone, peut aider les producteurs à intervenir à temps.

Ce projet propose :

1. Un **pipeline de deep learning** (CNN from scratch) entraîné sur des images de feuilles
2. Une **application mobile** d'inférence hors-ligne (Flutter + TFLite)

**Cadre** : mémoire de licence, contexte Sénégal (collecte d'images réalisée par un ingenieur agronome).

---

## Objectifs

- Classifier automatiquement une feuille de piment en **carence** / **pas de carence**
- Entrainer un modele : **TinyCNN** (from scratch)
- Déployer le modèle retenu en **TensorFlow Lite** pour usage mobile hors-ligne

---

## Dataset

| Élément | Détail |
|--------|--------|
| Classes | `carence` / `pas_de_carence` (binaire) |
| Volume | 145 images |
| Déséquilibre | Classe `carence` majoritaire |
| Collecte | Images de feuilles, terrain Sénégal (Thiès) |
| Split | 70 % train / 15 % validation / 15 % test (stratifié) |

> **Note** : dataset de taille modérée → les performances doivent être interprétées avec prudence (intervalle de confiance large sur le test).

Organisation :

```text
data_piment/
├── carence/
│   ├── img001.jpg
│   └── ...
└── pas_de_carence/
    ├── img001.jpg
    └── ...
```

---

## Pipeline méthodologique

1. **Chargement & nettoyage** — extensions valides, images lisibles
2. **EDA** — distribution des classes, tailles, profils RGB, ACP
3. **Split stratifié** — test hold-out isolé dès le début
4. **Prétraitement** — resize 160×160, normalisation `[0,1]` 
5. **Gestion du déséquilibre** — random oversampling (train uniquement) + augmentation
6. **Modélisation**
   - **TinyCNN** : CNN léger entraîné from scratch
7. **Évaluation** — accuracy, precision, recall, F1, AUC, matrices de confusion
8. **Sélection** — priorité au F1-score, puis légèreté du modèle
9. **Déploiement** — conversion **TFLite** + application mobile

---


## Stack technique

- **Python** 3.x
- **TensorFlow / Keras**
- **scikit-learn**, **pandas**, **matplotlib**, **seaborn**
- **Optuna** (optimisation d’hyperparamètres, notebook complet)
- **TensorFlow Lite** (déploiement mobile)
- **Flutter** pour l’application

---

## Structure du dépôt (indicative)

```text
├── README.md
├── notebook/
│   ├── pimentcarence.ipynb
│   └── ...
├── data/                   (a la demande)
├── models/
│   
├── figures/                 
└── app/      # application Flutter + TFLite
```

---

## Comment reproduire les expériences

### Sur Kaggle (recommandé)

1. Créer un notebook Kaggle avec GPU
2. Ajouter le dataset d’images (`carence` / `pas_de_carence`)
3. Importer le notebook
4. Adapter si besoin le chemin `DATA_ROOT` 
5. Exécuter les cellules dans l’ordre
6. Récupérer les sorties dans `/kaggle/working/outputs`

### En local

```bash
# Environnement
python -m venv venv
source venv/bin/activate   # Windows : venv\Scripts\activate
pip install tensorflow numpy pandas scikit-learn matplotlib seaborn pillow tqdm

# Lancer le notebook
jupyter notebook
```

---

## Application mobile

- **Flutter** : structure complète (`lib/`, service de classification TFLite, écrans Home / Résultat)

Entrée modèle : image **160×160**, sortie : probabilité de carence (sigmoïde).

---


## Livrables associés au mémoire

- Notebooks d’expérimentation (EDA, comparatif, Optuna, TFLite)
- Figures (distributions, ACP, courbes d’apprentissage, matrices de confusion)
- Modèle TFLite prêt pour mobile
- Application mobile (Flutter)

---

## Limitations

- Dataset de petite taille et déséquilibré
- Collecte mono-site / conditions de prise de vue limitées
- Pas de validation terrain à grande échelle dans le cadre du mémoire
- Pas d’IoT / capteurs / multi-carences (N, P, K) — hors scope

---

## Perspectives

- Enrichir le dataset (plus d’images, plus de sites, conditions variées)
- Étendre à d’autres carences (phosphore, potassium)
- Validation terrain avec agronomes / producteurs
- Améliorer l’UX de l’application mobile

---

## Auteur

Mémoire de Licence — Diagnostic de la carence en azote du piment par deep learning.

*EMIA- Universite Africains des sciences et de la technologies*
- Encadreur: **Dr Abdourahmane NDAO**
- Membres:
    - Cheikh Mouhamadou Fallilou    NDOUR
    - Ramatoulaye                   SABALY
    - Papa Ndiaga                   TALL

---

## Licence

Ce dépôt est fourni à des fins **académiques et éducatives**.  
Le code et les notebooks peuvent être réutilisés avec attribution.  
Les images du dataset restent sous la responsabilité des membres du projets.

