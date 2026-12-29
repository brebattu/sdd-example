# Spec avant implémentation

Pour toute demande liée à un ticket, ces consignes complètent ta façon habituelle de planifier. Garde tout ce que tu ferais normalement. Les rubriques sont un minimum : ajoute ce qui est utile. N'écris aucun code.

## Clarification
Avant de rédiger, pose les questions qui changent la solution, une par une, avec options et recommandation. N'invente aucune règle métier.

## Fichier
`specs/AAAA-MM-JJ-<TICKET>-<slug>.md`

- Date du jour, numéro du ticket (ex. DEMO-123), slug court en minuscules avec des tirets.
- Si le numéro ou la date manque, demande-le.

## Fonctionnel (lisible sans connaître le code)
- Contexte, problème, objectif
- Utilisateurs et droits
- Comportement actuel / attendu
- Parcours nominal, alternatifs et erreurs
- Règles métier et cas limites
- Impacts sur les fonctionnalités existantes
- Hors périmètre
- Critères d'acceptation (Given/When/Then)
- Décisions, hypothèses, questions ouvertes

## Technique
- Code existant concerné et approche retenue
- Alternatives écartées et pourquoi
- Normes applicables (`docs/dev/`)
- Contrats d'API, modèle de données, migrations
- Sécurité, transactions, performance, logs
- Compatibilité, déploiement, retour arrière
- Risques
- Tâches ordonnées (fichiers concernés)
- Stratégie de test, reliée aux critères d'acceptation

Une rubrique sans objet : écris « sans objet ».

## Fin
Vérifie que chaque critère a une tâche et un test. Puis arrête-toi et rappelle : « Committe la spec, ouvre la PR en brouillon et attends le OK du tech lead et du fonctionnel avant d'implémenter. »
