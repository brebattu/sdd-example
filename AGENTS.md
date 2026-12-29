# <Nom du projet>

> Gabarit : remplacer les valeurs entre chevrons.

## Contexte
<Objectif métier et périmètre, en 2 ou 3 lignes.>

## Stack
- Java <version>, Spring Boot <version>
- <Base de données>, <outil de migration>
- <Outil de build>

## Architecture
<Couches, modules, sens des dépendances.>

## Commandes
- Build et tests : `<mvn verify>`
- Lancement local : `<mvn spring-boot:run>`

## Normes (à lire avant d'agir)
- Code qui lève ou traite une erreur : `docs/dev/erreurs.md`
- Écriture ou modification de tests : `docs/dev/tests-unitaires.md`
- Tout développement Java : `docs/dev/normes.md`

## Toujours
- Jamais d'exception avalée.
- Tout comportement nouveau a un test.
- Aucun secret dans le code.

## Specs
Les specs validées sont dans `specs/`. Avant d'implémenter un ticket, lire la sienne et la respecter. Si elle est introuvable, demander au développeur.
