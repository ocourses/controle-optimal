<!-- LTeX: language=fr-FR -->
# Contrôle optimal

Supports du cours de **contrôle optimal** de l'[ENSEEIHT](https://www.enseeiht.fr/),
département **Sciences du numérique**.

Le cours porte sur la modélisation et l'optimisation de systèmes dynamiques
commandés : systèmes contrôlés, formulations de problèmes de contrôle optimal,
conditions nécessaires d'optimalité (principe du maximum de Pontryagin) et
méthodes numériques (tir indirect, méthodes directes). Les travaux pratiques
sont réalisés en [Julia](https://julialang.org).

Ce dépôt rassemble les ressources accessibles aux étudiants :

- [supports de cours](cours/README.md) ;
- [travaux dirigés](td/README.md) ;
- [travaux pratiques](tp/README.md).

Les sujets d'examen seront ajoutés progressivement.

## Organisation des séances

Le cours comprend des séances de cours et de TD (CTD) et des séances de
travaux pratiques (TP), toutes de 1 h 45. Les CTD et les TP suivent chacun
leur propre ordre ; un TP n'a lieu qu'après les séances de cours dont il a
besoin (colonne « Après »), parfois bien plus tard.

Le polycopié compte deux parties : I. Gradient et méthode adjointe
(chapitres 2 et 3) ; II. Conditions d'optimalité (chapitres 4 à 7). Les
méthodes numériques (Runge–Kutta, calcul des dérivées, méthodes de tir,
méthodes directes), vues en TP, forment la seconde partie des Compléments.

### 2A

| CTD | Type | Contenu |
| --- | --- | --- |
| 1 | cours | chapitres 1 (introduction) et 2 (méthode adjointe en dimension finie) |
| 2 | cours | chapitres 2 et 3 (méthode adjointe en temps discret) |
| 3 | TD | partie I (chapitres 2 et 3) |
| 4 | cours | chapitres 4 (systèmes contrôlés) et 5 (méthode adjointe en temps continu) |
| 5 | TD | chapitres 4 et 5 |
| 6 | cours | chapitre 6 (principe du maximum faible) |
| 7 | TD | chapitre 6 |
| 8 | cours | chapitre 7 (principe du maximum de Pontryagin) |
| 9 | TD | chapitre 7 |

| TP | Contenu | Après |
| --- | --- | --- |
| 1 | méthode adjointe | CTD 3 |
| 2 | Runge–Kutta | CTD 4 |
| 3 | tir simple | CTD 7 |
| 4 | méthode directe | CTD 8 |
| 5 | lancement du projet | TP 3 et 4 |
| 6 | oral du projet | TP 5, quelques semaines plus tard |

### 3A

| CTD | Type | Contenu |
| --- | --- | --- |
| 1 | cours | chapitres 1, 2 et 3 (le chapitre 3 en ouverture) |
| 2 | TD | partie I (chapitres 2 et 3) |
| 3 | cours | chapitres 4 (systèmes contrôlés) et 5 (méthode adjointe en temps continu) |
| 4 | TD | chapitres 4 et 5 |
| 5 | cours | chapitre 6 (principe du maximum faible) |
| 6 | TD | chapitre 6 |
| 7 | cours | chapitre 7 (principe du maximum de Pontryagin) |
| 8 | TD | chapitre 7 |

| TP | Contenu | Après |
| --- | --- | --- |
| 1 | méthode adjointe | CTD 2 |
| 2 | Runge–Kutta | CTD 3 |
| 3 | tir simple | CTD 6 |
| 4 | méthode directe (à confirmer) | CTD 7 |
| 5 | lancement du projet | TP 3 (et 4) |
| 6 | oral du projet | TP 5, quelques semaines plus tard |

## Julia

Les TP sont en [Julia](https://julialang.org). Pour son utilisation à l'N7,
lire [« Utilisation de Julia à l'N7 »](https://gitlab.irit.fr/toc/etu-n7/documentation/-/wikis/Utilisation-de-Julia-à-l'N7)
sur le wiki étudiant ; pour une machine personnelle, sa section
[« Installation de Julia sur une machine personnelle »](https://gitlab.irit.fr/toc/etu-n7/documentation/-/wikis/Utilisation-de-Julia-à-l'N7#installation-de-julia-sur-une-machine-personnelle).

## Cloner et mettre à jour le dépôt

Il est recommandé de cloner le dépôt plutôt que de télécharger les fichiers
un par un.

Pour récupérer le dépôt la première fois :

```bash
git clone https://github.com/ocourses/controle-optimal.git
cd controle-optimal
```

Pour récupérer les mises à jour ensuite :

```bash
cd controle-optimal
git pull
```

Si vous modifiez un notebook, faites-en de préférence une copie personnelle
avant de travailler dessus : vous pourrez ainsi récupérer les futures versions
sans risquer de conflit avec vos modifications.

## Signaler une erreur

Si vous repérez une erreur dans un support, vous pouvez ouvrir une
[issue](https://github.com/ocourses/controle-optimal/issues) en précisant
si possible le document, la page et la section concernés.
