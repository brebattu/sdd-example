# SDD niveau 1 avec IBM Bob

Exemple de mise en place du Spec Driven Development « spec-first » sur un projet Java Spring, avec le mode Plan de Bob et sans Spec Kit.

## Les trois niveaux de SDD

| Niveau | Principe | Retenu |
|---|---|---|
| Spec-first | La spec précède le code et sert à la tâche en cours | Oui |
| Spec-anchored | La spec est conservée et évolue avec la fonctionnalité | Non |
| Spec-as-source | Seule la spec est éditée, jamais le code | Non |

Référence : Birgitta Böckeler, [Understanding Spec-Driven-Development](https://www.martinfowler.com/articles/exploring-gen-ai/sdd-3-tools.html).

Ici, la spec est une trace datée de ce qui a été validé. Elle n'est pas maintenue après la livraison.

## Workflow

Une branche par ticket, une seule PR.

```mermaid
flowchart TD
    A["Branche feature/DEMO-123 depuis develop"] --> B["Mode Plan : clarification puis spec"]
    B --> C["Commit de la spec, PR en brouillon"]
    C --> D{"OK tech lead<br/>et fonctionnel ?"}
    D -- ajustements --> B
    D -- OK --> E["Implémentation sur la même branche"]
    E --> F["PR prête : revue du code contre la spec"]
    F --> G["Merge dans develop"]
```

La validation est une règle d'équipe : le « spec OK » est posé en commentaire de la PR. Rien ne bloque techniquement le code avant ce OK.

## Structure

| Fichier | Rôle | Chargement |
|---|---|---|
| `AGENTS.md` | Index du projet, règles courtes, renvois vers les normes | Chaque conversation |
| `.bob/rules-plan/01-spec.md` | Clarification, format de la spec, arrêt avant le code | Mode Plan |
| `docs/dev/erreurs.md` | Gestion des erreurs | À la demande, via `AGENTS.md` |
| `docs/dev/tests-unitaires.md` | Stratégie de test | À la demande, via `AGENTS.md` |
| `docs/dev/normes.md` | Normes de développement | À la demande, via `AGENTS.md` |
| `specs/` | Une spec par ticket, committée | Sur demande (`@specs/...`) |
| `docs/mise-en-place.md` | Prompt pour installer cette structure dans un projet | Une fois |

## Utilisation au quotidien

1. Passer en mode Plan, donner le numéro et le texte du ticket.
2. Répondre aux questions.
3. Relire `specs/AAAA-MM-JJ-<TICKET>-<slug>.md`, committer, ouvrir la PR en brouillon.
4. Après le OK, passer en mode Agent (ou Code) : `Implémente @specs/<fichier>.md`.

## Évolutions possibles

- Un skill dans `.bob/skills/` quand Bob rate plusieurs fois la même procédure.
- Un hook ou un contrôle CI si l'équipe saute la validation.

L'ancien workflow basé sur Spec Kit est archivé dans [docs/archive](docs/archive/workflow-speckit.md).

Les noms de modes et les emplacements de fichiers dépendent de la version de Bob : à vérifier sur la vôtre.
