# SDD niveau 1 avec IBM Bob : workspace multi-projets

Gabarit d'un repo « workspace » qui regroupe plusieurs projets Java Spring, ouvert dans IntelliJ, avec le mode Plan de Bob et sans Spec Kit.

## Démarrage

```bash
git clone <url-du-workspace> workspace
cd workspace
GIT_BASE=git@github.com:<organisation> ./setup.sh
```

Puis ouvrir `pom.xml` dans IntelliJ « as a project ». Sous Windows, lancer le script dans Git Bash.

## Les trois niveaux de SDD

| Niveau | Principe | Retenu |
|---|---|---|
| Spec-first | La spec précède le code et sert à la tâche en cours | Oui |
| Spec-anchored | La spec est conservée et évolue avec la fonctionnalité | Non |
| Spec-as-source | Seule la spec est éditée, jamais le code | Non |

Référence : Birgitta Böckeler, [Understanding Spec-Driven-Development](https://www.martinfowler.com/articles/exploring-gen-ai/sdd-3-tools.html).

## Workflow

La spec est validée et mergée dans le workspace avant le code. Détail : [workflow.md](workflow.md).

## Structure

| Fichier | Rôle |
|---|---|
| `AGENTS.md` | Carte des projets, règles courtes, renvois vers les normes |
| `.bob/rules-plan/01-spec.md` | Règle du mode Plan |
| `docs/dev/` | Normes communes (exemples à remplacer) |
| `specs/` | Une spec par ticket |
| `docs/adr/` | Décisions d'architecture et leur index |
| `.bobignore` | Fichiers exclus des outils de Bob |
| `setup.sh` | Clone les projets (dossiers ignorés par Git) |
| `pom.xml` | Agrégateur Maven, ne change pas le parent des projets |
| `.run/` | Configurations de lancement IntelliJ partagées |
| `examples/` | Fichiers à placer dans les repos des projets |
| `docs/mise-en-place.md` | Prompt d'installation pour Bob |

Un nouveau projet s'ajoute dans `setup.sh`, `.gitignore`, `pom.xml` et `AGENTS.md`.

## Limites de `.bobignore`

Il filtre les outils de fichiers de Bob et certaines commandes de lecture, pas les commandes shell quelconques. Ne pas auto-approuver les commandes et garder les secrets hors des dossiers de travail.

## À vérifier sur votre poste

- Bob Shell (IntelliJ) refuse bien de lire un `.env` de test, y compris dans le dossier d'un projet.

- Le mode Plan est sélectionnable dans IntelliJ (Bob Shell via `bob acp`) et charge la règle.
- Bob lit et cherche dans les dossiers des projets, bien qu'ils soient dans `.gitignore`.
- La version de `lib-commune` attendue par les applications est celle du code cloné.

L'ancien workflow Spec Kit est archivé dans [docs/archive](docs/archive/workflow-speckit.md).
