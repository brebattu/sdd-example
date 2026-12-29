# Installer la structure dans un projet existant

Rendre ce repo accessible à Bob (copie dans un dossier hors du projet), puis lui donner ce prompt en mode Agent (ou Code) depuis le projet cible.

```text
Mets en place la structure SDD décrite dans le README du dossier
<chemin vers sdd-example>.

1. Analyse ce projet : stack, architecture, commandes, conventions.
2. Crée AGENTS.md d'après le gabarit, avec les valeurs réelles.
   S'il existe déjà, propose les ajouts sans l'écraser.
3. Copie .bob/rules-plan/01-spec.md et adapte le préfixe des tickets.
4. Crée docs/dev/ à partir de mes documents existants. Demande-moi
   où ils sont. Ne reprends pas les exemples comme s'ils étaient
   les normes du projet.
5. Crée specs/ avec un fichier .gitkeep, sans la spec d'exemple.
6. Signale tout écart entre le code et les normes, sans modifier
   le code.

Montre-moi la liste des fichiers prévus avant d'écrire.
```

## Vérification

1. En mode Plan, soumettre un vrai ticket : Bob pose des questions, nomme bien le fichier et s'arrête.
2. Demander un service avec gestion d'erreurs : Bob ouvre `docs/dev/erreurs.md`.
3. Comparer un plan avec et sans la règle, pour vérifier que rien n'est perdu.
