# DEMO-123 : export CSV des commandes

> Exemple fictif illustrant le format.

## Fonctionnel

**Contexte et objectif.** Un client veut récupérer ses commandes dans un tableur.

**Utilisateurs et droits.** Client authentifié, sur ses propres commandes uniquement.

**Comportement actuel.** La liste des commandes est consultable à l'écran, sans export.

**Comportement attendu.** Le client choisit une période et télécharge un fichier CSV.

**Parcours.**
- Nominal : choix de la période, puis téléchargement.
- Alternatif : aucune commande, le fichier contient seulement l'en-tête.
- Erreur : période invalide, message explicite.

**Règles métier et cas limites.** Période de 12 mois maximum, bornes incluses.

**Impacts sur l'existant.** La consultation à l'écran ne change pas.

**Hors périmètre.** Export PDF, envoi par e-mail.

**Critères d'acceptation.**
1. Given des commandes sur la période, When le client exporte, Then le fichier contient une ligne par commande.
2. Given aucune commande, When le client exporte, Then le fichier contient seulement l'en-tête.
3. Given une période de plus de 12 mois, When le client exporte, Then la demande est refusée.

**Décisions.** Export synchrone. Séparateur point-virgule, encodage UTF-8.

**Hypothèses et questions ouvertes.** Sans objet.

## Technique

**Projets touchés.** `app-principale` uniquement.

**Code concerné et approche.** Ajouter un point d'entrée au contrôleur des commandes et un service d'export.

**Alternative écartée.** Export asynchrone : inutile au volume supposé.

**Normes applicables.** `lib-commune/docs/erreurs.md`, `tests-unitaires.md`, `normes.md`.

**API.** `GET /orders/export?from=AAAA-MM-JJ&to=AAAA-MM-JJ`, réponse `text/csv`. Modèle de données et migrations : sans objet.

**Sécurité, transactions, performance, logs.** Filtrage par le client authentifié, lecture seule, neutralisation des formules dans les cellules CSV.

**Compatibilité, déploiement, retour arrière.** Ajout seul, retrait sans impact.

**Risques.** Volume plus élevé que prévu.

**Tâches.**
1. Requête par client et période (repository).
2. Service d'export et validation de la période.
3. Point d'entrée HTTP.
4. Tests.

**Tests.** Critère 1 : service et contrôleur. Critère 2 : service. Critère 3 : service (refus) et contrôleur (400).
