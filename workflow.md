# Workflow de développement d'un ticket

```mermaid
sequenceDiagram
    autonumber
    actor Dev
    participant Bob
    participant Git as Git / PR
    actor Val as Tech lead + fonctionnel

    Dev->>Git: Crée feature/TICKET depuis develop
    Dev->>Bob: Mode Plan, numéro et texte du ticket
    loop Clarification
        Bob->>Dev: Question, options, recommandation
        Dev->>Bob: Réponse
    end
    Bob->>Dev: Spec dans specs/, puis arrêt
    Dev->>Git: Commit de la spec, PR en brouillon
    Val->>Git: Relecture de la spec
    loop Tant que la spec n'est pas validée
        Val->>Dev: Remarques
        Dev->>Bob: Ajustements en mode Plan
        Dev->>Git: Push de la spec corrigée
    end
    Val->>Git: Commentaire « spec OK »
    Dev->>Bob: Mode Agent ou Code, implémente la spec
    Bob->>Dev: Code et tests
    Dev->>Git: Push, PR prête
    Val->>Git: Revue du code contre la spec
    Git->>Git: Merge dans develop
```

## Règles d'équipe

- Une branche et une PR par ticket.
- Pas d'implémentation avant le « spec OK ».
- La spec n'est pas maintenue après le merge.
