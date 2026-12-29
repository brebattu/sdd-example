# Normes de développement

> Exemple à remplacer par les normes du projet.

- Couches : contrôleur, service, repository. Pas d'accès direct du contrôleur au repository.
- Injection par constructeur.
- Les entités JPA ne sortent pas par l'API : utiliser des DTO.
- Transactions déclarées au niveau service.
- Configuration externalisée, secrets hors du repo.
- Logs via SLF4J, sans données personnelles.
