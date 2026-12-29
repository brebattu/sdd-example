# Architecture Decision Records

Lire cet index, puis seulement les ADR utiles au sujet.

| N° | Décision | Statut | Projets |
|---|---|---|---|
| [0001](0001-sdd-spec-first.md) | SDD niveau 1, specs dans le workspace | Acceptée | Tous |
| [0002](0002-erreurs-dans-lib-commune.md) | Gestion des erreurs portée par lib-commune | Exemple | lib-commune et applications |

## Règles
- Une ADR pour un choix coûteux à changer ou qui reviendra en discussion.
- Statuts : Proposée, Acceptée, Remplacée par NNNN.
- Une ADR acceptée ne se réécrit pas : en créer une nouvelle. Seul le statut de l'ancienne change.
- Nom : `NNNN-slug.md`, à partir de `_gabarit.md`. Ajouter la ligne à l'index.
- L'ADR dit pourquoi ; `docs/dev/` dit comment appliquer.
