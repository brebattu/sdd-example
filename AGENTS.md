# <Nom du projet> : workspace

> Gabarit : remplacer les valeurs entre chevrons.

## Contexte
<Objectif métier et périmètre, en 2 ou 3 lignes.>

## Carte des projets
Avant de modifier un projet, lire son `AGENTS.md`.

| Dossier | Rôle |
|---|---|
| `app-principale/` | <rôle> |
| `app-secondaire/` | <rôle> |
| `lib-commune/` | Librairie utilisée par les deux applications ci-dessus |
| `autre-app/` | <rôle> |

## Stack
- Java <version>, Spring Boot <version>, Maven
- <Base de données>, <outil de migration>

## Commandes
- Cloner les projets : `./setup.sh`
- Build et tests de l'ensemble : `mvn verify`

## Normes (à lire avant d'agir)
- Code qui lève ou traite une erreur : `lib-commune/docs/erreurs.md`
- Écriture ou modification de tests : `docs/dev/tests-unitaires.md`
- Tout développement Java : `docs/dev/normes.md`

## Décisions d'architecture
Avant un choix d'architecture, lire `docs/adr/README.md`, puis les ADR utiles.

## Toujours
- Jamais d'exception avalée.
- Tout comportement nouveau a un test.
- Aucun secret dans le code ni dans `.run/`.

## Specs
Les specs validées sont dans `specs/`, à la racine du workspace. Avant d'implémenter un ticket, lire la sienne et la respecter. Si elle est introuvable, demander au développeur.
