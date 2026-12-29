# 0001 : SDD niveau 1, specs dans le workspace

- Statut : Acceptée
- Date : 2026-12-29
- Projets concernés : tous

## Contexte
Plusieurs projets, une petite équipe, un besoin de valider le fonctionnel et la technique avant le code.

## Décision
Une spec par ticket, produite en mode Plan, validée par PR dans le workspace avant l'implémentation. Elle n'est pas maintenue ensuite.

## Alternatives écartées
- Spec Kit : jugé trop lourd pour démarrer.
- Specs maintenues avec le code (spec-anchored) : entretien trop coûteux.
- Specs dans chaque projet : un ticket peut en toucher plusieurs.

## Conséquences
- Un seul endroit à relire.
- Une PR de plus par ticket, séparée du code.
