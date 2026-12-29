# Adapter ce gabarit aux projets réels

Copier le contenu de ce repo dans le repo workspace, adapter la liste des projets dans `setup.sh`, lancer le script, puis donner ce prompt à Bob en mode Agent (ou Code).

```text
Adapte ce workspace aux projets clonés à sa racine.

1. Analyse chaque projet : stack, architecture, commandes, dépendances.
2. Complète AGENTS.md avec les valeurs réelles et la carte des projets.
3. Ajuste pom.xml, .gitignore et .run/ (classes principales, modules).
4. Propose un AGENTS.md court par projet, limité à ses particularités.
5. Remplis docs/dev/ et lib-commune/docs/erreurs.md à partir de mes
   documents. Demande-moi où ils sont. Les exemples ne sont pas
   les normes du projet.
6. Retire la spec DEMO-123 et le dossier examples/ une fois repris.

Montre-moi les changements prévus avant d'écrire.
```

## Vérification

1. En mode Plan, soumettre un vrai ticket : Bob pose des questions, crée la spec dans `specs/` et s'arrête.
2. Demander un service avec gestion d'erreurs : Bob ouvre `erreurs.md`.
3. Comparer un plan avec et sans la règle.
