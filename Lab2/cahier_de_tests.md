# Cahier de tests – Formulaire CRM

## Objectif
Tester la validité des champs du formulaire de contact du CRM.

## Cas de tests

| Test                       | Nom         | Email             | Message              | Résultat attendu                            |
|----------------------------|-------------|--------------------|-----------------------|----------------------------------------------|
| Envoi avec champs valides | Alice Dupont| alice@example.com | Message de test       | Message de remerciement                     |
| Nom vide                  | (vide)      | test@example.com  | Test message          | Message d'erreur : "Please enter your name" |
| Email invalide            | Jean        | invalide-email    | Message test          | Message d'erreur : "Please enter a valid email address" |
| Message vide              | Bob         | bob@example.com   | (vide)                | Message d'erreur : "Please enter a message" |
