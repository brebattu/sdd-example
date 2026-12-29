# 0002 : gestion des erreurs portée par lib-commune

- Statut : Exemple (à valider ou remplacer)
- Date : 2026-12-29
- Projets concernés : lib-commune et les applications qui l'utilisent

## Contexte
Les applications doivent renvoyer des erreurs au même format.

## Décision
`lib-commune` fournit les exceptions métier et leur traduction en `ProblemDetail`.

## Alternatives écartées
Une gestion par application : duplication et divergence des formats.

## Conséquences
Un changement du format impose une nouvelle version de la librairie. Application : `lib-commune/docs/erreurs.md`.
