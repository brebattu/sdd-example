# Gestion des erreurs

> Exemple à remplacer par la stratégie du projet.

- Les erreurs métier sont des exceptions dédiées, héritant d'une `BusinessException`.
- La traduction HTTP est centralisée dans un `@RestControllerAdvice`.
- Les réponses d'erreur utilisent `ProblemDetail` (Spring 6 / Spring Boot 3).
- Les services ne connaissent pas les codes HTTP.
- Une exception est journalisée une seule fois, là où elle est traitée.
- Aucune trace technique ni donnée sensible dans la réponse.

| Cas | Statut |
|---|---|
| Entrée invalide | 400 |
| Ressource absente | 404 |
| Conflit d'état | 409 |
| Erreur inattendue | 500 |
