# Workflow de développement d'un ticket

```mermaid
sequenceDiagram
    autonumber
    actor Dev
    participant Bob
    participant WS as Repo workspace
    participant Code as Repos des projets
    actor Val as Tech lead + fonctionnel

    Dev->>WS: Crée la branche spec/TICKET
    Dev->>Bob: Mode Plan, numéro et texte du ticket
    loop Clarification
        Bob->>Dev: Question, options, recommandation
        Dev->>Bob: Réponse
    end
    Bob->>Dev: Spec dans specs/, puis arrêt
    Dev->>WS: Commit de la spec et PR
    Val->>WS: Relecture de la spec
    loop Tant que la spec n'est pas validée
        Val->>Dev: Remarques
        Dev->>Bob: Ajustements en mode Plan
        Dev->>WS: Push de la spec corrigée
    end
    Val->>WS: Approbation
    WS->>WS: Merge dans main
    Dev->>Code: Crée feature/TICKET dans chaque projet touché
    Dev->>Bob: Mode Agent ou Code, implémente la spec
    Bob->>Dev: Code et tests
    Dev->>Code: PR de code, avec lien vers la spec
    Val->>Code: Revue du code contre la spec
    Code->>Code: Merge dans develop
```

## Règles d'équipe

- Une spec par ticket, dans `specs/` à la racine du workspace.
- Pas d'implémentation avant le merge de la spec.
- Une branche `feature/TICKET` et une PR par projet touché.
- La spec n'est pas maintenue après la livraison.
