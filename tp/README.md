<!-- LTeX: language=fr-FR -->
# Travaux pratiques

Les travaux pratiques sont des notebooks [Julia](https://julialang.org), à
ouvrir avec **Julia 1.12** (ou plus récent), dans VS Code (extension Julia)
ou dans Jupyter.

## Avant la première séance

1. Récupérer **tout** le répertoire `tp/` : chaque notebook a besoin des
   fichiers `Project.toml`, `Manifest.toml` et de son fichier d'outils, placés
   à côté de lui.
2. Ouvrir le notebook et exécuter sa première cellule : elle active
   l'environnement du répertoire et installe les paquets manquants. La première
   fois, l'installation et la précompilation prennent plusieurs minutes.

Pendant les séances, gardez une feuille et un stylo à portée de main : une
partie des questions se traite sur papier, avant de coder.

## TP 1 — Méthode adjointe en temps discret

Algorithme forward-backward, vérification d'un gradient (différences finies,
nombres duaux), coût de la méthode adjointe, descente de gradient. Chapitres 2
et 3 du polycopié.

- [Notebook du TP 1](methode-adjointe.ipynb)
- [Fichier d'outils](methode-adjointe-outils.jl)
