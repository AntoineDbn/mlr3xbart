# mlr3xbart

`mlr3xbart` est une extension pour l'écosystème [`mlr3`](https://mlr3.mlr-org.com/) qui intègre l'algorithme Accelerated BART (XBART) pour les tâches de régression.

## Fonctionnalités

- **Intégration de XBART dans `mlr3`** : Utilisation transparente via l'interface standard des Learners.
- **Support des tâches de régression** : Optimisé pour prédire des variables continues.
- **Interface cohérente** : Compatible avec les outils de benchmark et de tuning de `mlr3`.
- **Haute performance** : Excellent comportement sur les jeux de données numériques complexes.

## Installation et utilisation

### Prérequis (Windows)

L'installation de `XBART` nécessite la bibliothèque **GSL** (GNU Scientific Library).

1.  Installez **Rtools45**.
2.  Ouvrez le terminal **Rtools (Bash)**.
3.  Installez la GSL en tapant la commande suivante :
    ```bash
    pacman -S mingw-w64-x86_64-gsl
    ```

### Installation + Utilisation

Vous pouvez installer l'extension et tester un premier modèle avec le code suivant :

```R
# 1. Installer le moteur XBART
remotes::install_github("JingyuHe/XBART")

# 2. Installer l'extension mlr3xbart
remotes::install_github("AntoineDbn/mlr3xbart")

# -----------------------------
# Exemple d'utilisation
# -----------------------------

library(mlr3)
library(mlr3xbart)

# Chargement d'une tâche de régression
task = tsk("mtcars")

# Initialisation du learner
learner = lrn("regr.xbart", num_trees = 100)

# Entraînement et prédiction
learner$train(task)
predictions = learner$predict(task)

# Affichage des résultats
print(predictions)
```

## Résultats de benchmark

Le graphique ci-dessous compare les performances de `regr.xbart` avec :
- Un modèle **baseline** (`featureless`).
- Un modèle **linéaire** (`cv_glmnet`).
- Un modèle **k-NN** optimisé (`kknn.tuned`).

![Benchmark Results](benchmark_results.png)
